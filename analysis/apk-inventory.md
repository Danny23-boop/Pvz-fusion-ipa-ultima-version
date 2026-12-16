# APK inventory — verified locally

File: `pvz-fusion-latest-mod.apk` (481 MiB on disk)

| Entry | Size (bytes) | Notes |
|---|---:|---|
| `lib/arm64-v8a/libil2cpp.so` | 50,224,576 | Android ARM64 IL2CPP binary |
| `lib/armeabi-v7a/libil2cpp.so` | 42,743,884 | Android ARMv7 IL2CPP binary |
| `lib/arm64-v8a/libunity.so` | 17,421,984 | Android ARM64 Unity runtime |
| `assets/bin/Data/Managed/Metadata/global-metadata.dat` | 8,619,205 | IL2CPP metadata |
| `assets/bin/Data/data.unity3d` | 357,043,028 | Main Unity data bundle |
| `assets/bin/Data/resources.resource` | 34,211,? | Unity resource data; inspect exact entry size from ZIP listing |
| `assets/bin/Data/customaudio.resource` | 68,048,832 | Audio resource |

Runtime version strings found in Unity binaries: `2022.3.62f1c1 (b0109b07edb8)`.

The APK contains no Unity editor project (`Assets/`, `Packages/`, `ProjectSettings/`) and no iOS player binary. `libil2cpp.so` is compiled for Android and is not an iOS library.

The Unity bundle has not been unpacked yet. Do not treat this inventory as an asset extraction or code recovery result.
