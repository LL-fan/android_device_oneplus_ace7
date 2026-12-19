/*
 * Minimal stub for the Qualcomm kernel UAPI header <linux/msm_audio.h>.
 *
 * The ace7 tree builds with a *prebuilt* GKI kernel and no kernel source tree, so
 * the generated UAPI headers (vendor/lineage soong module "generated_kernel_includes")
 * cannot be produced. The device tree therefore exports this directory through
 * //device/oneplus/ace7:ace7_stock_kernel_uapi and sets
 *   soong_config_set_bool(lineage_stock_kernel, use_ace7_uapi, true)
 * so every module using "generated_kernel_header_defaults" gets these headers
 * instead.
 *
 * Consumers of msm_audio.h in the QCOM audio stack (ar_osal) only #include it and
 * never reference any symbol from it - the shared memory allocator uses
 * <linux/dma-buf.h> / <linux/dma-heap.h> instead - so an empty header is enough to
 * build. If a HAL ever needs real members, drop in the definitions from the
 * android-6.12 GKI uapi tree.
 */
#ifndef ACE7_STUB_LINUX_MSM_AUDIO_H
#define ACE7_STUB_LINUX_MSM_AUDIO_H

#endif /* ACE7_STUB_LINUX_MSM_AUDIO_H */
