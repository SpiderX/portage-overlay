# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# shellcheck disable=SC2207

EAPI=8

CRATES=""
LLVM_COMPAT=( {20..24} )
RUST_MIN_VER="1.98.0"

declare -A GIT_CRATES=(
	[cpal]='https://github.com/crmne/cpal;fcd8b6ebee9d822426fa8d6839cdd89af6e0d491;cpal-%commit%'
	[dpi]='https://github.com/crmne/winit;cfa4c46bcdfa807b3ef82365ba1523ba3d6fa396;winit-%commit%/dpi'
	[ecolor]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/ecolor'
	[eframe]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/eframe'
	[egui-wgpu]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/egui-wgpu'
	[egui-winit]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/egui-winit'
	[egui]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/egui'
	[egui_extras]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/egui_extras'
	[egui_glow]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/egui_glow'
	[emath]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/emath'
	[epaint]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/epaint'
	[epaint_default_fonts]='https://github.com/crmne/egui;1b25156bb3606db4c5280c0369855862f041a038;egui-%commit%/crates/epaint_default_fonts'
	[fastframe-audio]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-audio'
	[fastframe-autostart]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-autostart'
	[fastframe-desktop]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-desktop'
	[fastframe-dirs]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-dirs'
	[fastframe-dock]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-dock'
	[fastframe-emoji]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-emoji'
	[fastframe-file]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-file'
	[fastframe-fonts]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-fonts'
	[fastframe-graphics]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-graphics'
	[fastframe-i18n]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-i18n'
	[fastframe-icons]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-icons'
	[fastframe-instance]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-instance'
	[fastframe-log]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-log'
	[fastframe-now-playing]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-now-playing'
	[fastframe-power]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-power'
	[fastframe-scroll]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-scroll'
	[fastframe-shell]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-shell'
	[fastframe-text]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-text'
	[fastframe-theme]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-theme'
	[fastframe-titlebar]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-titlebar'
	[fastframe-tray]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-tray'
	[fastframe-ui]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-ui'
	[fastframe-update]='https://github.com/crmne/fastframe;efeb8a9e03af6c82b6d2220e87515e6b378279dd;fastframe-%commit%/crates/fastframe-update'
	[hyper-proxy2]='https://github.com/crmne/hyper-proxy2;efca4811371ddae81c06be168de54194938d70b1;hyper-proxy2-%commit%'
	[librespot-audio]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/audio'
	[librespot-connect]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/connect'
	[librespot-core]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/core'
	[librespot-metadata]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/metadata'
	[librespot-oauth]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/oauth'
	[librespot-playback]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/playback'
	[librespot-protocol]='https://github.com/crmne/librespot;87687cb663a940ed6ae2974a2d8a4466ff7cdf6b;librespot-%commit%/protocol'
	[projectm-sys]='https://github.com/crmne/projectm-rs;93852ff7299e5a63ed1315437593fc70915c0863;projectm-rs-%commit%/projectm-sys'
	[winit]='https://github.com/crmne/winit;cfa4c46bcdfa807b3ef82365ba1523ba3d6fa396;winit-%commit%'
)

inherit cargo desktop llvm-r2 xdg

DESCRIPTION="Native Spotify client"
HOMEPAGE="https://github.com/crmne/spotifast"
SRC_URI="https://github.com/crmne/spotifast/archive/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/SpiderX/portage-overlay/releases/download/${P}/${P}-crates.tar.xz
	${CARGO_CRATE_URIS}"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0 CC0-1.0
	CDLA-Permissive-2.0 ISC LGPL-3+ MIT MPL-2.0 Unicode-3.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+milkdrop"

DEPEND="dev-libs/wayland:=
	media-libs/alsa-lib:=
	media-libs/libpulse:=
	media-video/pipewire:=
	x11-libs/libxkbcommon:=[X]
	milkdrop? ( >=media-libs/libprojectm-4.2.0:4= )"
RDEPEND="${DEPEND}
	sys-apps/dbus
	media-libs/libglvnd
	x11-libs/libX11"
BDEPEND="virtual/pkgconfig
	$(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}')"

PATCHES=( "${FILESDIR}/${PN}-0.19.0-autoscroll.patch" )

pkg_setup() {
	rust_pkg_setup
	llvm-r2_pkg_setup
}

src_prepare() {
	default

	local crate commit dir

	for crate in "${!GIT_CRATES[@]}" ; do
		IFS=';' read -r _ commit dir <<< "${GIT_CRATES[${crate}]}"
		dir="${WORKDIR}/${dir//%commit%/${commit}}"

		sed -i -e "/^\[patch\.crates-io\]/,\$s|^${crate} = { git = .* }|${crate} = { path = \"${dir}\" }|" \
			Cargo.toml || die
	done

	# avoid exceeding the Unix-domain socket path length limit.
	sed -i 's/spotifast-branding-{:016x}/sf-{:016x}/' tests/branding.rs || die "sed failed for socket path"

	if use milkdrop ; then
		# use system libprojectM instead of building the bundled static library
		sed -i -e '/^projectm-sys = .*features = \["static"\]/s/, features = \["static"\]//' Cargo.toml || die

		# override the build script to link dynamically and generate bindings against the system headers
		cat > "${WORKDIR}"/projectm-rs-*/projectm-sys/build.rs <<-EOF || die
		mod build_bindgen;

		fn main() {
		    println!("cargo:rustc-link-lib=dylib=projectM-4");
		    build_bindgen::bindgen();
		}
		EOF
	fi
}

src_configure() {
	export LIBCLANG_PATH="$(get_llvm_prefix -b)/$(get_libdir)"

	local myfeatures
	myfeatures=(
		$(usev milkdrop)
	)
	cargo_src_configure --no-default-features
}

src_test() {
	# the test suite creates numerous asynchronous runtimes
	ulimit -n 4096 || die
	cargo_src_test
}

src_install() {
	einstalldocs

	doicon -s scalable packaging/icons/spotifast.svg
	domenu packaging/applications/spotifast.desktop
	insinto /usr/share/metainfo
	doins packaging/flatpak/rocks.spotifast.Spotifast.metainfo.xml

	cargo_src_install
}
