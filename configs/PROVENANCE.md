# configs/ — 机型配置文件清单与安装归属

> **这份目录的性质：全部是「原厂原文件 + 出处可查」的副本，不是新建内容。**
> 每个文件都是从 `/root/ace7/stage-f/`（`F:\OnePlus-ace-7\images` 解包，A17 原厂）
> 逐字节复制，md5 与官方一致。
>
> **⚠️ 关键结论（先读）：这 18 个文件的目标路径已经全部由 blob 树提供**
> （`vendor/oneplus/ace7/ace7-vendor.mk` 里逐条 `PRODUCT_COPY_FILES`），
> 所以 **device.mk 不应该再为它们增加 `PRODUCT_COPY_FILES`** —— 同一目标路径两个
> 生产者会互相覆盖，且 make 会给 "overriding recipe" 警告；一旦两份内容不同，
> 谁赢取决于规则顺序，是最难查的一类问题。
> 本目录的用途是：① 评审/比对（不用再解包官方包）；② 需要**改某个值**时，
> 从这里的副本改、并把 blob 清单里对应那条删掉（或改用 `prebuilt_etc` 覆盖规则）。

| # | 设备树路径 | 官方来源（相对 `stage-f/`） | 字节 | md5 | 目标路径 | 已由 blob 提供？ |
|---|---|---|---:|---|---|---|
| 1 | `configs/audio/audio_policy_configuration.xml` | `odm/etc/audio/audio_policy_configuration.xml` | 13,973 | `008bd4c0d07ebb5df2504cf5ef0c7d47` | `/odm/etc/audio/audio_policy_configuration.xml` | 是（ace7-vendor.mk:3740） |
| 2 | `configs/audio/audio_policy_volumes.xml` | `odm/etc/audio/audio_policy_volumes.xml` | 30,338 | `9aaa4835a27f907957aca10553c34619` | `/odm/etc/audio/audio_policy_volumes.xml` | 是（:3741） |
| 3 | `configs/audio/audio_module_config_primary.xml` | `odm/etc/audio/audio_module_config_primary.xml` | 34,425 | `d29921650c8e943f2c8da6647a082f2a` | `/odm/etc/audio/audio_module_config_primary.xml` | 是（:3739） |
| 4 | `configs/audio/default_volume_tables.xml` | `vendor/etc/default_volume_tables.xml` | 5,133 | `d3faec95e0929c100c89487a0e948d51` | `/vendor/etc/default_volume_tables.xml` | 是（:627） |
| 5 | `configs/display/displayconfig.xml` | `vendor/etc/displayconfig/display_id_4630946850534658451.xml` | 7,366 | `e78fa6de4b6f0bef0959fefe6d105219` | `/vendor/etc/displayconfig/display_id_…8451.xml` | 是（:659，官方 5 个 id 全在） |
| 6 | `configs/touch/vnd_touch_project_config.xml` | `odm/firmware/tp/mario/vnd_touch_project_config.xml` | 919 | `a7de9d625e42386dbbdc85109539c417` | `/odm/firmware/tp/mario/vnd_touch_project_config.xml` | 是（:6341） |
| 7 | `configs/touch/vnd_touch_scene_config_main.xml` | `odm/firmware/tp/mario/vnd_touch_scene_config_main.xml` | 17,490 | `7412f5481842ff2352b5980eec44508d` | `/odm/firmware/tp/mario/vnd_touch_scene_config_main.xml` | 是（:6342） |
| 8 | `configs/touch/vnd_edge_touch_config_main.xml` | `odm/firmware/tp/mario/vnd_edge_touch_config_main.xml` | 25,590 | `bf9218911498f31b0d6b310be8b184ae` | `/odm/firmware/tp/mario/vnd_edge_touch_config_main.xml` | 是（:6340） |
| 9 | `configs/haptic/lra_model_0.conf` | `odm/etc/lra_model_0.conf` | 3,104 | `8c04165918bb16029ceefa6bec7b2095` | `/odm/etc/lra_model_0.conf` | 是（:5057） |
| 10 | `configs/haptic/HapticsPolicy.xml` | `vendor/etc/HapticsPolicy.xml` | 3,975 | `bb1fe4144adad27fbcafdc70541c4035` | `/vendor/etc/HapticsPolicy.xml` | 是（:475） |
| 11 | `configs/haptic/Hapticsconfig.xml` | `vendor/etc/Hapticsconfig.xml` | 21,375 | `7d97c993e7d7f5ee353af7bd35689b72` | `/vendor/etc/Hapticsconfig.xml` | 是（:476） |
| 12 | `configs/sensors/mario_qrd_ois_system.json` | `odm/etc/sensor/config/mario_qrd_ois_system.json` | 3,978 | `3c5d3c92f94a43098bc476ca7aea4081` | `/odm/etc/sensor/config/mario_qrd_ois_system.json` | 是（:6052） |
| 13 | `configs/thermal/sys_high_temp_protect_26811.xml` | `odm/etc/temperature_profile/sys_high_temp_protect_26811.xml` | 2,242 | `d160d52273dbcfb3ce49613985538719` | `/odm/etc/temperature_profile/sys_high_temp_protect_26811.xml` | 是（:6086） |
| 14 | `configs/fastchg/charging_hyper_mode_config.txt` | `odm/firmware/fastchg/26811/charging_hyper_mode_config.txt` | 1,015 | `c2dc4cb5a0a3f66b0eff9b359e0cd899` | `/odm/firmware/fastchg/26811/charging_hyper_mode_config.txt` | 是（:6271） |
| 15 | `configs/fastchg/fan_charging_hyper_mode_config.txt` | `odm/firmware/fastchg/26811/fan_charging_hyper_mode_config.txt` | 1,039 | `fca55e88166425fc443caff519c478af` | `/odm/firmware/fastchg/26811/fan_charging_hyper_mode_config.txt` | 是（:6272） |
| 16 | `configs/nfc/libnfc-mtp-SN220.conf_26811` | `odm/etc/nfc/libnfc-mtp-SN220.conf_26811` | 60,400 | `fb32640b5aa6dd8bdce14fe96c7b495f` | `/odm/etc/nfc/libnfc-mtp-SN220.conf_26811` | 是（:5095） |
| 17 | `configs/init/fstab.qcom` | `vendor/etc/fstab.qcom` | 15,640 | `34fe1e5facdfad83b4d48330cd98ede5` | `/vendor/etc/fstab.qcom` | 是（:666）**注意见下** |
| 18 | `configs/init/charger_fstab.qcom` | `vendor/etc/charger_fstab.qcom` | 2,673 | `ad46600c2e25c851ed178ab0e74d2615` | `/vendor/etc/charger_fstab.qcom` | 是（:581） |

