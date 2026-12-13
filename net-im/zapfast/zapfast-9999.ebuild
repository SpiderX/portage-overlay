# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# shellcheck disable=SC2207

EAPI=8

LLVM_COMPAT=( {20..24} )
RUST_MIN_VER="1.98.0"

inherit cargo desktop git-r3 llvm-r2 optfeature xdg

DESCRIPTION="Native WhatsApp client"
HOMEPAGE="https://github.com/crmne/zapfast"
EGIT_REPO_URI="https://github.com/crmne/${PN}.git"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0 CC0-1.0
	CDLA-Permissive-2.0 GPL-2 ISC LGPL-3+ MIT MPL-2.0 public-domain Unicode-3.0 Unlicense ZLIB"
SLOT="0"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="dev-libs/openssl:=
	media-libs/alsa-lib:=
	media-libs/libwebp:=
	media-libs/opus:=
	media-video/pipewire:="
RDEPEND="${DEPEND}
	dev-libs/wayland:=
	media-libs/libglvnd
	sys-apps/dbus
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libxkbcommon:=[X]"
BDEPEND="virtual/pkgconfig
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')
	test? ( media-fonts/liberation-fonts
		media-video/ffmpeg[x264] )"

PATCHES=( "${FILESDIR}/${PN}"-0.22.0-mp4-presentation-duration.patch )

pkg_setup() {
	rust_pkg_setup
	llvm-r2_pkg_setup
}

src_unpack() {
	git-r3_src_unpack
	cargo_live_src_unpack
}

src_prepare() {
	default

	sed -i -e '/^strip = true$/d' Cargo.toml || die "sed failed for strip"
	# use system Opus
	sed -i -e 's/^default = \["bundled"\]/default = []/' \
		"${WORKDIR}"/cargo_home/gentoo/opusic-sys-0.7.5/Cargo.toml \
		|| die "sed failed for opus"

	# resolve upstream crates.io patches using local sources
	local crate commit dir

	for crate in "${!GIT_CRATES[@]}" ; do
		IFS=';' read -r _ commit dir <<< "${GIT_CRATES[${crate}]}"
		dir="${WORKDIR}/${dir//%commit%/${commit}}"

		sed -i -e "/^\[patch\.crates-io\]/,/^\[/s|^${crate} = { git = .* }|${crate} = { path = \"${dir}\" }|" \
			Cargo.toml || die "sed failed for crates"
	done
}

src_configure() {
	export OPENSSL_NO_VENDOR=1 "__LIBWEBP_SYS_FORBID_BUILD=1"

	cargo_src_configure
}

src_test() {
	cargo_src_test --features demo
}

src_install() {
	einstalldocs

	doicon -s scalable packaging/icons/zapfast.svg
	domenu packaging/applications/zapfast.desktop
	insinto /usr/share/metainfo
	doins packaging/flatpak/rocks.zapfast.ZapFast.metainfo.xml

	cargo_src_install
}

pkg_postinst() {
	optfeature "colour emoji in messages and reactions" media-fonts/noto-emoji
	optfeature "additional video codec support" media-video/ffmpeg
	optfeature "the file picker for attachments" sys-apps/xdg-desktop-portal
	optfeature "archive encryption key storage" virtual/secret-service
	xdg_pkg_postinst
}
