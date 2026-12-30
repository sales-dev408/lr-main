# Expo HAS CHANGED

Read the exact versioned docs at https://docs.expo.dev/versions/v57.0.0/ before writing any code.

# EAS build on Windows

Before running `eas build`, delete the generated `ios/` directory (`rm -rf ios`, it is gitignored).
With `APP_CLIP=1` every config eval rewrites `ios/LightRailDealsClip/Info.plist` (with a
`UIApplicationSceneManifest` added by `patchClipPlist`). If that is the only plist under `ios/`,
the next eval picks it as the app Info.plist base and `expo-build-properties`
`ios.enableSceneSupport` throws "UIApplicationSceneManifest is already declared by the app".
