#
# Copyright (C) 2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_SOONG_NAMESPACES += device/asus/X00TD

# Inherit from sdm660-common
$(call inherit-product, device/asus/sdm660-common/sdm660.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2160
TARGET_SCREEN_WIDTH := 1080

# DPM system mode
PRODUCT_PACKAGES += \
    netutils-wrapper-1.0

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    persist.vendor.dpm.feature=11 \
    persist.vendor.dpm.vndr.feature=0

PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.dpmhalservice.enable=1 \
    persist.vendor.tcmd.feature=0

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-dpm.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-dpm.xml

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

PRODUCT_PACKAGES += \
    X00TDFrameworksOverlay \
    X00TDSystemUIOverlay

# PowerHal
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/powerhint-sdm636.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json

# Ramdisk
PRODUCT_PACKAGES += \
    init.asus.X00TD.rc \
    init.goodix.sh

# Wifi
PRODUCT_PACKAGES += \
    X00TDWifiOverlay

# Inherit the proprietary files
$(call inherit-product, vendor/asus/X00TD/X00TD-vendor.mk)
