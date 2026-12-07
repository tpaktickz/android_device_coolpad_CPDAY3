#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from the device configuration.
$(call inherit-product, device/coolpad/CPDAY3/device.mk)

PRODUCT_NAME := lineage_CPDAY3
PRODUCT_DEVICE := CPDAY3
PRODUCT_BRAND := Coolpad
PRODUCT_MODEL := CPDAY3
PRODUCT_MANUFACTURER := Coolpad

PRODUCT_GMS_CLIENTID_BASE := android-coolpad


BUILD_FINGERPRINT := coolpad/CPDAY3/L71E:11/RP1A.200720.011/1759117380:user/release-keys


# Recovery-as-boot devices keep the normal-boot ramdisk under
# /first_stage_ramdisk; this installs init_first_stage and friends there.
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)
