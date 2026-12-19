// Set APP_CLIP=1 (done in eas.json preview/production) to add the iOS App
// Clip target. Without it, the config is byte-for-byte what it was before the
// clip work — that env var is the rollback switch.
const APP_CLIP_ENABLED = process.env.APP_CLIP === '1';

// Domain that hosts apple-app-site-association for the clip, served by the
// clip-worker Cloudflare Worker. A short first label compresses well enough
// to fit Apple's ~128-bit App Clip Code payload.
const APP_CLIP_DOMAINS = [
  'appclip.sales-88b.workers.dev',
  'lrclip.sales-88b.workers.dev',
];

const { withXcodeProject, withInfoPlist, IOSConfig } = require('expo/config-plugins');
const path = require('path');

const appClipPlugin = [
  'react-native-app-clip',
  {
    name: 'Light Rail Deals',
    // com.lightraildeals.app.Lightrailclip — must match the App Clip App ID
    // in the Apple Developer portal and the AASA file served by clip-worker.
    bundleIdSuffix: 'Lightrailclip',
    deploymentTarget: '16.4',
  },
];

// The plugin's clip target name: sanitized app name + 'Clip'.
const clipTargetName = (config) =>
  `${IOSConfig.XcodeUtils.sanitizedName(config.name)}Clip`;

// ============================================================================
// Native clip transform
//
// A React Native clip can't hit the ~10 MB physical-invocation limit
// (NFC/QR, iOS 16) — the Hermes runtime + JS bundle floor at tens of MB — so
// the clip is a native SwiftUI app (mobile/clip/AppDelegate.swift): no pods,
// no Hermes, no JS bundle. The three mods below rewire the target the plugin
// scaffolds — a pod-free Podfile block, no packager/bundler build phases,
// and the clip's own source + asset catalog.
// ============================================================================

// The actual file operations live in clip/clipMods.js (plain functions, so
// they're unit-testable — iOS prebuild can't run on Windows).
const { rewriteClipPodfile, pruneClipTarget, writeClipFiles, patchClipPlist } = require('./clip/clipMods');

// ============================================================================
// MOD ORDERING — same trap as documented in the reference implementation:
// within each mod type actions execute LIFO (the LAST-registered mod runs
// first), and type order is dangerous (-2) → xcodeproj (-1) →
// infoPlist/entitlements (0) → finalized (1). Registering clipNativeProject
// and clipPlistPatch BEFORE the clip plugin makes ours run AFTER its
// xcodeproj/infoPlist mods, so the plugin can't overwrite the native
// AppDelegate with the app's RN one.
// ============================================================================

// Rewires the scaffolded clip target: empties the clip's Podfile target,
// removes the RN/packager shell phases + Swift dylib embedding + the copied
// Images.xcassets catalog, links ClipAssets.xcassets, then overwrites the
// copied RN AppDelegate with the native clip source.
const clipNativeProject = (config) =>
  withXcodeProject(config, (cfg) => {
    const targetName = clipTargetName(config);
    const proj = cfg.modResults;
    const uuid = pruneClipTarget(proj.hash.project.objects, targetName);
    if (uuid) {
      IOSConfig.XcodeUtils.addResourceFileToGroup({
        filepath: 'ClipAssets.xcassets',
        groupName: targetName,
        project: proj,
        isBuildFile: true,
        targetUuid: uuid,
      });
    }
    writeClipFiles(
      path.join(cfg.modRequest.platformProjectRoot, targetName),
      cfg.modRequest.projectRoot,
    );
    if (
      !rewriteClipPodfile(
        path.join(cfg.modRequest.platformProjectRoot, 'Podfile'),
        targetName,
      )
    ) {
      console.warn(
        `clip: no react-native-app-clip block found in Podfile for ${targetName} — clip target may link pods`,
      );
    }
    return cfg;
  });

// Patches the clip's generated Info.plist (scene manifest + motion purpose
// string) once the plugin's withPlist has written it.
const clipPlistPatch = (config) =>
  withInfoPlist(config, (cfg) => {
    const clipDir = path.join(
      cfg.modRequest.platformProjectRoot,
      clipTargetName(config),
    );
    if (!patchClipPlist(clipDir)) {
      console.warn(`clip: ${clipDir}/Info.plist not found — scene manifest patch skipped`);
    }
    return cfg;
  });

// react-native-app-clip's withConfig appends its appExtensions entry but then
// writes entitlements into appExtensions[0] — which is the LightRailWidget
// target whenever the widget plugin runs first. EAS reads appExtensions for
// capability sync + provisioning, so the Clip ends up with no entitlements
// and its profile misses associated-domains. This fix-up runs immediately
// after and puts each extension's entitlements on the correct target.
const fixClipExtensionEntitlements = (config) => {
  const exts = config.extra?.eas?.build?.experimental?.ios?.appExtensions;
  if (!exts) return config;
  for (const ext of exts) {
    if (ext.targetName === clipTargetName(config)) {
      ext.entitlements = {
        ...ext.entitlements,
        'com.apple.developer.parent-application-identifiers': [
          `$(AppIdentifierPrefix)${config.ios?.bundleIdentifier}`,
        ],
        // NB: on-demand-install-capable is deliberately absent — it's an
        // entitlement-file key, not an Apple portal capability, and including
        // it here makes capability sync PATCH an invalid capabilityType. The
        // plugin's withEntitlements mod still writes it to the clip's real
        // .entitlements file during prebuild.
        ...(config.ios?.associatedDomains?.length
          ? { 'com.apple.developer.associated-domains': config.ios.associatedDomains }
          : {}),
      };
    } else if (ext.entitlements) {
      // Clip-only keys the plugin leaked into the widget's entry.
      delete ext.entitlements['com.apple.developer.parent-application-identifiers'];
      delete ext.entitlements['com.apple.developer.on-demand-install-capable'];
      delete ext.entitlements['com.apple.developer.associated-domains'];
    }
  }
  return config;
};

module.exports = ({ config }) => ({
  ...config,
  ios: {
    ...config.ios,
    associatedDomains: APP_CLIP_ENABLED
      ? [
          ...(config.ios?.associatedDomains ?? []),
          ...APP_CLIP_DOMAINS.map((d) => `appclips:${d}`),
        ]
      : config.ios?.associatedDomains,
  },
  plugins: [
    ...(config.plugins ?? []),
    ...(APP_CLIP_ENABLED
      ? [
          // Registered BEFORE the clip plugin on purpose — same-type mods run
          // LIFO, so clipNativeProject/clipPlistPatch execute AFTER the
          // plugin's xcodeproj/infoPlist mods that scaffold the target files.
          clipNativeProject,
          clipPlistPatch,
          appClipPlugin,
          // Config-phase fix-up: must stay after appClipPlugin (it reads the
          // appExtensions entry the plugin's withConfig appends).
          fixClipExtensionEntitlements,
        ]
      : []),
  ],
});
