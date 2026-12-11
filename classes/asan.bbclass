# To be enable with USER_CLASSES+="asan" in local.conf

ASAN_CFLAGS ?= "-fno-omit-frame-pointer -fno-optimize-sibling-calls -fsanitize=address --param asan-instrument-allocas=0"
ASAN_LDFLAGS ?= "-fsanitize=address -lpthread"

# List of target PN values to instrument; leave empty to instrument all non-native target recipes
ASAN_RECIPES ?= ""

# Target PN values to skip (e.g., bootloaders, minimal C runtimes, or ASan-incompatible packages)
ASAN_SKIP_RECIPES ?= "glibc glibc-initial libgcc libgcc-initial gcc-cross gcc-source gcc-runtime gcc-sanitizers linux-yocto u-boot libxcrypt libtool-cross linux-libc-headers perl"

# Some recipes check if native binaries are runable
# that may lead to memory leak detection from address sanitizer.
# We don't want to detect any leaks during building.
ASAN_BUILD_OPTIONS ?= "start_deactivated=1:detect_leaks=0"

# bfd linker + asan results with crash
PACKAGECONFIG:append:pn-wpe-webkit = " uselld"
# lld doens't work with LTO
WPE_WEBKIT_LTO = ""
# reduce memory usage during build
PARALLEL_MAKE:pn-wpe-webkit = "-j8"

python () {
    # Only apply to target builds, never native or nativesdk
    if d.getVar("CLASSOVERRIDE") != "class-target":
        return

    if bb.data.inherits_class("kernel", d) or bb.data.inherits_class("module", d):
        return

    pn = d.getVar("PN") or ""
    skip = set((d.getVar("ASAN_SKIP_RECIPES") or "").split())
    allow = set((d.getVar("ASAN_RECIPES") or "").split())

    if pn in skip:
        return
    if allow and pn not in allow:
        return

    asan_cflags = d.getVar("ASAN_CFLAGS") or ""
    asan_ldflags = d.getVar("ASAN_LDFLAGS") or ""

    d.appendVar("CFLAGS", f" {asan_cflags}")
    d.appendVar("CXXFLAGS", f" {asan_cflags}")
    d.appendVar("LDFLAGS", f" {asan_ldflags}")
    d.appendVar("DEPENDS", " gcc-sanitizers")

    d.setVar("ASAN_OPTIONS", d.getVar("ASAN_BUILD_OPTIONS"))
    d.setVarFlag("ASAN_OPTIONS", "export", "1")
}
