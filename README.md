# AOSPA on CMF Phone 1 (`Tetris`, MT6878)

This organization contains the CMF Phone 1 device tree, inline kernel platform
setup, vendor files, MediaTek hardware/policy, AOSPA product, compatibility
libraries, and the local manifest needed to build PenguinOS/AOSPA.

## Recommended: one-command setup

Start in a new, empty directory:

```bash
mkdir aospa-tetris
cd aospa-tetris
curl -fsSL https://raw.githubusercontent.com/AOSPA-ON-CMF-PHONE-1/android_manifest/calcite/setup-tetris.sh | bash
```

The setup script initializes the PenguinOS base manifest, installs the Tetris
manifest, synchronizes all required repositories, and downloads the build
helper. Build the GMS ROM with:

```bash
./rom-build.sh Tetris --gms -j$(nproc)
```

For a vanilla build:

```bash
./rom-build.sh Tetris --vanilla -j$(nproc)
```

## Updating an existing checkout

```bash
repo sync -c --force-sync --no-clone-bundle --no-tags -j$(nproc)
./rom-build.sh Tetris --gms -j$(nproc)
```

Use `./rom-build.sh Tetris --gms -c` only when a clean build is specifically
needed; it removes the build output.

## Important notes

- `local_manifests/Tetris.xml` contains the complete Tetris bring-up manifest:
  device tree, vendor blobs, MediaTek hardware/sepolicy, AOSPA vendor, hardware
  compatibility, Dolby, Soong, tinycompress, recovery, WPA supplicant, and the
  inline Linux 6.1 Kleaf kernel platform with MT6878 device modules.
- Kernel source/modules, BCR, ViPER4AndroidFX and signing keys that are not
  hosted in this organization are synced from their upstream GitHub
  repositories by the same manifest.
- The kernel and modules are built inline with Kleaf; the old prebuilt
  `Tetris-kernel` project is no longer used by the build.
- The resulting ROM is a `userdebug` test build unless you explicitly sign it
  with your own key mapping. Physical boot and hardware functionality still
  require device testing.
- The vendor repository contains proprietary files from CMF Phone 1 stock
  firmware. Redistribution must comply with the applicable vendor licenses.
