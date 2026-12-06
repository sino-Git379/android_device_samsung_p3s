#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from p3s device
$(call inherit-product, device/samsung/p3s/device.mk)

# Inherit from common lineage configuration
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Boot animation
TARGET_BOOT_ANIMATION_RES := 1440

PRODUCT_NAME := lineage_p3s
PRODUCT_DEVICE := p3s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G998B
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Use the latest approved GMS identifiers
# TODO(p3s): put the latest G998B firmware version here (e.g. from samfw/frija),
# format is the same as o1s: G998BXX....... in all three places below.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="p3sxxx-user 15 AP3A.240905.015.A2 G998BXXXXXXXX release-keys" \
    BuildFingerprint=samsung/p3sxxx/p3s:11/RP1A.200720.012/G998BXXXXXXXX:user/release-keys \
    DeviceProduct=p3sxxx \
    SystemName=p3sxxx

# Define PDA property for camera
PRODUCT_SYSTEM_PROPERTIES += \
    ro.build.PDA=G998BXXXXXXXX
