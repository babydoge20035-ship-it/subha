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

## Bringing another app from a harness into this pipeline

Apps built by an AI harness arrive as a finished APK with a throwaway signing
key, which is why they will not install over an older copy of themselves. To
give one the same treatment as this app:

1. Get the APK from him and decompile it: `apktool d app.apk -o project`.
2. Put the project in a new public repo (keep `smali/`, `res/`, the manifest and
   `apktool.yml`; drop `build/` and any `.orig` files).
3. Bump `versionCode` / `versionName` in `apktool.yml` so it installs over what
   he already has.
4. Generate one keystore for that app and store it as four repository secrets:
   `ANDROID_KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`,
   `KEY_PASSWORD`.
5. Copy `.github/workflows/build-apk.yml` from here. Replace the expected
   fingerprint with that keystore's certificate SHA-256 (lowercase, no colons),
   which the workflow checks against the finished APK before publishing.
6. Push. A green run means every future build of that app installs over the
   last one.

The smali in such a repo is the app's own code from his APK. Nothing is
reimplemented, and the built APK is verified against the original: same entries,
same classes, same resources, same raw assets.
