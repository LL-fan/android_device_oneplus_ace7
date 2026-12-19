#
# Prebuilt APKs of the OnePlus Ace 7 (PYF110) device tree.
#
# build/make refuses .apk files in PRODUCT_COPY_FILES ("Prebuilt apk found in
# PRODUCT_COPY_FILES ... use BUILD_PREBUILT instead"), so the few apks that live
# in this tree are declared here as PRESIGNED prebuilts.
#
LOCAL_PATH := $(call my-dir)

# Static RRO for Settings' default device name ("OnePlus Ace 7").
# Built by /root/ace7/scripts/build-devicename-rro.sh (aapt2 + apksigner, platform key).
include $(CLEAR_VARS)
LOCAL_MODULE := ace7-device-name
LOCAL_MODULE_OWNER := oneplus
LOCAL_SRC_FILES := prebuilts/ace7-device-name.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_PATH := $(TARGET_OUT_SYSTEM_EXT)/overlay
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_DEX_PREOPT := false
LOCAL_SYSTEM_EXT_MODULE := true
LOCAL_IS_RUNTIME_RESOURCE_OVERLAY := true
LOCAL_MODULE_STEM := ace7-device-name
include $(BUILD_PREBUILT)
