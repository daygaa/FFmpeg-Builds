#!/bin/bash

# MyBoard (IMP-81) : remplace zz-final.sh comme dernier script (il est lu en dernier, par ordre alphabétique).
# Seules les bibliothèques dont MyBoard se sert sont compilées ; leurs dépendances suivent toutes seules.

SCRIPT_SKIP="1"

ffbuild_depends() {
    echo zlib
    echo xz
    echo amf
    echo aom
    echo dav1d
    echo ffnvcodec
    echo libjxl
    echo libopus
    echo libvpx
    echo onevpl
    echo x264
    echo x265
}

ffbuild_enabled() {
    return 0
}

ffbuild_dockerfinal() {
    return 0
}

ffbuild_dockerdl() {
    return 0
}

ffbuild_dockerlayer() {
    return 0
}

ffbuild_dockerstage() {
    return 0
}

ffbuild_dockerbuild() {
    return 0
}

ffbuild_ldexeflags() {
    return 0
}
