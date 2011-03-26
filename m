Return-Path: <ldv@altlinux.org>
Date: Sun, 27 Mar 2011 01:33:22 +0300
From: "Dmitry V. Levin" <ldv@altlinux.org>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20110326223322.GA21591@altlinux.org>
References: <20110321214236.GA13370@graeme> <4D8C9693.9040006@gmail.com>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="Dxnq1zWXvFF0Q93v"
Content-Disposition: inline
In-Reply-To: <4D8C9693.9040006@gmail.com>
X-fingerprint: FE4C 93AB E19A 2E4C CB5D  3E4E 7CAB E6AC 9E35 361E
Subject: Re: [kbd] New vt_mode tool for kbd?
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
X-List-Received-Date: Sat, 26 Mar 2011 22:33:22 -0000


--Dxnq1zWXvFF0Q93v
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Mar 25, 2011 at 04:20:19PM +0300, Alexey Gladkov wrote:
[...]
> I thing this utility is more script-friendly and more extensible.
[...]
> #define RETURN_BASE 100
> #define GETMODE     10
> #define GKBMODE     20
> #define GKBMETA     30

Multi-value exit status is not quite script-friendly, especially for
values greater than 128, because exit codes greater than 128 are used
by the shell to indicate that a program died due to a fatal signal.


--=20
ldv

--Dxnq1zWXvFF0Q93v
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAk2OabIACgkQfKvmrJ41Nh5LAACeOHWkBtdM6oc5a0XMfOIUuU9D
LwYAoKk27VgKSOYekMNk4idVMuKH+8rv
=qSK6
-----END PGP SIGNATURE-----

--Dxnq1zWXvFF0Q93v--

