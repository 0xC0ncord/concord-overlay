# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..15} )

inherit bash-completion-r1 distutils-r1

MY_PN="sievemgr"
MY_P="${MY_PN}-${PV}"

DESCRIPTION="Fully-featured ManageSieve command-line client and library"
HOMEPAGE="
	https://codeberg.org/odkr/sievemgr
	https://odkr.codeberg.page/sievemgr
"
SRC_URI="https://codeberg.org/odkr/${MY_PN}/releases/download/v${PV}/${MY_P}.tgz -> ${P}.tar.gz"

S="${WORKDIR}/${MY_P}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/cryptography-43.0.1[${PYTHON_USEDEP}]
	>=dev-python/dnspython-2.6.0[${PYTHON_USEDEP}]
"

distutils_enable_tests pytest

src_install() {
	distutils-r1_src_install

	newbashcomp completions/"${MY_PN}".bash "${MY_PN}"

	insinto /usr/share/zsh/site-functions
	newins completions/"${MY_PN}".zsh _"${MY_PN}"
}
