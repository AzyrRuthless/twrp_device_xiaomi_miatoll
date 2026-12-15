#
# Copyright (C) 2020-2026 The TeamWin Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),miatoll)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
