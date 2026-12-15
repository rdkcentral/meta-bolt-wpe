FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += "file://wpe-test.sh"
SRC_URI += "file://0001.prompt_envs_on_set.patch;patchdir=../"
SRC_URI += "file://0002.RDKEAPPRT-724_more_versatile_options_passing_via_config_file.patch;patchdir=../"
SRC_URI += "file://0005.RDKDEV-1654_gstreamer_plugins_for_mvt.patch;patchdir=../"
SRC_URI += "file://0006.RDKDEV-1925_customize_memory_limits_by_env.patch;patchdir=../"

# entservices-runtime develop. Not a tag: it carries the config resilience
# that patch 0002 used to provide, which 1.2.8 predates.
SRCREV = "517345e9b18148d29fa0217cd8d18afd87d5a65f"

PACKAGECONFIG += "tests"

RDEPENDS:${PN}:append = " wpe-webkit xkeyboard-config"
RDEPENDS:${PN}:append = " wpe-webkit-web-inspector-plugin"
RDEPENDS:${PN}:append = " shared-mime-info"
RDEPENDS:${PN}:append = " firebolt-web"

RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-app"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-audioconvert"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-audiomixer"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-audioresample"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-gio"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-playback"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-base-typefindfunctions"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-audioparsers"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-autodetect"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-icydemux"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-id3demux"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-interleave"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-isomp4"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-matroska"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-good-wavparse"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-bad-inter"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-bad-videoparsersbad"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-bad-smoothstreaming"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-bad-mpegtsdemux"
RDEPENDS:${PN}:append = " gstreamer1.0-plugins-bad-dash"

do_install:append() {
	install -d ${D}${bindir}
	install -m 0555 ${WORKDIR}/wpe-test.sh ${D}${bindir}/wpe-rdk.sh
}

FILES:${PN} = " \
	${libexecdir}/${BPN}/BrowserLauncher \
	${libexecdir}/${BPN}/wpewebkit/ \
"

PROVIDES += "rdk-browsertests"
PACKAGES =+ "rdk-browsertests"
RDEPENDS:rdk-browsertests = "rdk-browserlauncher"
FILES:rdk-browsertests = " \
	${bindir}/wpe-rdk.sh \
	${libexecdir}/${BPN}/tests/ \
"
