Return-Path: <ldv@altlinux.org>
Date: Tue, 8 Jul 2014 03:32:17 +0400
From: "Dmitry V. Levin" <ldv@altlinux.org>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20140707233211.GB28529@altlinux.org>
References: <53BB2946.7050002@gmail.com>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="RASg3xLB4tUQ4RcS"
Content-Disposition: inline
In-Reply-To: <53BB2946.7050002@gmail.com>
X-fingerprint: FE4C 93AB E19A 2E4C CB5D  3E4E 7CAB E6AC 9E35 361E
Subject: Re: [kbd] [ANNOUNCE] kbd-2.0.2 (stable)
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
X-List-Received-Date: Mon, 07 Jul 2014 23:32:19 -0000


--RASg3xLB4tUQ4RcS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 08, 2014 at 03:12:06AM +0400, Alexey Gladkov wrote:
[...]
> Changelog
[...]
> Dmitry V. Levin (3):
>       vlock: implement PAM account and password management
>       vlock: rename ERROR_TIMEOUT macro to LONG_DELAY
>       vlock: introduce short delays after non-fatal PAM errors

Please note this feature in vlock may require a change in the way how
vlock is packaged.  For more details, see the commit message:
http://git.altlinux.org/people/legion/packages/?p=3Dkbd.git;a=3Dcommit;h=3D=
174f713a6d4fd1365c5a771a25e8da388268f0fe


--=20
ldv

--RASg3xLB4tUQ4RcS
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iEYEARECAAYFAlO7LfsACgkQfKvmrJ41Nh7AoACgyPaimKIgCNeh++AdhWRl0+Nb
XU0AnREy7h4klL5HhdiiQixLtGccdHA5
=42HL
-----END PGP SIGNATURE-----

--RASg3xLB4tUQ4RcS--

