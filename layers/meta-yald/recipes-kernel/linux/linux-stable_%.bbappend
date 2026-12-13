FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://firewalld.cfg \
    file://vfio.cfg \
    file://watchdog.cfg \
    file://kernel-config.cfg \
"

# Required for firewalld
KERNEL_FEATURES:append = " nf_tables.scc"

# Required to filter CVEs that don't apply
# See also: https://docs.yoctoproject.org/singleindex.html#improve-kernel-cve-report-py
KERNEL_FEATURES:append = " debug-kernel.scc"

# Set KERNEL_FEATURES based on DISTRO_FEATURES
KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "alsa", "", "disable-sound.scc", d)}"
KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "bluetooth", "", "disable-bluetooth.scc", d)}"
KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "wifi", "", "disable-wifi.scc", d)}"
