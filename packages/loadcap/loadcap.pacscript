pkgname="loadcap"
pkgver="0.5.1"
pkgdesc="Queue for heavy commands from parallel AI coding agents"
arch=("all")
url="https://github.com/Ibrahem-al/loadcap"
bugs="${url}/issues"
license=("Apache-2.0" "MIT")
maintainer=("Ibrahem-al <208964588+Ibrahem-al@users.noreply.github.com>")
repology=("project: loadcap")
depends=(
  "python3>=3.9"
  "python3-fastapi>=0.110"
  "python3-psutil>=5.9"
  "python3-uvicorn>=0.29"
)
makedepends=(
  "python3-build"
  "python3-hatchling>=1.18"
  "python3-installer"
)
source=("${url}/releases/download/v${pkgver}/${pkgname}-${pkgver}.tar.gz")
sha256sums=("b93d743b34c68e88b8f878e25e1d657ab255492c7c0fd7e2e73a79f23070190e")

build() {
  cd "${srcdir}/${pkgname}-${pkgver}"
  python3 -m build --wheel --no-isolation
}

package() {
  cd "${srcdir}/${pkgname}-${pkgver}"
  # /usr/lib/python3 instead of /usr/local/lib/python3.X, so that a new Python keeps finding it
  DEB_PYTHON_INSTALL_LAYOUT=deb python3 -m installer --destdir="${pkgdir}" dist/*.whl
  install -Dm644 LICENSE NOTICE -t "${pkgdir}/usr/share/licenses/${pkgname}/"
}