## 17/18（fstab）为什么特别标出来

`sm8850-common/init/fstab.qcom` 与官方那份**不是**同一个东西：官方 104 行含
`my_product / my_stock / my_region …` 挂载与 overlayfs 叠加、`oplusreserve2`、
`avb_keys=/vendor/etc/oplus_avb.pubkey`；common 的 62 行都没有。但 **Lineage 不建
my_\* 分区**，所以官方版直接拿来当活动 fstab 会挂载失败（找不到分区）。

→ 本目录这两份是**参考副本**（用来对照、以及给 `TARGET_RECOVERY_FSTAB` 做定制基线），
**不要**在没有裁剪 my_\* 条目的情况下直接用作 `TARGET_RECOVERY_FSTAB`。

## 没有放进来的

| 项 | 原因 |
|---|---|
| `odm/etc/wifi/*`（`wifi.cfg`、`wifisar.cfg`、`sar-vendor-cmd.xml`、`kiwi/bdwlan.elf`、`regdb.bin`…） | 全部已由 odm blob 提供；WiFi 模组选型靠 `ro.vendor.wifi.model=wcn7851` + `modules.load` 里的 `qca_cld3_kiwi_v2`，不是靠这些文件。同理没有建 `configs/wifi/`（空目录没有意义） |
| `odm/etc/camera/`（859 文件 / 1.196 GB） | 纯 blob；唯一用途是读 `CameraHWConfiguration.config:2,7` 得到 `Project=26811` / `Sensor=mariomain,mariofront,mariowide` |
| `odm/etc/PanelChaplin/`（26 文件 / 2.76 MB）、`qdcm_calib_data_AA652_*`（965 KB）、`demura_config_*`（2.6 MB） | blob（面板校准数据，display HAL 直接按面板名 AA652_P_3_A0041 找） |
| `odm/etc/vibrator/809/def/*.bin`（78 文件 / 1.58 MB） | blob（马达 ID 809 的效果表） |
| `vendor/etc/audio/sku_canoe|sku_alor/*` | blob；且 `sm8850-common/common.mk:122-127` 已经拷了自己那份 `audio_policy_configuration.xml`，与官方只差 2 行注释（见 `common/audit.md` §3.4） |
| `vendor/etc/display/*`（DPU/LTM/panel json，31 文件） | blob，且是多面板通用文件 |
| `system_ext/etc/{display_brightness_config_*,sys_charger_config,sys_wifi_par_config_list,…}` | 归 `/system_ext` 的 OPLUS 应用读；Lineage 不装那些应用。`common/audit.md` 建议逐个 grep 反查后再决定 → 列入报告「待确认」 |
| `odm/etc/26811/flags.prop` | **0 字节**（见报告：这正是 `import .../build.default.prop` 那条死指令的来源之一） |
