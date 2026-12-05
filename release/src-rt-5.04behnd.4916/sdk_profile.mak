#
# Broadcom SDK generation used by the BCM4916 platform tree.
#
# The SDK generation is model specific: the rc/httpd/shared Makefiles and
# shared.h all branch on ASUSWRT_BRCM_SDK_VERSION, and each model expects the
# prebuilt object names that belong to its own generation.
#
#   WIFI7_SDK_20231126 -> prebuild/wps_pbcd_be.o
#                          prebuild/hostapd_config_be.o
#   WIFI7_SDK_20241007 -> prebuild/wps_pbcd_be_369_61.o
#                          prebuild/hostapd_config_be_369_61.o
#
# The models below are the WIFI7_SDK_20241007 generation.  This is not a
# free choice, it is what the tree itself already assumes:
#   * release/src/router/tuxera/Makefile selects broadcom_arm_be_6764 for
#     "RT-BE58_GO RT-BE58U_V2 TUF-BE3600_V2 RT-BE55" only when
#     ASUSWRT_BRCM_SDK_VERSION is WIFI7_SDK_20241007.
#   * release/src/router/shared/shared.h only uses the plain RTKSWITCH_IOCTL
#     encoding for TUFBE3600_V2 when WIFI7_SDK_20241007 is selected.
#   * The ASUS GPL release of the TUF-BE3600_V2 ships
#     release/src-rt-5.04behnd.4916/sdk_profile.mak with exactly
#     "export ASUSWRT_BRCM_SDK_VERSION=WIFI7_SDK_20241007".
#
# Every other model served by this tree stays on WIFI7_SDK_20231126.
#
# NOTE: this file is included before the top level Makefile computes
# BUILD_NAME, so derive it here when it is not already in the environment.
#
ifeq ($(BUILD_NAME),)
BUILD_NAME := $(shell echo $(MAKECMDGOALS) | tr a-z A-Z)
endif

ifeq ($(BUILD_NAME),$(filter $(BUILD_NAME),RT-BE58_GO RT-BE58U_V2 TUF-BE3600_V2 RT-BE55))
export ASUSWRT_BRCM_SDK_VERSION=WIFI7_SDK_20241007
else
export ASUSWRT_BRCM_SDK_VERSION=WIFI7_SDK_20231126
endif
