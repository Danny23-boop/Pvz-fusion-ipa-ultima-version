# PvZ Fusion iOS reconstruction — starter scaffold

This is an **initial, original iOS prototype scaffold**, not a converted APK and not a complete reconstruction of PvZ Fusion. It intentionally contains no proprietary game art, audio, fonts, or decompiled game code.

## Verified APK facts

- Container: Android APK (`pvz-fusion-latest-mod.apk`)
- Unity runtime version strings: `2022.3.62f1c1` (`b0109b07edb8`)
- Scripting backend: IL2CPP (`lib/arm64-v8a/libil2cpp.so`, `lib/armeabi-v7a/libil2cpp.so`)
- Unity data bundle: `assets/bin/Data/data.unity3d` (357,043,028 bytes)
- IL2CPP metadata: `assets/bin/Data/Managed/Metadata/global-metadata.dat` (8,619,205 bytes)
- Audio resource: `assets/bin/Data/customaudio.resource` (68,048,832 bytes)
- Android application identifier observed in DEX strings: `com.LanPiaoPiao.PlantsVsZombiesRH`

The APK does **not** contain an original Unity editor project. An Android IL2CPP binary cannot be relinked as an iOS app. The Unity asset bundle and metadata still need dedicated extraction/inspection, and recovered data may be incomplete or platform-specific.

## Prototype

The SwiftUI + SpriteKit prototype demonstrates a simple five-lane tower-defense loop with placeholder shapes only. It is a foundation for implementing mechanics and later replacing placeholders with assets that you have permission to use.

## Build in the cloud

The GitHub Actions workflow builds an iOS Simulator app on a macOS runner and uploads the `.app` as an artifact. This is **not an installable IPA**. An IPA for a physical iPhone requires an Apple signing identity and a matching provisioning profile (or another supported signing setup).

1. Open **Actions** and run **Build iOS Simulator prototype**.
2. Download the simulator app artifact to inspect the build output. It cannot be installed on a physical iPhone through Scarlet/ESign.

## Next reconstruction work

1. Inspect the Unity bundle and enumerate textures, sprites, audio, and scenes.
2. Identify the actual gameplay rules and data structures from lawful, available sources.
3. Implement gameplay systems in Swift/SpriteKit or obtain a legitimate iOS Unity project/build pipeline.
4. Replace prototype placeholders only with assets that you are authorized to use.
5. Set up Apple signing and produce a device IPA.
