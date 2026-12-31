do_install:append() {
    sed -i 's/^timeout=10/timeout=1/' "${D}${nonarch_libdir}/ostree/ostree-grub-generator"
}
