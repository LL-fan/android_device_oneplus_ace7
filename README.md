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

## Build

```bash
source build/envsetup.sh
breakfast ace7
mka bacon
```
