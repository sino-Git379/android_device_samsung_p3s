#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from universal2100
$(call inherit-product, device/samsung/universal2100-common/common.mk)

# Inherit from the proprietary version
$(call inherit-product, vendor/samsung/p3s/p3s-vendor.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Audio
# TODO(p3s): replace configs/audio/mixer_paths.xml with the one from stock
# G998B /vendor/etc/mixer_paths.xml (Ultra has different amps/mics).
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

# Camera - ID=50 is the 10x telephoto, ID=52 is the 3x telephoto
$(call soong_config_set,samsungCameraVars,extra_ids,50,52)

# Display
# TODO(p3s): display_id below is the S21 (o1s) panel. Get the real id for the
# Ultra panel (s6e3had) from `dumpsys display | grep uniqueId` on the phone,
# and build displayconfig.xml from the stock /vendor/etc/displayconfig/ file.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/displayconfig.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4633128672291735937.xml

# Recovery/vendor_boot firmware
# y792 = touchscreen, w9020 = S Pen digitizer, vl53l5 = laser AF
PRODUCT_COPY_FILES += \
    vendor/samsung/p3s/proprietary/vendor/firmware/y792_p3.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/y792_p3.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/y792_p3.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/y792_p3.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c0.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/w9020_p3_c0.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c0.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/w9020_p3_c0.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c1.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/w9020_p3_c1.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c1.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/w9020_p3_c1.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c2.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/w9020_p3_c2.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c2.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/w9020_p3_c2.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c3.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/w9020_p3_c3.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/w9020_p3_c3.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/w9020_p3_c3.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/p3_vl53l5.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/p3_vl53l5.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/p3_vl53l5.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/p3_vl53l5.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/p3_00_generic_xtalk_shape.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/p3_00_generic_xtalk_shape.bin \
    vendor/samsung/p3s/proprietary/vendor/firmware/p3_00_generic_xtalk_shape.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/p3_00_generic_xtalk_shape.bin

# Sensors
# TODO(p3s): take hals.conf from stock G998B /vendor/etc/sensors/hals.conf
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sensors/hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/hals.conf

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)
