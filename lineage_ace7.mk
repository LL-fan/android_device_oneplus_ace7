#
# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from ace7 device
$(call inherit-product, device/oneplus/ace7/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_ace7
PRODUCT_DEVICE := ace7
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := PYF110

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

# Official identity, taken verbatim from the factory my_manifest partition
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-user 17 CP2A.260605.016 C.ee52f0_17ad8e3_178d5ff release-keys" \
    BuildFingerprint=OnePlus/PYF110/OP68BBL1:17/CP2A.260605.016/C.ee52f0_17ad8e3_178d5ff:user/release-keys \
    DeviceName=OP68BBL1 \
    DeviceProduct=PYF110 \
    SystemDevice=OP68BBL1 \
    SystemName=PYF110

# OEM camera port replaces the Lineage camera application.
PRODUCT_PACKAGES := $(filter-out Aperture ApertureLensLauncher ApertureFrameworksBaseOverlay,$(PRODUCT_PACKAGES))
PRODUCT_PACKAGES += Ace7OplusCamera
