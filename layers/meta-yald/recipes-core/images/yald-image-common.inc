require recipes-bootc/images/bootc-image-base.bb

IMAGE_INSTALL:append = " avahi-daemon"
IMAGE_INSTALL:append = " firewalld"
IMAGE_INSTALL:append = " watchdog"

IMAGE_FSTYPES += "wic.vmdk"
