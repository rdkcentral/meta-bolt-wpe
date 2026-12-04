DESCRIPTION = "Tool to optimize PNG images"
SECTION = "console/graphics"
HOMEPAGE = "http://pmt.sourceforge.net/pngcrush"
PR = "r1"

SRC_URI = "${SOURCEFORGE_MIRROR}/pmt/pngcrush-${PV}.tar.gz;name=src"

SRC_URI[src.md5sum] = "0c4dad7893a4014d8bb28b24a0dd33e6"
SRC_URI[src.sha256sum] = "bac37d4b2be88d7e88aadcde9661beb3a513a90e7d26784f906c1e2da8ba332e"

LICENSE="pngcrush"
LIC_FILES_CHKSUM = " \
        file://LICENSE;md5=640acd2390bc00f73c8ac3c3454954d2 \
        file://cexcept.h;beginline=10;endline=18;md5=b6e6b976a3c53aef5e37b55e8214f0d4 \
"

#DEPENDS += "libsdl-net smpeg"

EXTRA_OEMAKE = "CC='${CC}' CFLAGS='${CFLAGS}' LD='${CC} ${LDFLAGS}'"

do_install () {
        install -d ${D}${bindir}
        install -m 755 ${BPN} ${D}${bindir}
}

BBCLASSEXTEND = "native nativesdk"

NATIVE_INSTALL_WORKS = "1"
