SUMMARY = "Google Noto Sans and Noto Serif fonts - Latin, Greek, Cyrillic"
HOMEPAGE = "https://github.com/notofonts/latin-greek-cyrillic"
LICENSE = "OFL-1.1"
LIC_FILES_CHKSUM = "file://OFL.txt;md5=ead60c8cdf357c455cf69725c35c3b2d"

SECTION = "fonts"
INHIBIT_DEFAULT_DEPS = "1"

inherit allarch fontcache

SRC_URI = " \
    https://github.com/notofonts/latin-greek-cyrillic/releases/download/NotoSans-v${PV}/NotoSans-v${PV}.zip;name=sans \
    https://github.com/notofonts/latin-greek-cyrillic/releases/download/NotoSerif-v${PV}/NotoSerif-v${PV}.zip;name=serif \
    file://31-noto-sans-serif-aliases.conf \
"
SRC_URI[sans.sha256sum] = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5"
SRC_URI[serif.sha256sum] = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1"

S = "${WORKDIR}"

RDEPENDS:${PN}-sans = "${PN}-common"
RDEPENDS:${PN}-serif = "${PN}-common"
RDEPENDS:${PN}-common = ""

do_install() {
    install -d ${D}${datadir}/fonts/truetype/

    for style in Regular Bold Italic BoldItalic; do
        install -m 0644 ${WORKDIR}/NotoSans/unhinted/ttf/NotoSans-${style}.ttf \
            ${D}${datadir}/fonts/truetype/
        install -m 0644 ${WORKDIR}/NotoSerif/unhinted/ttf/NotoSerif-${style}.ttf \
            ${D}${datadir}/fonts/truetype/
    done

    install -d ${D}${sysconfdir}/fonts/conf.d/
    install -m 0644 ${WORKDIR}/31-noto-sans-serif-aliases.conf \
        ${D}${sysconfdir}/fonts/conf.d/
}

PACKAGES = "${PN}-sans ${PN}-serif ${PN}-common"
FONT_PACKAGES = "${PN}-sans ${PN}-serif"

FILES:${PN}-sans   = "${datadir}/fonts/truetype/NotoSans-*.ttf"
FILES:${PN}-serif  = "${datadir}/fonts/truetype/NotoSerif-*.ttf"
FILES:${PN}-common = "${sysconfdir}"

do_compile[noexec] = "1"
