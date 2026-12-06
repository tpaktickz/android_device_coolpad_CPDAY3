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

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="full_L71E_A_4_64_LY_6590_CP_BT40-user 11 RP1A.200720.011 1759117380 release-keys"

BUILD_FINGERPRINT := coolpad/CPDAY3/L71E:11/RP1A.200720.011/1759117380:user/release-keys

