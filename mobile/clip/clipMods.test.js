// Verification harness for clip/clipMods.js — run with:
//   node clip/clipMods.test.js
// Exercises the four file-level transforms the clip mods perform.
const fs = require('fs');
const os = require('os');
const path = require('path');
const assert = require('assert');
const { rewriteClipPodfile, pruneClipTarget, writeClipFiles, patchClipPlist } = require('./clipMods');

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'clipmods-'));

// --- 1. Podfile rewrite -----------------------------------------------------
// Faithful reproduction of the block react-native-app-clip@0.9.3's withPodfile
// emits when no excludedPackages are passed.
const generatedBlock = `
# @generated begin react-native-app-clip
target 'LightRailDealsClip' do
  use_expo_modules!

  if ENV['EXPO_USE_COMMUNITY_AUTOLINKING'] == '1'
    config_command = ['node', '-e', "process.argv=['', '', 'config'];require('@react-native-community/cli').run()"];
  else
    config_command = [
      'npx',
      'expo-modules-autolinking',
      'react-native-config',
      '--json',
      '--platform',
      'ios'
    ]
  end

  # Running the command in the same manner as \`use_react_native\` then running that result through our cliPlugin
  json, message, status = Pod::Executable.capture_command(config_command[0], config_command[1..], capture: :both)
  if not status.success?
    Pod::UI.warn "The command: '#{config_command.join(" ").bold.yellow}' returned a status code of #{status.exitstatus.to_s.bold.red}, #{message}", [
        "App Clip autolinking failed. Please ensure autolinking works correctly for the main app target and try again.",
    ]
    exit(status.exitstatus)
  end

  # \`react-native-app-clip\` resolves to react-native-app-clip/build/index.js
  clip_command = [
    'node',
    '--no-warnings',
    '--eval',
    'require(require.resolve(\\'react-native-app-clip\\')+\\'/../../plugin/build/cliPlugin.js\\').run(' + json + ', [])'
  ]

  config = use_native_modules!(clip_command)

  use_frameworks! :linkage => podfile_properties['ios.useFrameworks'].to_sym if podfile_properties['ios.useFrameworks']
  use_frameworks! :linkage => ENV['USE_FRAMEWORKS'].to_sym if ENV['USE_FRAMEWORKS']

  use_react_native!(
    :path => config[:reactNativePath],
    :hermes_enabled => podfile_properties['expo.jsEngine'] == nil || podfile_properties['expo.jsEngine'] == 'hermes',
    # An absolute path to your application root.
    :app_path => "#{Pod::Config.instance.installation_root}/..",
    :privacy_file_aggregation_enabled => podfile_properties['apple.privacyManifestAggregationEnabled'] != 'false',
  )
end
# @generated end react-native-app-clip`;

