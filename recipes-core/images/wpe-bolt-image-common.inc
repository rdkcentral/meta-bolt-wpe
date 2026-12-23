inherit base-bolt-image

IMAGE_INSTALL += "liberation-fonts"
IMAGE_INSTALL += "ttf-dejavu-sans"
IMAGE_INSTALL += "ttf-dejavu-sans-mono"
IMAGE_INSTALL += "ttf-dejavu-sans-condensed"
IMAGE_INSTALL += "ttf-dejavu-serif"
IMAGE_INSTALL += "ttf-dejavu-serif-condensed"
IMAGE_INSTALL += "ttf-dejavu-mathtexgyre"
IMAGE_INSTALL += "ttf-dejavu-common"
IMAGE_INSTALL += "ttf-noto-sans-serif-sans"
IMAGE_INSTALL += "ttf-noto-sans-serif-serif"
IMAGE_INSTALL += "ttf-noto-sans-serif-common"
IMAGE_INSTALL += "wpe-backend-rdk-platform-plugin"
IMAGE_INSTALL += "glib-networking"
IMAGE_INSTALL += "ca-certificates"
IMAGE_INSTALL += "ca-certificates-trust-store"

# Files that no entry point and no library in these images calls or reads. The
# packages cannot be dropped: build-time postinsts need them, and those have run
# by the time ROOTFS_POSTPROCESS_COMMAND executes. Set to "" to keep them.
WPE_IMAGE_UNUSED_TOOLS ?= " \
    ${bindir}/TTSAPITest \
    ${bindir}/TTSMultiClientTest \
    ${bindir}/fc-cache \
    ${bindir}/fc-cat \
    ${bindir}/fc-conflist \
    ${bindir}/fc-list \
    ${bindir}/fc-match \
    ${bindir}/fc-pattern \
    ${bindir}/fc-query \
    ${bindir}/fc-scan \
    ${bindir}/fc-validate \
    ${bindir}/gamepad_test \
    ${bindir}/mpicalc \
    ${bindir}/openssl \
    ${bindir}/update-mime-database \
    ${bindir}/vpxdec \
    ${bindir}/vpxenc \
    ${bindir}/yat2m \
    ${libexecdir}/fc-cache \
    ${libdir}/girepository-1.0 \
    ${libdir}/libbrotlienc.so.* \
    ${libdir}/libevent-2.1.so.* \
    ${libdir}/libexslt.so.* \
    ${libdir}/libharfbuzz-gobject.so.* \
    ${libdir}/libpsx.so.* \
    ${libdir}/libwoff2enc.so.* \
    ${datadir}/X11/xkb/geometry \
    ${datadir}/X11/xkb/rules/*.xml \
    ${datadir}/X11/xkb/rules/*.lst \
    ${datadir}/X11/xkb/symbols/digital_vndr \
    ${datadir}/X11/xkb/symbols/fujitsu_vndr \
    ${datadir}/X11/xkb/symbols/hp_vndr \
    ${datadir}/X11/xkb/symbols/sgi_vndr \
    ${datadir}/X11/xkb/symbols/sony_vndr \
"

ROOTFS_POSTPROCESS_COMMAND:append = " remove_unused_tools; remove_unused_fontconfig_conf;"

# set -f: without it the word list is expanded against the build host.
remove_unused_tools() {
    set -f
    for path in ${WPE_IMAGE_UNUSED_TOOLS}; do
        set +f
        rm -rf ${IMAGE_ROOTFS}${path}
        set -f
    done
    set +f
}

# fontconfig parses only conf.d, so conf.avail is pruned rather than listed.
remove_unused_fontconfig_conf() {
    for conf in ${IMAGE_ROOTFS}${datadir}/fontconfig/conf.avail/*.conf; do
        active="${IMAGE_ROOTFS}${sysconfdir}/fonts/conf.d/$(basename "$conf")"
        [ -e "$active" ] || [ -L "$active" ] || rm -f "$conf"
    done
}
