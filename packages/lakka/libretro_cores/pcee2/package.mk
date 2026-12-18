# PCEE2 - current PCSX2 libretro core by WizzardSK
PKG_NAME="pcee2"
PKG_VERSION="d12ff5bd3e214909924ea3356815a7b24c5428b4"
PKG_REV="1"
PKG_ARCH="aarch64 x86_64"
PKG_LICENSE="GPLv3"
PKG_SITE="https://github.com/WizzardSK/pcee2-libretro"
PKG_URL="https://github.com/WizzardSK/pcee2-libretro/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="alsa-lib curl dbus fontconfig libdrm libpcap libpng libjpeg-turbo zlib zstd lz4 libwebp systemd vulkan-loader"
PKG_BUILD_DEPENDS_TARGET="toolchain cmake ninja clang python3"
PKG_PRIORITY="optional"
PKG_SECTION="libretro"
PKG_SHORTDESC="PCEE2 - modern PCSX2 PlayStation 2 libretro core"
PKG_LONGDESC="PCEE2 is a libretro port of current upstream PCSX2."

PKG_IS_ADDON="no"
PKG_AUTORECONF="no"
PKG_TOOLCHAIN="manual"

# GitHub source archives omit git submodules. PCSX2's built-in game patches
# are a required submodule, so populate it before configuring.
pre_configure_target() {
  if [ ! -f "${PKG_BUILD}/3rdparty/pcsx2_patches/README.md" ]; then
    rm -rf "${PKG_BUILD}/3rdparty/pcsx2_patches"
    git clone --depth 1 https://github.com/PCSX2/pcsx2_patches.git "${PKG_BUILD}/3rdparty/pcsx2_patches"
  fi

grep -rl "PCEE2_SDL_STATIC" "${PKG_BUILD}" | xargs -r sed -i 's|-DSDL_STATIC=|-DSDL_UNIX_CONSOLE_BUILD=ON -DSDL_STATIC=|g'
grep -rl "PCEE2_SDL_STATIC" "${PKG_BUILD}" | xargs -r sed -i 's|-DSDL_SHARED=|-DSDL_UNIX_CONSOLE_BUILD=ON -DSDL_SHARED=|g'
}

configure_target() {
  cmake -S "${PKG_BUILD}" -B build -G Ninja \
    ${CMAKE_ARGS} \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_PREFIX_PATH="${PKG_BUILD}/.${TARGET_NAME}/build/deps" \
    -DENABLE_QT_UI=OFF \
    -DENABLE_TESTS=OFF \
    -DENABLE_LIBRETRO=ON \
    -DPCEE2_BUILD_LIBRETRO=ON \
    -DPCEE2_BUILD_DEPS=ON \
    -DPCEE2_SDL_STATIC=ON \
    -DPCEE2_BUILD_PNG_ZSTD=OFF \
    -DPCEE2_BUILD_JPEG=OFF \
    -DSHADERC_STATIC=ON \
    -DDISABLE_ADVANCE_SIMD=ON \
    -DX11_API=OFF \
    -DWAYLAND_API=OFF \
    -DUSE_OPENGL=ON \
    -DUSE_VULKAN=ON \
    -DSDL_UNIX_CONSOLE_BUILD=ON \
    -DSDL_VIDEO=OFF \
    -DPACKAGE_MODE=ON
}

make_target() {
  cmake --build build --target pcee2_libretro --parallel "${CONCURRENCY_MAKE_LEVEL}"
}

makeinstall_target() {
  mkdir -p "${INSTALL}/usr/lib/libretro"
  cp build/bin/pcee2_libretro.so "${INSTALL}/usr/lib/libretro/pcee2_libretro.so"

  if [ -f "${PKG_BUILD}/pcee2-libretro/pcee2_libretro.info" ]; then
    mkdir -p "${INSTALL}/usr/share/libretro/info"
    cp "${PKG_BUILD}/pcee2-libretro/pcee2_libretro.info" \
      "${INSTALL}/usr/share/libretro/info/pcee2_libretro.info"
  fi
}
