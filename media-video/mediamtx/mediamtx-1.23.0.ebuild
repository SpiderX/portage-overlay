# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo go-module systemd

HLSJS_PV="1.7.5"
MTXUI_PV="1.0.1"

DESCRIPTION="SRT / WebRTC / RTSP / RTMP / LL-HLS / MPEG-TS / RTP media server"
HOMEPAGE="https://github.com/bluenviron/mediamtx"
SRC_URI="https://github.com/bluenviron/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/SpiderX/portage-overlay/releases/download/${P}/${P}-deps.tar.xz
	https://cdn.jsdelivr.net/npm/hls.js@v${HLSJS_PV}/dist/hls.min.js -> hls-${HLSJS_PV}.min.js
	https://github.com/bluenviron/mediamtx-ui/releases/download/v${MTXUI_PV}/mediamtx-ui.tar.gz
		-> mediamtx-ui-${MTXUI_PV}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"
RESTRICT="test"
PROPERTIES="test_network"

RDEPEND="acct-group/mediamtx
	acct-user/mediamtx"
BDEPEND=">=dev-lang/go-1.27.0"

src_unpack() {
	A="${A//mediamtx-ui-${MTXUI_PV}.tar.gz/}" go-module_src_unpack

	edo mkdir -p "${S}"/internal/ui/build
	edo cd "${S}"/internal/ui/build
	unpack mediamtx-ui-"${MTXUI_PV}".tar.gz
}

src_prepare() {
	default

	# place hls.min.js and set version
	edo cp "${DISTDIR}"/hls-"${HLSJS_PV}".min.js internal/servers/hls/hls.min.js
	# avoid a trailing newline as VERSION is embedded verbatim
	edo echo -n "v${PV}" > internal/core/VERSION
}

src_compile() {
	ego build
}

src_test() {
	# avoid exceeding the Unix-domain socket path length limit
	local -x TMPDIR=/tmp
	# tests share TCP listening ports across packages
	ego test -p 1 ./...
}

src_install() {
	einstalldocs

	dobin mediamtx

	# adjust logging here to avoid interfere with tests
	sed -i  -e '/logDestinations/s|stdout|file|'\
		-e '/logFile/s|: |: /var/log/mediamtx/|' \
		mediamtx.yml || die "sed failed for mediamtx.yml"

	insinto /etc/mediamtx
	doins mediamtx.yml
	dodoc api/openapi.yaml

	newinitd "${FILESDIR}"/mediamtx.initd mediamtx
	newconfd "${FILESDIR}"/mediamtx.confd mediamtx
	systemd_dounit "${FILESDIR}"/mediamtx.service

	insinto /etc/logrotate.d/
	newins "${FILESDIR}"/mediamtx.logrotate mediamtx.conf

	keepdir /var/log/mediamtx
	fowners mediamtx:mediamtx /var/log/mediamtx
	fperms 0750 /var/log/mediamtx
}
