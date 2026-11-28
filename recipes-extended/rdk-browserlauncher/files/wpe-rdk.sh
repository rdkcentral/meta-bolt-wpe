#!/bin/sh

NAME="wpe"
if [ -n "${APP_PACKAGE_VERSION}" ]; then
    NAME="${APP_PACKAGE_VERSION}"
fi
LINE="$(printf '%*s' "${#NAME}" '' | tr ' ' '=')"

echo "===${LINE}==="
echo "== ${NAME} =="
echo "===${LINE}==="

INSECURE="--disableWebSecurity=true"
COMWEBGL="--enableNonCompositedWebGL=true"
PARAMS=""
URL=""

OPTIONS=$(getopt -o ldvh -l lightning,dev,verbose,help -n "$0" -- $@)

# If getopt fails, exit with an error
if [ $? -ne 0 ]; then
    exit -1
fi

# Use eval to set the positional parameters ( $@ ) to the output of getopt
eval set -- "$OPTIONS"

usage() {
    echo "RDK Browser Launcher runtime"
    echo
    echo "usage:"
    echo "    $(basename ${0}) [options] <url>"
    echo
    echo "options:"
    echo "    -h, --help      - show this message & exit"
    echo "    -l, --lightning - run as lightning app (html app is default)"
    echo "    -v, --verbose   - enables webkit native & webkit gstreamer logs"
}

updateParams() {
    PARAMS="${PARAMS/${1%=*}[^\ ]*\ /} ${1}"
}

while true; do
    case "${1}" in
        -l|--lightning)
            updateParams "${COMWEBGL}"
            shift
            ;;
        -v|--verbose)
            export GST_DEBUG="2,webkit*:6,rialto*:6"
            export GST_DEBUG_NO_COLOR="1"
            export GST_DEBUG_DUMP_DOT_DIR="${HOME}"
            export WEBKIT_DEBUG="all=debug"
            shift
            ;;
        -d|--dev)
            echo 'ERROR
due to network hardening --dev is no longer supported
now you need to pick a port (mind collisions!) and
pass it explicitely to be open (1) and used (2) with:
  "configuration": {
    "urn:rdk:config:network": [{
      "name": "wpe-inspector",
      "port": 12346,
      "protocol": "tcp",
      "type": "public"
    }],
    "urn:rdk:config:env": {
      "WEBKIT_INSPECTOR_HTTP_SERVER": "0.0.0.0:12346"
    }
  }'
            exit -2
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        --)
            shift
            break
            ;;
        *)
            usage
            exit -2
            ;;
    esac
done

URL="${1}"

if ! testuri "${URL}"; then
    exit -3
fi

if [ "$(echo ${URL} | cut -c -7)" = "file://" ]; then
    updateParams "${INSECURE}"
fi

export WEBKIT_GST_QUIRKS="rialto"
export WEBKIT_GST_HOLE_PUNCH_QUIRK="rialto"
export WEBKIT_GST_ENABLE_AUDIO_MIXER="1"

cd /usr/libexec/rdk-browserlauncher/
exec ./BrowserLauncher ${PARAMS} --url "${URL}"

