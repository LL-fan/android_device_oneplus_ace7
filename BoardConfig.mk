#
# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# OnePlus Ace 7 (PYF110 / OP68BB / OP68BBL1 / prjname 26811 / model codename mario)
# SM8850 "canoe", GKI 6.12 prebuilt kernel, 4K pages.
# All model-specific values below were reverse-engineered from the factory package
# F:\OnePlus-ace-7\images -> /root/ace7/stage-f/.
#

USE_PREBUILT_KERNEL ?= true

DEVICE_PATH := device/oneplus/ace7

# Platform plumbing must be seeded before the common BoardConfig is evaluated
BOARD_USES_QCOM_HARDWARE := true
TARGET_BOARD_PLATFORM := canoe

# Super partition size (factory liblp geometry: 18446548992 - 4 MiB group headroom)
BOARD_SUPER_PARTITION_SIZE := 18446548992

# Inherit the SM8850 platform common BoardConfig
include device/oneplus/sm8850-common/BoardConfigCommon.mk

#
# ---- overrides that must come after the common config ----
#

# Security patch: the factory device is already on 2026-10-01. Anything lower
# would be rejected by the bootloader AVB rollback protection.
BOOT_SECURITY_PATCH := 2026-10-01
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# Filesystem types as measured on the factory images: everything is erofs except
# vendor_dlkm, which is ext4 (debugfs opens it, no erofs superblock magic).
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE      := erofs
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE  := erofs
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE     := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE      := erofs
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE         := erofs
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4

# erofs parameters matching the factory images (do NOT set
# BOARD_EROFS_ENABLE_DEDUPE: build/make treats any non-empty value,
# including "false", as "add -E dedupe", and mkfs.erofs 1.8.3 segfaults)
# erofs parameters matching the factory images (BIG_PCLUSTER is enabled there:
# feature_incompat = 0x3).  dedupe is intentionally disabled: erofs-utils 1.8.3
# segfaults (rc=139) on this tree with -Ededupe and build_image rejects that.
BOARD_EROFS_COMPRESSOR := lz4hc,9
BOARD_EROFS_BLOCKSIZE := 4096
BOARD_EROFS_PCLUSTER_SIZE := 65536

# Dynamic partition sizes are derived from the images (same as the factory build);
# do not pin them, our product/odm content is larger than the factory's.
# Bring-up: run SELinux permissive while the OPLUS vendor/odm blobs are matched
# against Lineage's QCOM sepolicy (some OPLUS services have no label yet in it).
BOARD_BOOTCONFIG += androidboot.selinux=permissive

# Vendor command line, copied verbatim from the factory vendor_boot header.  Without it
# the built image ships an empty vendor cmdline: no console=ttynull, no
# qcom_geni_serial.con_enabled=0, no log_buf_len=2M.  On this platform a live GENI console
# with no reader is a classic boot hang, and a missing console= moves kernel panics off
# the intended sink.
BOARD_VENDOR_CMDLINE := video=vfb:640x400,bpp=32,memsize=3072000 log_buf_len=2M \
    nohugevmalloc nosoftlockup console=ttynull qcom_geni_serial.con_enabled=0 \
    buildvariant=user

TARGET_PIN_PARTITION_SIZES ?= false

# Assert
TARGET_OTA_ASSERT_DEVICE := OP68BBL1,OP68BB,PYF110

# Display (factory: ro.sf.lcd_density=560, 1272x2772)
TARGET_SCREEN_DENSITY := 560

# Prebuilt kernel / dtb / dtbo / modules (generated from the factory package)
ifeq ($(USE_PREBUILT_KERNEL), true)
include device/oneplus/ace7-kernel/BoardConfig.mk
endif

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/odm.prop
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/configs/init/fstab.qcom
TARGET_RECOVERY_DENSITY := xxhdpi
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 103

# Vendor blobs (generated from the factory package by gen-blob-tree.py)
include vendor/oneplus/ace7/BoardConfigVendor.mk

# The factory vendor/odm content is shipped verbatim through PRODUCT_COPY_FILES.
# build/make normally refuses ELF binaries and VINTF metadata in PRODUCT_COPY_FILES
# (they are supposed to be modules); both checks are bypassed on purpose here:
# the whole point of this tree is to reuse the *signed, device tuned* factory
# vendor image, and there is no source for those blobs.
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_VINTF_PRODUCT_COPY_FILES := true

# The framework LLNDK provider owns this SONAME globally.
ACE7_LINKER_PROVIDER_EXCLUDE := libcamera_metadata.so
ACE7_VENDOR_IMAGE_CONFIG := device/oneplus/ace7/configs/ace7-vendor-image.json
ACE7_VENDOR_IMAGE_PREPARER := device/oneplus/ace7/configs/prepare-ace7-vendor.py
ACE7_VENDOR_IMAGE_BLOBS := vendor/oneplus/ace7/proprietary/vendor
ACE7_ODM_REQUIRED_LIBS := lib64/vendor.oplus.hardware.subsys-V1-ndk.so
