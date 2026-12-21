# Subha (سبحة إلكترونية)

The Arabic tasbih app: daily goals, per-dhikr stats, reminders, themes, a
progress ring and a click sound.

This repository holds the app as an apktool project, exported from the APK that
was built for it. The smali is the app's actual code: nothing has been
reimplemented, so the behaviour is exactly the app that exists.

## How a build works

`.github/workflows/build-apk.yml` runs on every push to `main` and on demand:

1. restores the signing keystore from repository secrets,
2. rebuilds the APK from this project with `apktool b`,
3. aligns it with `zipalign` and signs it with `apksigner` (v1, v2 and v3),
4. reads the certificate back out of the finished APK and **fails** if it is
   not the expected one,
5. publishes the APK as a workflow artifact and as a release asset.

Every build is signed with the same key, so each new version installs straight
over the previous one.

## Changing the app

- version: `versionCode` / `versionName` in `apktool.yml`
- name and text: `res/values/strings.xml`
- colours: `res/values/colors.xml`
- screens: `res/layout/*.xml`
- behaviour: `smali/com/example/subha/*.smali`

## Signing secrets

`ANDROID_KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`.
No signing material is stored in this repository.
