# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# shellcheck disable=SC2207

EAPI=8

LLVM_COMPAT=( {20..24} )
RUST_MIN_VER="1.98.0"

inherit cargo desktop git-r3 llvm-r2 xdg

DESCRIPTION="Native Spotify client"
HOMEPAGE="https://github.com/crmne/spotifast"
EGIT_REPO_URI="https://github.com/crmne/${PN}.git"

LICENSE="Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0 CC0-1.0
	CDLA-Permissive-2.0 ISC LGPL-3+ MIT MPL-2.0 Unicode-3.0 Unlicense ZLIB"
SLOT="0"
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

src_unpack() {
	git-r3_src_unpack
	cargo_live_src_unpack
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
