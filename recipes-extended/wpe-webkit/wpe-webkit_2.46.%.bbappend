FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://2.46/0001.RDKDEV-1728_reorganize_mime_types_to_match_gstreamer_support.patch"

DEPENDS:remove = "virtual/vendor-secapi2-adapter"
DEPENDS:remove = "virtual/vendor-gst-drm-plugins"
DEPENDS:remove = "entservices-opencdmi"

DEPENDS += "rialto-ocdm-link"
RDEPENDS:${PN} += "rialto-gstreamer"

EXTRA_VERSIONS_PATH ??= "${TMPDIR}/versions"

DISTRO_FEATURES:append = " opencdm"
