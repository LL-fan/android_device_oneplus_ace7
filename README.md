# Device Tree for OnePlus Ace 7 (`ace7` / `PYF110`)

LineageOS device tree for the **OnePlus Ace 7** (`PYF110` / `OP68BBL1`, codename `ace7`, platform `sm8850`).

## Device & Target Info

- **Device**: OnePlus Ace 7 (`PYF110` / `OP68BBL1`)
- **Codename**: `ace7`
- **Platform**: Qualcomm `sm8850`
- **Target ROM**: LineageOS (`lineage_ace7`, Android 17 / `CP2A.260605.016`)
- **Build Fingerprint**: `OnePlus/PYF110/OP68BBL1:17/CP2A.260605.016/C.ee52f0_17ad8e3_178d5ff:user/release-keys`

## Dependencies

- `device/oneplus/sm8850-common`
- [`device/oneplus/ace7-kernel`](https://github.com/LL-fan/android_device_oneplus_ace7-kernel)
- `vendor/oneplus/ace7`

## Kernel Device Trees (`dtb/` & `dts/`)

- `dtb/`: Factory/prebuilt kernel device tree blobs (`000.dtb`–`013.dtb`, 14 files) and `dtbo.img` (24 MB)
- `dts/`: Readable device tree sources (`000.dts`–`013.dts`) decompiled from `dtb/*.dtb` using `dtc -I dtb -O dts`
- Full prebuilt kernel repository (kernel image, DTBs, DTBO, and kernel modules): [LL-fan/android_device_oneplus_ace7-kernel](https://github.com/LL-fan/android_device_oneplus_ace7-kernel)

## Prebuilt Camera APK

`prebuilts/OplusCamera-ace7.apk` (144 MB) exceeds GitHub's 100 MB single-file limit and is distributed via [GitHub Releases](https://github.com/LL-fan/android_device_oneplus_ace7/releases).

Before building, download and place it at `device/oneplus/ace7/prebuilts/OplusCamera-ace7.apk`:

```bash
# Using curl
curl -fL -o device/oneplus/ace7/prebuilts/OplusCamera-ace7.apk \
  https://github.com/LL-fan/android_device_oneplus_ace7/releases/download/v1.0.0/OplusCamera-ace7.apk

# Or using GitHub CLI
gh release download v1.0.0 \
  --repo LL-fan/android_device_oneplus_ace7 \
  --pattern OplusCamera-ace7.apk \
  --dir device/oneplus/ace7/prebuilts
```

## Build

```bash
source build/envsetup.sh
breakfast ace7
mka bacon
```
