# overlay/ — 机型专属预编译 RRO（project 26811）

## 为什么只有 5 个

官方固件里 `overlay/*.apk` 共 **84 个 / 46,359,873 B**（逐分区统计见
`/root/ace7/ace7-plan/cfg/inventory.md` §1.1）。判定后只有 **5 个**是「机型专属」，
即文件名带 `26811`、内容为该机型的面板/运营商/壁纸资源的 RRO：

| 模块名（`overlay/Android.bp`） | APK 文件名 | 字节 | md5 | targetPackage |
|---|---|---:|---|---|
| `ace7-SystemUIResOverlay-26811` | `com.android.SystemUIResOverlay.26811.apk` | 188,588 | `5e8ad156dfe905c779069a71f249dd28` | `com.android.systemui` |
| `ace7-FrameworkResOverlayDisplay-26811` | `android_framework_res_overlay.display.product.26811.apk` | 16,734 | `2326032049250d9b0b8b09339b6fe1fd` | `android` |
| `ace7-FrameworkResOverlayNetwork-26811` | `framework_res_overlay.network.26811.apk` | 12,638 | `c0ed4bcb36bfc45c6f33218da74f8a73` | `android` |
| `ace7-CarrierConfigOverlay-26811` | `CarrierConfigOverlay.product.26811.apk` | 41,380 | `2162f665d2cc4bfab09e2b2a69216a28` | `com.android.carrierconfig` |
| `ace7-WallpaperLivepickerOverlay-26811` | `com.android.wallpaper.livepicker.overlay.26811.apk` | 8,004,240 | `745b35538df27f3959aabec6590719c2` | `com.android.wallpaper.livepicker` |

来源全部是 `stage-f/my_product/overlay/`（逐字节复制，md5 与官方一致）。
targetPackage 取自 `/root/ace7/ace7-plan/raw/20-apkmanifests.txt`（二进制 Manifest 的
utf16le strings）。

SystemUI 那一个是 **三段式音量键折叠提示图**（`threekey_volume_folded_*_guide_pic`
共 24 张，见 raw/20-apkmanifests.txt:7-13）。它在 AOSP/Lineage 的 SystemUI 上属于
**无害但无效**：那些资源名只存在于 OPLUS 版 SystemUI，idmap 匹配不到就什么都不覆盖。
保留它是为了「该机型原样」，如果追求干净可以删掉它和对应的 `PRODUCT_PACKAGES` 行。

## 明确没有放进来的（以及原因）

| 来源 | 为什么不放 |
|---|---|
| `product/overlay/*ResCommon*.apk`（18 个）、`*__nosdcard__auto_generated_characteristics_rro.apk` | Google mainline / AOSP 自动生成的 characteristics RRO，AOSP 源码树自己会产出；Lineage 版本号不同，硬塞会冲突 |
| `my_product/overlay/SystemUIFingerprintRes_17_0_New_*.apk`（23 个，≈43 MB） | OPLUS SystemUI 的 FOD 指纹动画资源，AOSP SystemUI 没有同名资源，且体积巨大 |
| `my_product/overlay/oplus_framework_res_rro_oneplus.apk`、`my_stock/overlay/OplusFwkResOverlay.apk` | 宿主是 `com.oplus.framework.res`（ColorOS 框架），Lineage 无此包 |
| `my_stock/overlay/OplusSystemuiResOverlay.apk` | 目标是 OPLUS 版 SystemUI（资源 ID 表不同），硬装会崩 |
| `vendor/overlay/*.apk`（9 个）、`odm/overlay/framework_res_overlay_Network.apk` | 已在 vendor/odm blob 里，设备树不需要 |
| `system_ext/overlay/{NetworkStackOverlayCHN,ServiceConnectivityResourcesOverlayCHN,OplusPermissionControllerOverlay,SafetyCenterStylesOverlay}.apk` | 目标包是 AOSP，但审计建议「源码 RRO 复刻」（`inventory.md` §1.2 B）；本次没做源码工程，属待办 |
| `my_product/overlay/GmsConfigOverlay*` | 无 GMS |

## 注意：签名

这些 APK 是 OPLUS 平台签名。RRO 是否生效取决于目标包签名与 overlay 的
签名策略（`OverlayManagerService` 对预装 overlay 的处理）。`com.android.systemui` /
`android` / `com.android.carrierconfig` 在 Lineage 上是用另一把 key 签的，
如果运行时 `cmd overlay list` 显示 `--- target` 而不是 `--- enabled`，
那是签名/资源名不匹配造成的，属预期，不会导致不开机。详见报告「风险」一节。
