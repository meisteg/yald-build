FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# The linux-%.bbappend in meta-virtualization doesn't include the virtualization
# components unless a Yocto kernel is used. However, when the virtualization
# include is made here, a duplicate include warning is seen. Inhibit the include
# (which is skipped) in meta-virtualization to avoid this warning.
SKIP_META_VIRT_KERNEL_INCLUDE = "1"
META_VIRT_KERNEL_CHECK_WARNING_INHIBIT = "1"
require ${@bb.utils.contains('DISTRO_FEATURES', 'virtualization', 'recipes-kernel/linux/linux-yocto_virtualization.inc', '', d)}

SRC_URI += " \
    file://firewalld.cfg \
    file://vfio.cfg \
    file://watchdog.cfg \
    file://kernel-config.cfg \
    file://vmware-display.cfg \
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
