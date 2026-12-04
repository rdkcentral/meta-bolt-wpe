FILESEXTRAPATHS:prepend := "${THISDIR}/rialto-gstreamer/:"

SRC_URI += "file://0001.RDKDEV-1728_add_mpeg1_mpeg2_mp2v_handling.patch"
SRC_URI += "file://0002.RDKDEV-1654_deadlock_on_invalid_sourceId_fix.patch"
SRC_URI += "file://0003.RDKDEV-1656_data_blocked_fix.patch"
SRC_URI += "file://0004.RDKDEV-1654_fallback_position_fix.patch"
