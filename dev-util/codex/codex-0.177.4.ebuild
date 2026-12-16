# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""
RUST_MIN_VER="1.95.0"

declare -A GIT_CRATES=(
	[crossterm]='https://github.com/openai-oss-forks/crossterm;dba8a0c326f197ff20ad2653cbecd736eb8374d0;crossterm-%commit%'
	[h3-quinn]='https://github.com/hyperium/h3;e07e69412876f7e26f026bd75a48b2704d8c8283;h3-%commit%/h3-quinn'
	[h3]='https://github.com/hyperium/h3;e07e69412876f7e26f026bd75a48b2704d8c8283;h3-%commit%/h3'
	[mxc-sdk]='https://github.com/microsoft/mxc;c66201839d63cae2239db5e92f1f1d6076cf5181;mxc-%commit%/src/mxc-sdk'
	[nucleo-matcher]='https://github.com/helix-editor/nucleo;4253de9faabb4e5c6d81d946a5e35a90f87347ee;nucleo-%commit%/matcher'
	[nucleo]='https://github.com/helix-editor/nucleo;4253de9faabb4e5c6d81d946a5e35a90f87347ee;nucleo-%commit%'
	[rmcp-macros]='https://github.com/modelcontextprotocol/rust-sdk;b11a40d889e022087d7f2b8cd23aa28e19ceaf5b;rust-sdk-%commit%/crates/rmcp-macros'
	[rmcp]='https://github.com/modelcontextprotocol/rust-sdk;b11a40d889e022087d7f2b8cd23aa28e19ceaf5b;rust-sdk-%commit%/crates/rmcp'
	[runfiles]='https://github.com/dzbarsky/rules_rust;b56cbaa8465e74127f1ea216f813cd377295ad81;rules_rust-%commit%/rust/runfiles'
	[sqlx-core]='https://github.com/transact-rs/sqlx;10462fa4414c6c7f1ed1d39bb31678e3b726878c;sqlx-%commit%/sqlx-core'
	[sqlx-sqlite]='https://github.com/transact-rs/sqlx;10462fa4414c6c7f1ed1d39bb31678e3b726878c;sqlx-%commit%/sqlx-sqlite'
	[tokio-tungstenite]='https://github.com/openai-oss-forks/tokio-tungstenite;7a920470d62138955446b64220c7609e46ad770e;tokio-tungstenite-%commit%'
	[tungstenite]='https://github.com/openai-oss-forks/tungstenite-rs;e19950ef7828cb311e6d51a6bedcebf0192e055c;tungstenite-rs-%commit%'
	[v8]='https://github.com/openai-oss-forks/rusty_v8;90a65f887a0c0f048f3784afbcb320b373c8a2e0;rusty_v8-%commit%'
)

inherit cargo check-reqs edo toolchain-funcs shell-completion

CHECKREQS_MEMORY="12G"
CHECKREQS_DISK_BUILD="10G"
RUSTY_V8_PV="152.2.0"

DESCRIPTION="Lightweight coding agent that runs in your terminal"
HOMEPAGE="https://github.com/openai/codex"
SRC_URI="https://github.com/openai/${PN}/archive/rust-v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/SpiderX/portage-overlay/releases/download/${P}/${P}-crates.tar.xz
	amd64? ( https://github.com/openai/${PN}/releases/download/rusty-v8-v${RUSTY_V8_PV}/librusty_v8_ptrcomp_sandbox_release_x86_64-unknown-linux-gnu.a.gz
			-> librusty_v8_${RUSTY_V8_PV}_x86_64-unknown-linux-gnu.a.gz
		https://github.com/openai/${PN}/releases/download/rusty-v8-v${RUSTY_V8_PV}/src_binding_ptrcomp_sandbox_release_x86_64-unknown-linux-gnu.rs
			-> src_binding_${RUSTY_V8_PV}_x86_64-unknown-linux-gnu.rs )
	arm64? ( https://github.com/openai/${PN}/releases/download/rusty-v8-v${RUSTY_V8_PV}/librusty_v8_ptrcomp_sandbox_release_aarch64-unknown-linux-gnu.a.gz
			-> librusty_v8_${RUSTY_V8_PV}_aarch64-unknown-linux-gnu.a.gz
		https://github.com/openai/codex/releases/download/rusty-v8-v${RUSTY_V8_PV}/src_binding_ptrcomp_sandbox_release_aarch64-unknown-linux-gnu.rs
			-> src_binding_${RUSTY_V8_PV}_aarch64-unknown-linux-gnu.rs )
	${CARGO_CRATE_URIS}"
