# PenguinOS/AOSPA CMF Phone 1 (`Tetris`)

This organization contains the CMF Phone 1 device tree, prebuilt kernel,
vendor files, MediaTek policy, AOSPA product, compatibility libraries, and
the local manifest needed to build PenguinOS/AOSPA.

## Recommended: one-command setup

Start in a new, empty directory:

```bash
mkdir aospa-tetris
cd aospa-tetris
curl -fsSL https://raw.githubusercontent.com/AOSPA-ON-CMF-PHONE-1/android_manifest/celerity/setup-tetris.sh | bash
```

The setup script initializes the PenguinOS manifest, installs the Tetris
manifest, synchronizes all organization repositories, and downloads the build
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

- No additional device repository is required beyond `Tetris.xml`. The old
  working-tree manifest also listed BCR, but Tetris does not inherit or use it.
- Private signing keys are intentionally not included. Builds use the standard
  Android test keys unless you provide your own local signing-key mapping.
- The build uses the existing prebuilt Tetris kernel; it does not compile a
  replacement kernel.
- The resulting ROM is a `userdebug` test build signed with test keys.
- Physical boot and hardware functionality still require device testing.
- The vendor repository contains proprietary files from CMF Phone 1 stock
  firmware. Redistribution must comply with the applicable vendor licenses.
