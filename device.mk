#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/coolpad/CPDAY3

# Dynamic partitions + virtual A/B
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_VIRTUAL_AB_OTA := true

PRODUCT_SHIPPING_API_LEVEL := 30

# Copy the first-stage fstab into the boot ramdisk and vendor.
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/rootdir/fstab.mt6768:$(TARGET_COPY_OUT_RAMDISK)/first_stage_ramdisk/fstab.mt6768 \
    $(DEVICE_PATH)/rootdir/fstab.mt6768:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6768

# MTK IMS: the stock ImsService and its proprietary libraries are kept as
# prebuilts because the source is not available. The APK is pre-signed with
# the platform key so it can join the android.uid.phone shared user.
PRODUCT_PACKAGES += \
    ImsServiceMtk \
    mediatek-common \
    mediatek-framework \
    mediatek-telephony-base \
    mediatek-telephony-common \
    mediatek-telecom-common \
    mediatek-ims-common \
    mediatek-ims-base

# Stock MTK boot jars: ImsService and the MTK telephony stack reference these
# classes from the boot class path on the stock image.
PRODUCT_BOOT_JARS += \
    mediatek-telephony-base \
    mediatek-telephony-common \
    mediatek-common \
    mediatek-framework \
    mediatek-ims-common \
    mediatek-ims-base \
    mediatek-telecom-common

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/prebuilt/libimsma.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libimsma.so \
    $(DEVICE_PATH)/prebuilt/libimsma_adapt.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libimsma_adapt.so \
    $(DEVICE_PATH)/prebuilt/libimsma_rtp.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libimsma_rtp.so \
    $(DEVICE_PATH)/prebuilt/libimsma_socketwrapper.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libimsma_socketwrapper.so \
    $(DEVICE_PATH)/prebuilt/android.hardware.telephony.ims.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.telephony.ims.xml \
    $(DEVICE_PATH)/prebuilt/privapp-permissions-com.mediatek.ims.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-com.mediatek.ims.xml \
    $(DEVICE_PATH)/prebuilt/jars/mediatek-ims-extension-plugin.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/mediatek-ims-extension-plugin.jar \
    $(DEVICE_PATH)/prebuilt/jars/mediatek-ims-legacy.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/mediatek-ims-legacy.jar \
    $(DEVICE_PATH)/prebuilt/jars/mediatek-wfo-legacy.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/mediatek-wfo-legacy.jar \
    $(DEVICE_PATH)/prebuilt/com.mediatek.ims.plugin.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.mediatek.ims.plugin.xml \
    $(DEVICE_PATH)/prebuilt/com.mediatek.ims.legacy.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.mediatek.ims.legacy.xml \
    $(DEVICE_PATH)/prebuilt/com.mediatek.wfo.legacy.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.mediatek.wfo.legacy.xml

# MTK device properties. The bootloader hands us the real values; these only
# need to be present early enough for init and HAL selection.
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware=mt6768 \
    ro.board.platform=mt6768 \
    ro.mediatek.platform=MT6768 \
    ro.vendor.mediatek.platform=MT6768 \
    ro.sf.lcd_density=240 \
    ro.telephony.default_network=9 \
    persist.radio.multisim.config=dsds

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)


PRODUCT_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