S="${WORKDIR}/${PN}-rust-v${PV}/${PN}-rs"

LICENSE="0BSD Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0 BZIP2 CC0-1.0
	CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 Unicode-DFS-2016 WTFPL-2 ZLIB"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"

DEPEND="app-arch/xz-utils:=
	dev-libs/openssl:0=
	virtual/zlib:0="
RDEPEND="${DEPEND}
	sys-apps/bubblewrap
	sys-apps/ripgrep"
BDEPEND="virtual/pkgconfig"

PATCHES=( "${FILESDIR}/${PN}"-0.177.4-tests-daemon-bootstrap-test.patch )

pkg_setup() {
	check-reqs_pkg_setup
	rust_pkg_setup
}

src_prepare() {
	default

	local dep rev path
	for dep in "${!GIT_CRATES[@]}" ; do
		IFS=';' read -r _ rev path <<< "${GIT_CRATES[${dep}]}"
		sed -i -e "/^${dep} =/s|git = \"[^\"]*\", rev = \"[^\"]*\"|path = \"${WORKDIR}/${path//%commit%/${rev}}\"|" \
			Cargo.toml || die "sed failed for Cargo.toml"
	done

	# Adjust doctor snapshots to match the release version.
	sed -i -e "s/Codex Doctor v0\.0\.0/Codex Doctor v${PV}/g" cli/tests/snapshots/doctor_enterprise_network__*.snap \
		|| die "sed failed for doctor snapshots"
}

src_compile() {
	local arch=x86_64
	use arm64 && arch=aarch64

	tc-is-lto || export CARGO_PROFILE_RELEASE_LTO=false
	export RUSTY_V8_ARCHIVE="${DISTDIR}"/librusty_v8_"${RUSTY_V8_PV}_${arch}"-unknown-linux-gnu.a.gz \
		RUSTY_V8_SRC_BINDING_PATH="${DISTDIR}"/src_binding_"${RUSTY_V8_PV}_${arch}"-unknown-linux-gnu.rs
	cargo_src_compile --package codex-cli --package codex-code-mode-host

	local completion
	for completion in bash fish zsh ; do
		edo target/release/codex completion ${completion} > codex.${completion}
	done
}

src_test() {
	local skip=(
		# require working bubblewrap user namespaces; fails under portage sandbox
		controller_eof_stops_a_launcher_with_blocked_output
		exited_helper_preserves_output_without_waiting_for_its_descendant
		exited_ids_can_be_reused_immediately
		helpers_cannot_write_to_each_others_roots
		sandbox_fetches_and_enforces_cloud_managed_permission_profile
		sandbox_loads_cloud_provider_for_cua_style_invocation
		sandbox_with_network_proxy_allows_explicit_loopback_access
		sandbox_with_network_proxy_blocks_direct_loopback_access
		stdin_backpressure_preserves_input
		terminal_resume_credentials_stay_out_of_sandbox_children )

	# increase the thread stack size for unoptimized tests
	export RUST_MIN_STACK=4194304

	# run tests in debug mode, as upstream expects; release mode rejects temporary CODEX_HOME paths used by tests.
	cargo_env "${CARGO}" test "${ECARGO_ARGS[@]}" --package codex-cli -- "${skip[@]/#/--skip=}" || die "cargo test failed"
}

src_install() {
	local arch=x86_64
	use arm64 && arch=aarch64

	einstalldocs

	exeinto /usr/lib/codex/bin
	doexe "$(cargo_target_dir)"/codex{,-code-mode-host}
	exeinto /usr/lib/codex/codex-path
	doexe "${FILESDIR}"/rg
	exeinto /usr/lib/codex/codex-resources
	doexe "${FILESDIR}"/bwrap

	dosym -r /usr/lib/codex/bin/codex /usr/bin/codex

	insinto /usr/lib/codex
	newins - codex-package.json < <(
		sed -e "s|@VERSION@|${PV}|" \
			-e "s|@TARGET@|${arch}-unknown-linux-gnu|" \
			"${FILESDIR}/codex-package.json" || die
	)

	newbashcomp codex.bash codex
	newfishcomp codex.fish codex
	newzshcomp codex.zsh _codex
}
