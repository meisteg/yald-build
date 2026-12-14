require recipes-core/images/core-image-minimal.bb

IMAGE_INSTALL:append = " avahi-daemon"
IMAGE_INSTALL:append = " firewalld"
IMAGE_INSTALL:append = " watchdog"
