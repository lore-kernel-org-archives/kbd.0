Return-Path: <polynomial-c@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_HI,
	SPF_PASS autolearn=ham version=3.2.5
Date: Tue, 22 Apr 2014 19:26:36 +0200
From: Lars Wendler <polynomial-c@gentoo.org>
To: kbd@lists.altlinux.org
Message-ID: <20140422192636.4988c86e@shanghai.paradoxon.rec>
Organization: Gentoo
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.23; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	boundary="Sig_/8uIlaPgg=dNA/hts4sK.W+v";
	protocol="application/pgp-signature"
X-Mailman-Approved-At: Tue, 22 Apr 2014 22:02:32 +0400
Subject: [kbd] >=kbd-2.0.0 doesn't load keymaps on sparc
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.12
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/options/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Apr 2014 17:27:05 -0000

--Sig_/8uIlaPgg=dNA/hts4sK.W+v
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Hello dear list readers,

it seems like >=3Dkbd-2.0.0 fails to load keymaps on my sparc machine
which is a SunFire V240 running Gentoo Linux. Same kbd versions on x86
Gentoo machines are working fine so does kbd-1.15.5 on sparc.

This is what I get with kbd-1.15.5:

# loadkeys -V ; loadkeys -v de-latin1-nodeadkeys | egrep
"^Load|^Changed" loadkeys from kbd 1.15.5
Loading /usr/share/keymaps/i386/qwertz/de-latin1-nodeadkeys.map.gz
Changed 975 keys and 26 strings.
Loaded 0 compose definitions.

As you can see, keys were changed and my keyboard (Sun Type 6 USB) with
german layout has the correct keys assigned.


This is what I get with >=3Dsys-apps/kbd-2.0.0 instead:

# loadkeys -V ; loadkeys -v de-latin1-nodeadkeys | egrep
"^Load|^Changed" loadkeys from kbd 2.0.1
Loading /usr/share/keymaps/i386/qwertz/de-latin1-nodeadkeys.map.gz
switching to de-latin1.map
switching to qwertz-layout
switching to compose
switching to linux-with-alt-and-altgr
switching to linux-keys-bare
switching to euro2.map
switching to compose.latin1

Changed 0 keys and 26 strings
Loaded 158 compose definitions


And still wrong keyboard layout as indicated by the output "Changed 0
keys". (On a sidenote, it seems like loadkeys from >=3Dkbd-2.0.0 prints
verbose messages to stderr and not stdout like kbd-1.15* did.)

I have no idea how to debug this especially since loadkeys doesn't
print any kind of warning or error.

More detailed information about the sparc machine's toolchain etc. can
be obtained from the Gentoo bug I opened at [1] in case that matters.

Please CC me on replies as I am not subscribes to this list.

[1] https://bugs.gentoo.org/508436

Kind regards
--=20
Lars Wendler
Gentoo package maintainer
GPG: 4DD8 C47C CDFA 5295 E1A6 3FC8 F696 74AB 981C A6FC

--Sig_/8uIlaPgg=dNA/hts4sK.W+v
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iQIcBAEBCgAGBQJTVqZRAAoJEPiazRVxLXTFCCoP/33wHMsuU1HI1WWQkvHUosCn
GqSxj7fbvMn0JLoNIftdAgkfOmziWgK3UxCV7BVeEaJ/QGtQVYhxUoygMID8lfJo
BVv/hfLjULH7THtpwlV2VAwwmSEdWpB4oMJa9Nm7KXS+6XKiNOVVlb6iDU73vpBL
17meBZRYVOiKKDRnJvpzBHSbw5ioe+CdGCM/b5zga2u2KKjBJk/9WrAIOef+P3nB
on9vjxP6u6J1UOX4/lCfmfW3T42fBBp/manzi6tbG5IC36okXLb6qBqjXUJzSHYx
DSAf4IdNI57GmAnZdJiaNCepqWx8d2DwuP6azTt1ofOXbBAzjYN8YCN7Tp925NjV
N/aWA5z5LexgXDN20CnU1kIIp7k4cFjvceF3WBSVHXNEZ/lvKH0nUqbNz0hvM7Bk
WPDm9sn/co9jqxJRlYP3uTOldHDwUOIcgYQiodZeToaAOWK00viurxu7B7VelHq3
yal1ovk2K3FChDoJXVu41BhPa9DzwzLFmCZj8inj8l2XX9ipjT4+ywsrN5dDG9/j
WQ0S2R9oKwuCCflSG/FCHxtk5J2oB9gbNiOqT48KaQPtbPzgrYSsJRiFe7RQLZKt
ZwgTuSyAsI9HBHUeqEQzxc8LR4zgFpDA7nvYgq58aPrhRzmEfkE52jTUmjZupuZ6
PKHpXVB5ASyK2yB34kbv
=LFBC
-----END PGP SIGNATURE-----

--Sig_/8uIlaPgg=dNA/hts4sK.W+v--

