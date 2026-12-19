// File-level operations behind the App Clip config mods in app.config.js.
// Kept in a plain module so the behavior is testable without running a full
// `expo prebuild` (which can't generate iOS projects on Windows anyway).

const fs = require('fs');
const path = require('path');
const plist = require('@expo/plist').default;

// Replaces the clip's generated Podfile block with an empty target so
// `pod install` links nothing into it. Returns true when the generated block
// was found and rewritten.
function rewriteClipPodfile(podfilePath, targetName) {
  const podfile = fs.readFileSync(podfilePath, 'utf8');
  const blockRe = /\n*# @generated begin react-native-app-clip[\s\S]*?# @generated end react-native-app-clip/;
  const match = podfile.match(blockRe);
  if (!match) return false;
  const name = /target '([^']+)' do/.exec(match[0])?.[1] ?? targetName;
  fs.writeFileSync(
    podfilePath,
    podfile.replace(
      blockRe,
      '\n# @generated begin react-native-app-clip\n' +
        `target '${name}' do\n` +
        '  # Native SwiftUI clip — no React Native, no pods. Keeps the\n' +
        '  # clip under the ~10 MB App Clip size limit.\n' +
        'end\n' +
        '# @generated end react-native-app-clip',
    ),
  );
  return true;
}

// Removes every shell-script build phase owned by the clip target ("Start
// Packager", "Bundle React Native code and images", "Compress JS Bundle") —
// all of them exist to ship a JS bundle the native clip doesn't have — and
// stops Xcode embedding the Swift runtime dylibs (the OS has shipped them
// since iOS 12.2; several wasted MB). Operates on the parsed pbxproj hash.
// Returns the clip target uuid, or null when the target isn't there yet.
function pruneClipTarget(objects, targetName) {
  const targets = objects.PBXNativeTarget ?? {};
  const uuid = Object.keys(targets).find(
    (key) => typeof targets[key] === 'object' && targets[key].name?.replace(/"/g, '') === targetName,
  );
  if (!uuid) return null;
  const target = targets[uuid];

  const shells = objects.PBXShellScriptBuildPhase ?? {};
  target.buildPhases = (target.buildPhases ?? []).filter((ref) => {
    const doomed = ref.value in shells;
    if (doomed) {
      delete shells[ref.value];
      delete shells[`${ref.value}_comment`];
    }
    return !doomed;
  });

  // Strip the copied app asset catalog from clip resources — the plugin copies
  // the main app's whole Images.xcassets (every icon at every scale, multi-MB)
  // into the clip target, which alone could put the clip over the ~10 MB
  // invocation limit. The clip ships its own ClipAssets.xcassets instead.
  const resources = objects.PBXResourcesBuildPhase ?? {};
  const buildFiles = objects.PBXBuildFile ?? {};
  for (const ref of target.buildPhases ?? []) {
    const phase = resources[ref.value];
    if (!phase?.files) continue;
    phase.files = phase.files.filter((fref) => {
      const label = fref.comment ?? objects.PBXBuildFile?.[`${fref.value}_comment`] ?? '';
      const doomed = String(label).includes('Images.xcassets');
      if (doomed) {
        delete buildFiles[fref.value];
        delete buildFiles[`${fref.value}_comment`];
      }
      return !doomed;
    });
  }

  const listRef = target.buildConfigurationList;
  const listUuid = typeof listRef === 'object' && listRef !== null ? listRef.value : listRef;
  for (const ref of objects.XCConfigurationList?.[listUuid]?.buildConfigurations ?? []) {
    const bc = objects.XCBuildConfiguration?.[ref.value];
    if (bc?.buildSettings) {
      bc.buildSettings.ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES = 'NO';
    }
  }
  return uuid;
}

// Patches the clip's generated Info.plist. Must run AFTER the plugin's
// withPlist mod writes the file — register before react-native-app-clip so
// the LIFO mod chain runs this after it (see app.config.js).
// - UIApplicationSceneManifest: SwiftUI lifecycle needs the scene manifest
//   Apple's clip template ships.
// - NSMotionUsageDescription: ASC error 90683 — linked SDKs reference motion
//   APIs, so a purpose string must exist even though nothing reads motion.
//   (Also provided via ios.infoPlist in app.json, which the plugin merges —
//   kept here as well so the clip plist is correct even if that changes.)
function patchClipPlist(clipDir) {
  const infoPlistPath = path.join(clipDir, 'Info.plist');
  if (!fs.existsSync(infoPlistPath)) return false;
  const info = plist.parse(fs.readFileSync(infoPlistPath, 'utf8'));
  info.UIApplicationSceneManifest = {
    UIApplicationSupportsMultipleScenes: false,
    UISceneConfigurations: {},
  };
  if (!info.NSMotionUsageDescription) {
    info.NSMotionUsageDescription =
      'Allow $(PRODUCT_NAME) to access motion data to enhance your experience.';
  }
  fs.writeFileSync(infoPlistPath, plist.build(info));
  return true;
}

// Overwrites the copied RN AppDelegate with the native clip source and
// assembles ClipAssets.xcassets from the two images the screen renders.
function writeClipFiles(clipDir, projectRoot) {
  fs.mkdirSync(clipDir, { recursive: true });
  fs.copyFileSync(
    path.join(projectRoot, 'clip', 'AppDelegate.swift'),
    path.join(clipDir, 'AppDelegate.swift'),
  );
  const assets = path.join(clipDir, 'ClipAssets.xcassets');
  fs.mkdirSync(assets, { recursive: true });
  fs.writeFileSync(path.join(assets, 'Contents.json'), '{"info":{"author":"xcode","version":1}}\n');
  for (const [set, file] of [
    ['clip-hero', 'phoenix-skyline.jpg'],
    ['lr-logo', 'logo.png'],
  ]) {
    const dir = path.join(assets, `${set}.imageset`);
    fs.mkdirSync(dir, { recursive: true });
    fs.copyFileSync(path.join(projectRoot, 'assets', 'images', file), path.join(dir, file));
    fs.writeFileSync(
      path.join(dir, 'Contents.json'),
      `${JSON.stringify({ images: [{ filename: file, idiom: 'universal' }], info: { author: 'xcode', version: 1 } })}\n`,
    );
  }
}

module.exports = { rewriteClipPodfile, pruneClipTarget, writeClipFiles, patchClipPlist };
