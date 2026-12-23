PKG_NAME="pcee2"
PKG_VERSION="d12ff5bd3e214909924ea3356815a7b24c5428b4"
PKG_ARCH="x86_64 aarch64"
PKG_LICENSE="GPLv3"
PKG_SITE="https://github.com/WizzardSK/pcee2-libretro"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain Python3:host alsa-lib libpng libjpeg-turbo lz4 zlib zstd libwebp curl libpcap fontconfig dbus"
PKG_LONGDESC="PCEE2 is a libretro port of current upstream PCSX2."
PKG_TOOLCHAIN="cmake"

PKG_CMAKE_OPTS_TARGET="\
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_PREFIX_PATH=${PKG_BUILD}/.${TARGET_NAME}/build/deps \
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
  -DPACKAGE_MODE=ON"

if [ "${OPENGL_SUPPORT}" = "yes" ]; then
  PKG_DEPENDS_TARGET+=" ${OPENGL}"
  PKG_CMAKE_OPTS_TARGET+=" -DUSE_OPENGL=ON"
fi

if [ "${OPENGLES_SUPPORT}" = "yes" ]; then
  PKG_DEPENDS_TARGET+=" ${OPENGLES}"
  PKG_CMAKE_OPTS_TARGET+=" -DUSE_OPENGL=ON"
fi

if [ "${VULKAN_SUPPORT}" = "yes" ]; then
  PKG_DEPENDS_TARGET+=" ${VULKAN}"
  PKG_CMAKE_OPTS_TARGET+=" -DUSE_VULKAN=ON"
fi

if [ "${DEVICE:0:4}" = "RPi5" ]; then
  PKG_CMAKE_OPTS_TARGET+=" -DHOST_PAGE_SIZE=16384"
fi

makeinstall_target() {
  mkdir -p "${INSTALL}/usr/lib/libretro"
    cp -v "${PKG_BUILD}/.${TARGET_NAME}/bin/pcee2_libretro.so" "${INSTALL}/usr/lib/libretro/pcee2_libretro.so"
    if [ -f "${PKG_BUILD}/pcee2-libretro/pcee2_libretro.info" ]; then
      cp -v "${PKG_BUILD}/pcee2-libretro/pcee2_libretro.info" "${INSTALL}/usr/lib/libretro/pcee2_libretro.info"
    fi
}
