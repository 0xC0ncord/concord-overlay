# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RPM_COMPRESS_TYPE=none
inherit autotools rpm

MY_P="${PN}2-${PV}"

DESCRIPTION="Epson Inkjet Printer Driver 2 (ESC/P-R) for Linux"
HOMEPAGE="https://download.ebz.epson.net/dsc/search/01/search/?OSC=LX"
SRC_URI="https://download-center.epson.com/f/module/06108055-cb67-4ff9-ac44-255d8aa5aeef/${MY_P}-1.src.rpm"
S="${WORKDIR}/${MY_P}"
LICENSE="EPSON LGPL-2.1+"
SLOT="2"
KEYWORDS="~amd64"

RESTRICT="fetch"

QA_FLAGS_IGNORED="/usr/lib64/libescpr2.so.1.0.0"

DEPEND="net-print/cups"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/gcc-no-implicit-function-declaration-$(ver_cut 1-2 ${PV}).patch"
	"${FILESDIR}/${PN}-$(ver_cut 1-2 ${PV})-gcc15.patch"
	"${FILESDIR}/${PN}-$(ver_cut 1-2 ${PV})-filter-func.patch"
)

src_prepare() {
	eautoreconf
	default
}

src_configure() {
	econf \
		--with-cupsfilterdir="${EPREFIX}/usr/libexec/cups/filter" \
		--with-cupsppddir="${EPREFIX}/usr/share/ppd"
}

src_install() {
	default

	find "${ED}/usr/lib64" -name "*.la" -delete \
		|| die "Removal of libtool files (.la) has failed."
}
