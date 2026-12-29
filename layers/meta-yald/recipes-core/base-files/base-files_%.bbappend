FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://yald-aliases.sh \
"

do_install:append () {
    install -d ${D}${sysconfdir}/profile.d/
    install -m 0644 ${S}/yald-aliases.sh ${D}${sysconfdir}/profile.d/
}
