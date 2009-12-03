Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Thu, 3 Dec 2009 19:26:53 +0100
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org, 558492@bugs.debian.org
Message-ID: <20091203182653.GA5512@graeme>
Mail-Followup-To: kbd@lists.altlinux.org, 558492@bugs.debian.org
References: <20091129115349.GA31174@mix.mmjgroup.com>
	<20091130190528.GA5624@graeme> <4B170D4C.7060700@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="jRHKVT23PllUwdXP"
Content-Disposition: inline
In-Reply-To: <4B170D4C.7060700@gmail.com>
Jabber-ID: michi@uiae.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: Re: [kbd] Bug#558492: kbd_1.15.1-1(ia64/unstable): FTBFS: compile
	errors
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
X-List-Received-Date: Thu, 03 Dec 2009 18:27:08 -0000


--jRHKVT23PllUwdXP
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

tag 558492 pending
thanks

On Thu, Dec 03, 2009 at 03:58:52AM +0300, Alexey Gladkov wrote:
> On 30.11.2009 22:05, Michael Schutte wrote:
> > I guess the most =E2=80=9Ccorrect=E2=80=9D fix is a memcpy() of the inp=
ut buffer to the
> > correctly aligned address of psfhdr.
>=20
> Yes. I think this is the most correct way.
>=20
> http://git.altlinux.org/people/legion/packages/kbd.git?p=3Dkbd.git;a=3Dco=
mmitdiff;h=3Dd10c22e120863a4dc2dc6fd82431bdb962327891

Great.  I=E2=80=99m applying this for the next Debian revision as well.

> This should fix the problem. But I checked the only cross-compilation
> for ARM.
>=20
> Can you confirm fix for other archs?

I just tried a native build on an ARM machine; everything seems fine.
Debian=E2=80=99s autobuilders will soon provide feedback regarding the other
architectures :-)

Cheers,
--=20
Michael Schutte <michi@uiae.at>

--jRHKVT23PllUwdXP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQEcBAEBCAAGBQJLGALtAAoJEPPkEi8djCYarTsH/1zmiM7aiTl7Kl+PqBkvbxBn
gaskP3sKaoYUqQ0T5nJCPp7kn/fL/0ZtyymiftnozNMqT2hQN8a0EExrUX8xZGLO
+TnTTFlYHRv3FdZWxdvs57lI0MIzPg2cmpFiHbBw4m7tdup22z5duAtjGjtjFhlR
dPkhZz1owgv+YF78f7pclcYqVECpMZjIEGe2wI+81xA4zsGSYAJCEvdax9IqOVyt
fWxvgcZQDgagNzyB2RFszvgDjcGldOKf5Lsbt5sZ4sWE9up3DwRJK5f14VlnDjyI
y33P6N8xNH1m058oaoIBa/3SS+SHfkM/p6MVt/lRAMceEy3NUqkIAQ15Ws1rD5A=
=D4r2
-----END PGP SIGNATURE-----

--jRHKVT23PllUwdXP--

