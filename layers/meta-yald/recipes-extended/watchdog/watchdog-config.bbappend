FILESEXTRAPATHS:prepend := "${THISDIR}/watchdog-config:"

# Ensure our configured kernel module is present on the target image.
RRECOMMENDS:${PN} += 'kernel-module-itco-wdt'
RRECOMMENDS:${PN} += 'kernel-module-lpc-ich'
RRECOMMENDS:${PN} += 'kernel-module-mfd-core'
