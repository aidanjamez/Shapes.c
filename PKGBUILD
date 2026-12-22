# Maintainer: Aidan Ziegast <public@aidanziegast.com>
pkgname=ascii-shapes
pkgver=1.0
pkgrel=1
pkgdesc="A collection of 3D rotating ASCII objects rendered in the terminal"
arch=('x86_64' 'i686' 'aarch64' 'armv7h')
url="https://github.com/aidanjamez/Shapes.c"
license=('MIT')
depends=('glibc' 'tmux')
makedepends=('gcc' 'make')

source=("https://github.com/aidanjamez/Shapes.c/releases/download/v${pkgver}/${pkgname}-${pkgver}.tar.gz")
sha256sums=('7933a279383bc8ff295a8c12afcc9f15ffba1836fd7b82fddcfdd025d8e3b86e')

build() {
  # The tarball extracts a folder named "shapes"
  cd "$srcdir/shapes"
  make
}

package() {
  cd "$srcdir/shapes"
  
  # Install the binary (we rename it to ascii-shapes to avoid generic naming conflicts)
  install -Dm755 shapes "$pkgdir/usr/bin/ascii-shapes"
  
  # Install the README
  install -Dm644 README.md "$pkgdir/usr/share/doc/${pkgname}/README.md"
}