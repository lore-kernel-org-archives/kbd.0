Return-Path: <ldv@altlinux.org>
Date: Sun, 2 Dec 2012 23:11:33 +0400
From: "Dmitry V. Levin" <ldv@altlinux.org>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20121202191133.GB9663@altlinux.org>
References: <50BB4266.3010408@gmail.com> <op.woow3weiodbuyo@darkness>
	<op.woo4vutaodbuyo@darkness> <20121202184906.GB9477@altlinux.org>
	<op.wopdehb4odbuyo@darkness> <20121202190158.GC9477@altlinux.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="V0207lvV8h4k8FAm"
Content-Disposition: inline
In-Reply-To: <20121202190158.GC9477@altlinux.org>
X-fingerprint: FE4C 93AB E19A 2E4C CB5D  3E4E 7CAB E6AC 9E35 361E
Subject: Re: [kbd] [ANNOUNCE] kbd-1.15.4 (stable)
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
X-List-Received-Date: Sun, 02 Dec 2012 19:11:33 -0000


--V0207lvV8h4k8FAm
Content-Type: text/plain; charset=koi8-r
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 02, 2012 at 11:01:58PM +0400, Dmitry V. Levin wrote:
> On Sun, Dec 02, 2012 at 09:52:55PM +0300, Dmitriy Perlow wrote:
> > Dmitry V. Levin <ldv@altlinux.org> =D0=C9=D3=C1=CC(=C1) =D7 =D3=D7=CF=
=A3=CD =D0=C9=D3=D8=CD=C5 Sun, 02 Dec  2012 21:49:06 +0300:
> > >On Sun, Dec 02, 2012 at 06:48:56PM +0300, Dmitriy Perlow wrote:
> > >>Dmitriy Perlow <dap@open.by> =D0=C9=D3=C1=CC(=C1) =D7 =D3=D7=CF=A3=CD=
 =D0=C9=D3=D8=CD=C5 Sun, 02 Dec 2012  16:00:58 +0300:
> > >>
> > >>>Hello. I've got a build error:
> > >>>
> > >>I've solved it. The patch is included.
> > >
> > >That is, you propose to remove c-format keyword from a format string j=
ust
> > >to force es.po compiled, despite of the fact that the translated format
> > >string in question will certainly violate format string constrains?
> > >No, patches like that should never be considered.
> >=20
> > It is a fixed openSUSE's patch for the 0.15.3 version. If you have a =
=20
> > better solution, please submit it.
>=20
> When msgfmt complains about a fatal error, the worst possible solution is
> to shut msgfmt up like you did.  If a translated format string violates
> constrains, it should be either fixed or removed, you know.

Unless msgfmt is unjust and complains erroneously.


--=20
ldv

--V0207lvV8h4k8FAm
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEARECAAYFAlC7p+UACgkQfKvmrJ41Nh4n0gCfbTBj3ZbUMtHid3Tybd2XBS2i
fl0AnRBU4dgjk0rPc1ImjMQPCYQB8LOB
=iZOB
-----END PGP SIGNATURE-----

--V0207lvV8h4k8FAm--

