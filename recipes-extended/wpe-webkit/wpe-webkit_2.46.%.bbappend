FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://2.46/0001.RDKDEV-1728_reorganize_mime_types_to_match_gstreamer_support.patch"
SRC_URI += "file://2.46/0002.RDKDEV-1654_Pause_WebKitMediaSource_task_after_EOS_event_is_pushed.patch"

DEPENDS:remove = "virtual/vendor-secapi2-adapter"
DEPENDS:remove = "virtual/vendor-gst-drm-plugins"
DEPENDS:remove = "entservices-opencdmi"

DEPENDS += "rialto-ocdm-link"
RDEPENDS:${PN} += "rialto-gstreamer"

EXTRA_VERSIONS_PATH ??= "${TMPDIR}/versions"

DISTRO_FEATURES:append = " opencdm"
