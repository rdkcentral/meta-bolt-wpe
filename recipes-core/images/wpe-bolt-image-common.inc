inherit base-bolt-image

IMAGE_INSTALL += "liberation-fonts"
IMAGE_INSTALL += "wpe-backend-rdk-platform-plugin"
IMAGE_INSTALL += "glib-networking"
IMAGE_INSTALL += "ca-certificates"
IMAGE_INSTALL += "ca-certificates-trust-store"

# GStreamer plugins that the launcher never links into the plugin directory it
# builds for Rialto, so GStreamer cannot load them.
WPE_IMAGE_UNUSED_PLUGINS ?= " \
    ${libdir}/gstreamer-1.0/libgstavi.so \
    ${libdir}/gstreamer-1.0/libgstdeinterlace.so \
    ${libdir}/gstreamer-1.0/libgstsoup.so \
    ${libdir}/gstreamer-1.0/libgstvideoconvert.so \
    ${libdir}/gstreamer-1.0/libgstvideoscale.so \
    ${libdir}/gstreamer-1.0/libgstvolume.so \
"

ROOTFS_POSTPROCESS_COMMAND:append = " remove_unused_plugins;"

# set -f: without it the word list is expanded against the build host.
remove_unused_plugins() {
    set -f
    for path in ${WPE_IMAGE_UNUSED_PLUGINS}; do
        set +f
        rm -rf ${IMAGE_ROOTFS}${path}
        set -f
    done
    set +f
}
