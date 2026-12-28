# SPDX-License-Identifier: Apache-2.0
# M681 uses the seven-slot RIL_Env and keeps roamingProtocol in the APN.
# Link against the build-only MediaTek stubs provided by ../linkstubs.
ifeq ($(TARGET_DEVICE),m3note)
ifeq ($(BOARD_PROVIDES_LIBRIL),true)
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
include device/meizu/common/ril/mtk/libril.mk
LOCAL_CFLAGS += -DMTK_RIL_ENV_REQUEST_ACK
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libutils \
    libcutils \
    libhardware_legacy \
    libbinder \
    libm3note_ril_link_rilmtk \
    librilutils \
    libm3note_ril_link_mtkril \
    android.hardware.radio@1.0 \
    android.hardware.radio.deprecated@1.0 \
    libhidlbase
include $(BUILD_SHARED_LIBRARY)
endif
endif
