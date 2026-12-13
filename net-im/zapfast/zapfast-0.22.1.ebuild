# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# shellcheck disable=SC2207

EAPI=8

CRATES=""
LLVM_COMPAT=( {20..24} )
RUST_MIN_VER="1.98.0"

declare -A GIT_CRATES=(
	[cpal]='https://github.com/crmne/cpal;fcd8b6ebee9d822426fa8d6839cdd89af6e0d491;cpal-%commit%'
	[dpi]='https://github.com/crmne/winit;87de1de06e4561e7a77a1f05ab337fbaac4adbb9;winit-%commit%/dpi'
	[ecolor]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/egui_glow'
	[emath]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/emath'
	[epaint]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/crmne/egui;b6bb69b899a7dac61bda919a47aa95aa10def5c0;egui-%commit%/crates/epaint_default_fonts'
	[fastframe-audio]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-audio'
	[fastframe-autostart]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-autostart'
	[fastframe-desktop]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-desktop'
	[fastframe-dirs]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-dirs'
	[fastframe-dock]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-dock'
	[fastframe-emoji]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-emoji'
	[fastframe-file]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-file'
	[fastframe-fonts]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-fonts'
	[fastframe-i18n]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-i18n'
	[fastframe-icons]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-icons'
	[fastframe-instance]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-instance'
	[fastframe-log]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-log'
	[fastframe-notifications]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-notifications'
	[fastframe-power]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-power'
	[fastframe-scroll]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-scroll'
	[fastframe-shell]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-shell'
	[fastframe-text]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-text'
	[fastframe-theme]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-theme'
	[fastframe-titlebar]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-titlebar'
	[fastframe-tray]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-tray'
	[fastframe-ui]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-ui'
	[fastframe-update]='https://github.com/crmne/fastframe;f90acaa23b41f928b700d18d07e6cc9b6ea40ecd;fastframe-%commit%/crates/fastframe-update'
	[mp4]='https://github.com/crmne/mp4-rust;35560e94f5e871a2b2d88bfe964013b39af131e8;mp4-rust-%commit%'
	[rodio]='https://github.com/crmne/rodio;742090d57a4c83b23bd990ba0dcf939d09dbeb94;rodio-%commit%'
	[wacore-appstate]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/wacore/appstate'
	[wacore-binary]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/wacore/binary'
	[wacore-derive]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/wacore/derive'
	[wacore-libsignal]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/wacore/libsignal'
	[wacore-noise]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/wacore/noise'
	[wacore]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/wacore'
	[waproto]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/waproto'
	[whatsapp-rust-sqlite-storage]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/storages/sqlite-storage'
	[whatsapp-rust-tokio-transport]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/transports/tokio-transport'
	[whatsapp-rust-ureq-http-client]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%/http_clients/ureq-client'
	[whatsapp-rust]='https://github.com/oxidezap/whatsapp-rust;8d17998a49e08ffbc3d7ff24ba0df88819928572;whatsapp-rust-%commit%'
	[winit]='https://github.com/crmne/winit;87de1de06e4561e7a77a1f05ab337fbaac4adbb9;winit-%commit%'
)

inherit cargo desktop llvm-r2 optfeature xdg

DESCRIPTION="Native WhatsApp client"
HOMEPAGE="https://github.com/crmne/zapfast"
SRC_URI="https://github.com/crmne/zapfast/archive/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/SpiderX/portage-overlay/releases/download/${P}/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0 CC0-1.0
	CDLA-Permissive-2.0 GPL-2 ISC LGPL-3+ MIT MPL-2.0 public-domain Unicode-3.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="~amd64"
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
