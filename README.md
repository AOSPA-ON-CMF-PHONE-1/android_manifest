# PenguinOS/AOSPA CMF Phone 1 manifest

This manifest supplies the CMF Phone 1 (`Tetris`) device, prebuilt kernel,
vendor files, MediaTek policy, AOSPA product, and Android 17 compatibility
projects required for the PenguinOS/AOSPA GMS build.

## Fresh checkout

```bash
repo init -u https://github.com/Project-PenguinOS/manifest.git -b celerity
mkdir -p .repo/local_manifests
curl -L https://raw.githubusercontent.com/AOSPA-ON-CMF-PHONE-1/android_manifest/celerity/local_manifests/Tetris.xml \\
  -o .repo/local_manifests/Tetris.xml
repo sync -c --force-sync --no-clone-bundle --no-tags -j$(nproc)
curl -L https://raw.githubusercontent.com/AOSPA-ON-CMF-PHONE-1/android_manifest/celerity/rom-build.sh \\
  -o rom-build.sh
chmod +x rom-build.sh
./rom-build.sh Tetris --gms -j$(nproc)
```

The vendor repository contains proprietary files from the CMF Phone 1 stock
firmware. Redistribution must comply with the applicable vendor licenses.
