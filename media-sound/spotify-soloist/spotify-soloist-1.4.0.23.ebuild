# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="Headless Spotify Connect receiver and command-line client"
HOMEPAGE="https://developer.spotify.com/documentation/soloist"
SRC_URI="amd64? ( https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz -> ${P}-amd64.tar.gz )
	arm? ( https://soloist-builds.spotifycdn.com/soloist_release_arm32.tar.gz -> ${P}-arm.tar.gz )
	arm64? ( https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz -> ${P}-arm64.tar.gz )"
S="${WORKDIR}"

LICENSE="Spotify"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64"

RDEPEND="|| ( media-video/pipewire media-libs/libpulse )"

DOCS=( CHANGELOG.md )

QA_PREBUILT="usr/bin/soloist"

src_install() {
	einstalldocs
	dobin soloist

	systemd_douserunit "${FILESDIR}"/soloist.service
	exeinto /etc/user/init.d
	newexe "${FILESDIR}"/soloist.initd soloist
	insinto /etc/user/conf.d
	newins "${FILESDIR}"/soloist.confd soloist
}
