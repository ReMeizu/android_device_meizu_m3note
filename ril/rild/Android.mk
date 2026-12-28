# SPDX-License-Identifier: Apache-2.0
# M681 uses RIL_Init and includes RIL_onRequestAck in the vendor callback table.
ifeq ($(TARGET_DEVICE),m3note)
ifeq ($(ENABLE_VENDOR_RIL_SERVICE),true)
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
include device/meizu/common/ril/mtk/rild.mk
LOCAL_CFLAGS += -DMTK_RIL_ENV_REQUEST_ACK
include $(BUILD_EXECUTABLE)
endif
endif
