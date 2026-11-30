# Capri for Android — APK build

This folder contains the **Capri Android app** — the same app that lives in
[`lachydotmcg/capri-desktop`](https://github.com/lachydotmcg/capri-desktop)'s
`android/` directory. It turns the Capri desktop companion into an installable
Android APK:

- **Chat** — the Capri Remote page (`capriai.app/remote`) bundled inside the
  app, so it opens instantly and pairs with your PC the same way (scan the QR
  code, then pick Capri when Android asks which app opens the link). With no PC
  she uses the phone brain from Remote's settings.
- **Room in AR** — uses Google ARCore to stand Capri on your floor/table.
  Phones without ARCore fall back to the Remote Room camera.
- **Float on my screen** — a bubble that floats over other apps when you leave
  Capri, like she rides your cursor on the PC.

The Gradle build copies her web files from `site/remote` and `site/assets`, and
her sprite sheets from `quest/Assets/Capri/Resources/CapriSprites`. Those live
in the capri-desktop repo, **not** here — so a build needs the capri-desktop
tree available one level above `android/`.

## Build it yourself (what the CI does)

You need **JDK 17**, the **Android SDK (platform 35)** and **Gradle 8.9+**.

```bash
# 1) get the full capri-desktop tree next to this folder
git clone --depth 1 https://github.com/lachydotmcg/capri-desktop.git ../capri-src
# 2) drop this Android project in place of its android/ folder
rm -rf ../capri-src/android && cp -r . ../capri-src/android
# 3) build
cd ../capri-src/android
gradle assembleDebug
```

The APK lands at `app/build/outputs/apk/debug/app-debug.apk`. Install it with
`adb install -r app-debug.apk` (the debug build is `app.capriai.capri.debug`).

## Build it in GitHub Actions (no local Android SDK needed)

The repo includes `.github/workflows/build-capri-apk.yml`. It clones
capri-desktop (assets only), drops this project in as `android/`, builds with
Gradle on a GitHub runner (which already has the Android SDK), and uploads
`Capri-android-debug.apk` as a workflow artifact you can download directly.

Trigger it from the repo's **Actions → Build Capri Android APK → Run workflow**,
or just push a change to this folder (the workflow runs on push).
