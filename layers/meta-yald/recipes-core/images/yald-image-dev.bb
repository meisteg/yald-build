require recipes-core/images/yald-image-common.inc

IMAGE_FEATURES:append = " allow-empty-password"
IMAGE_FEATURES:append = " allow-root-login"
IMAGE_FEATURES:append = " empty-root-password"

# Common tools

IMAGE_INSTALL:append = " bash"
IMAGE_INSTALL:append = " bmaptool"
IMAGE_INSTALL:append = " coreutils"
IMAGE_INSTALL:append = " htop"
IMAGE_INSTALL:append = " inetutils-ifconfig"
IMAGE_INSTALL:append = " omping"
IMAGE_INSTALL:append = " util-linux"

# Machine specific tools

IMAGE_INSTALL:append:yald-x86-64 = " pcimem"
IMAGE_INSTALL:append:yald-x86-64 = " pciutils"

# Do not want many of the sysext defaults set in bootc-image-base.
# Because :append was used, need to use an anonynous Python function
# (which runs after :append and :remove are evaluated) to set
# BOOTC_SYSEXT_IMAGES to the desired value.
python () {
    d.setVar('BOOTC_SYSEXT_IMAGES', 'bootc-sysext-example')
}