const podfilePath = path.join(tmp, 'Podfile');
fs.writeFileSync(
  podfilePath,
  `platform :ios, '16.4'\ntarget 'LightRailDeals' do\n  use_expo_modules!\n  use_react_native!\nend\n${generatedBlock}\n`,
);
assert.strictEqual(rewriteClipPodfile(podfilePath, 'LightRailDealsClip'), true);
const rewritten = fs.readFileSync(podfilePath, 'utf8');
assert.match(rewritten, /target 'LightRailDealsClip' do\n  # Native SwiftUI clip/);
assert.ok(!rewritten.includes('use_react_native!') || rewritten.indexOf('use_react_native!') < rewritten.indexOf('# @generated begin'));
assert.ok(!/use_native_modules!|use_expo_modules![^!]/.test(rewritten.slice(rewritten.indexOf('# @generated begin'))));
// Main target untouched; markers preserved for idempotency.
assert.ok(rewritten.includes(`target 'LightRailDeals' do\n  use_expo_modules!\n  use_react_native!`));
console.log('podfile rewrite: OK\n' + rewritten.slice(rewritten.indexOf('# @generated')));

// --- 2. pruneClipTarget -------------------------------------------------------
// Mimics the pbxproj objects hash after the plugin's addBuildPhases ran.
const objects = {
  PBXNativeTarget: {
    CLIPUUID: {
      isa: 'PBXNativeTarget',
      name: 'LightRailDealsClip',
      buildConfigurationList: 'LISTUUID',
      buildPhases: [
        { value: 'SHELL1', comment: 'Start Packager' },
        { value: 'SRCUUID', comment: 'Sources' },
        { value: 'FWKUUID', comment: 'Frameworks' },
        { value: 'RESUUID', comment: 'Embed App Clips' },
        { value: 'SHELL2', comment: 'Bundle React Native code and images' },
        { value: 'SHELL3', comment: 'Compress JS Bundle' },
      ],
    },
    MAINUUID: {
      isa: 'PBXNativeTarget',
      name: 'LightRailDeals',
      buildPhases: [{ value: 'MAINSHELL', comment: 'Bundle React Native code and images' }],
    },
  },
  PBXShellScriptBuildPhase: {
    SHELL1: { isa: 'PBXShellScriptBuildPhase', shellScript: 'x' },
    SHELL1_comment: 'Start Packager',
    SHELL2: { isa: 'PBXShellScriptBuildPhase', shellScript: 'x' },
    SHELL2_comment: 'Bundle React Native code and images',
    SHELL3: { isa: 'PBXShellScriptBuildPhase', shellScript: 'x' },
    SHELL3_comment: 'Compress JS Bundle',
    MAINSHELL: { isa: 'PBXShellScriptBuildPhase', shellScript: 'x' },
    MAINSHELL_comment: 'Bundle React Native code and images',
  },
  // The plugin's addBuildPhases puts the copied app Images.xcassets into the
  // clip's Resources phase — must be stripped for the 10 MB budget.
  PBXResourcesBuildPhase: {
    RESUUID: {
      isa: 'PBXResourcesBuildPhase',
      files: [
        { value: 'BFIMG', comment: 'Images.xcassets in Resources' },
        { value: 'BFSPLASH', comment: 'SplashScreen.storyboard in Resources' },
        { value: 'BFEXPO', comment: 'Expo.plist in Resources' },
      ],
    },
    RESUUID_comment: 'Resources',
  },
  PBXBuildFile: {
    BFIMG: { isa: 'PBXBuildFile', fileRef: 'FRIMG' },
    BFIMG_comment: 'Images.xcassets in Resources',
    BFSPLASH: { isa: 'PBXBuildFile', fileRef: 'FRSPLASH' },
    BFSPLASH_comment: 'SplashScreen.storyboard in Resources',
    BFEXPO: { isa: 'PBXBuildFile', fileRef: 'FREXPO' },
    BFEXPO_comment: 'Expo.plist in Resources',
  },
  XCConfigurationList: {
    LISTUUID: {
      isa: 'XCConfigurationList',
      buildConfigurations: [
        { value: 'DBG', comment: 'Debug' },
        { value: 'REL', comment: 'Release' },
      ],
    },
  },
  XCBuildConfiguration: {
    DBG: { isa: 'XCBuildConfiguration', buildSettings: { SWIFT_VERSION: '5.0' } },
    REL: { isa: 'XCBuildConfiguration', buildSettings: { SWIFT_VERSION: '5.0' } },
  },
};
assert.strictEqual(pruneClipTarget(objects, 'LightRailDealsClip'), 'CLIPUUID');
const clipTarget = objects.PBXNativeTarget.CLIPUUID;
assert.deepStrictEqual(
  clipTarget.buildPhases.map((p) => p.value),
  ['SRCUUID', 'FWKUUID', 'RESUUID'],
);
assert.deepStrictEqual(Object.keys(objects.PBXShellScriptBuildPhase).sort(), ['MAINSHELL', 'MAINSHELL_comment']);
// Images.xcassets stripped from clip resources; storyboard + Expo.plist kept.
assert.deepStrictEqual(
  objects.PBXResourcesBuildPhase.RESUUID.files.map((f) => f.value),
  ['BFSPLASH', 'BFEXPO'],
);
assert.deepStrictEqual(
  Object.keys(objects.PBXBuildFile).sort(),
  ['BFEXPO', 'BFEXPO_comment', 'BFSPLASH', 'BFSPLASH_comment'],
);
assert.strictEqual(objects.XCBuildConfiguration.DBG.buildSettings.ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES, 'NO');
assert.strictEqual(objects.XCBuildConfiguration.REL.buildSettings.ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES, 'NO');
assert.strictEqual(pruneClipTarget(objects, 'NoSuchTarget'), null);
console.log('pruneClipTarget: OK');

// --- 3. writeClipFiles --------------------------------------------------------
const clipDir = path.join(tmp, 'LightRailDealsClip');
const projectRoot = path.join(__dirname, '..'); // eslint-disable-line no-undef
writeClipFiles(clipDir, projectRoot);
const appDelegate = fs.readFileSync(path.join(clipDir, 'AppDelegate.swift'), 'utf8');
assert.ok(appDelegate.includes('@main') && appDelegate.includes('ClipRootView'));
for (const set of ['clip-hero.imageset', 'lr-logo.imageset']) {
  const contents = JSON.parse(fs.readFileSync(path.join(clipDir, 'ClipAssets.xcassets', set, 'Contents.json'), 'utf8'));
  const file = contents.images[0].filename;
  assert.ok(fs.statSync(path.join(clipDir, 'ClipAssets.xcassets', set, file)).size > 0, file);
}
assert.ok(fs.existsSync(path.join(clipDir, 'ClipAssets.xcassets', 'Contents.json')));
console.log('writeClipFiles: OK');

// --- 4. patchClipPlist --------------------------------------------------------
// Runs after the plugin's withPlist writes ios/<clip>/Info.plist (registered
// before it in the infoPlist LIFO chain — see app.config.js).
fs.writeFileSync(
  path.join(clipDir, 'Info.plist'),
  '<?xml version="1.0" encoding="UTF-8"?>\n<plist version="1.0"><dict><key>NSAppClip</key><dict/></dict></plist>\n',
);
assert.strictEqual(patchClipPlist(clipDir), true);
const infoPlist = require('@expo/plist').default.parse(fs.readFileSync(path.join(clipDir, 'Info.plist'), 'utf8'));
assert.strictEqual(infoPlist.UIApplicationSceneManifest.UIApplicationSupportsMultipleScenes, false);
assert.strictEqual(Object.keys(infoPlist.UIApplicationSceneManifest.UISceneConfigurations).length, 0);
assert.ok(infoPlist.NSMotionUsageDescription.length > 10);
assert.ok('NSAppClip' in infoPlist, 'existing keys preserved');
// Missing plist → false, no throw.
assert.strictEqual(patchClipPlist(path.join(tmp, 'no-such-dir')), false);
console.log('patchClipPlist: OK');

fs.rmSync(tmp, { recursive: true, force: true });
console.log('\nAll clipMods checks passed.');
