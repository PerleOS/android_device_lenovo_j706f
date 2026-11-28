#
# SPDX-FileCopyrightText: The PerleOS Project
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, device/lenovo/j706f/device.mk)
$(call inherit-product, vendor/perleos/config/overlays.mk)
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)
$(call inherit-product, vendor/perleos/config/common.mk)

PRODUCT_DEVICE := j706f
PRODUCT_NAME := lineage_j706f
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo TB-J706F
PRODUCT_MANUFACTURER := LENOVO

PRODUCT_GMS_CLIENTID_BASE := android-lenovo

# The kernel leaves USERFAULTFD disabled and has no MREMAP_DONTUNMAP (5.7), which the UFFD GC needs;
# default_art_config.mk enables it whatever the kernel. Set here: that value, inherited through
# full_base.mk, wins over the one in an inherited device makefile.
PRODUCT_ENABLE_UFFD_GC := false
