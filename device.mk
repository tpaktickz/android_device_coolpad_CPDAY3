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
    $(DEVICE_PATH)/rootdir/fstab.mt6768:$(TARGET_COPY_OUT_RECOVERY)/root/first_stage_ramdisk/fstab.mt6768 \
    $(DEVICE_PATH)/rootdir/fstab.mt6768:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6768

# MTK device properties.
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

PRODUCT_PACKAGES += 30.0.cil
