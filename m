Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 11 Aug 2020 13:03:13 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20200811110313.zfro2uzzblhhph6z@comp-core-i7-2640m-0182e6>
References: <1909938.sMbdTEIChi@void>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="x6z2egyq56mag62f"
Content-Disposition: inline
In-Reply-To: <1909938.sMbdTEIChi@void>
Cc: nsklaus <nsklaus@yandex.com>
Subject: Re: [kbd] Missing macbook keymaps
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
X-List-Received-Date: Tue, 11 Aug 2020 11:03:17 -0000


--x6z2egyq56mag62f
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 21, 2020 at 11:34:42PM +0200, Juraj Oravec wrote:
> Hello,
>=20
> One of our users reported that some keymaps for his/her macbook are=20
> missing, which s/he was able to find in Debian.
>=20
> The keymaps:
> - mac-macbook-de
> - mac-macbook-fr

Do I understand correctly that I add these two keymaps from console-data ?

> From our reporter:
> > These keymaps are around 99% correct (they have only one key that is
> > inverted, that is the "#@" key that is inverted with the "<>" key)
> > it's a very little problem.
> > Many macbook share the same keyboard model as me.
>=20
> Probably also add/create english version if it is not some default one.
>=20
> These keymaps are available in package "console-data"[1] in Debian.
>=20
> Environment:
> HW: MacBookPro12,1 early 2015 model, the 13" intel iris 6100 gpu only.
> OS: Artixlinux (Archlinux with simple init systems)
>=20
> If there is some missing information I included the original reporter in=
=20
> CC.

nsklaus wrote:
> on arch, like on other distro (debian, redhat too), the keymaps
> "mac-fr, mac-us, mac-de" aren't suitable for macbooks at all.

These files are very old. They are clearly not for modern macbooks.
As far as I remember they are for old macintosh.

The keymap for Apple USB keyboard/trackpad (ISO), Swedish was added
recently. Unfortunately it is only for Swedish.

I do not use these keymaps. I have a MacBookPro8,1 and I'm using the
i386/qwerty/ruwin_cplk-UTF-8.map on it.

nsklaus, keymaps from i386 don't suit you?

--=20
Rgrds, legion


--x6z2egyq56mag62f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEfyo9BymBSaB5PJpOpFq6VEz/1DQFAl8yevEACgkQpFq6VEz/
1DTfng//TkWrtK83WIzptxaEmIQd7QdH642a+yJsAG0nPESSvtChiDs0n1xiHKxA
7tXhsMIagOul00zjmWx4YefU/Yh73FYsIc4c93qGLggH5y/C2J6gQRrimGU2KPbV
BpSTI1nbSiktvMWwfEUrAoHNpfJmTlu24pD6rx4SPJ1gjyOmr7jb0ZM60nFEMu3t
7p9NGFgAEFm6Z8zYy0Vb2pfYxcAOHWHlKAVsEkIO8yhqhXPfD2wk/xo5tgNblXMB
VTDefv8GbXWym7XaiQSba/7Msj5cF7K56ujOBXt+pJDLL8jlWYGYml5FJ12uHab0
fMPDfPdpkLviViAy9kF0oHaS/1M9MBOAP1QlS64XLReCQhNewBa1GCbm/Zu4JZwL
s+7jkrl1z63hM7vTCYAlCswqJIfA5ITNP9u9SfbgNoNUPcUdrlF/bZokvreHiCjU
LDoxO2lIuiguby19QSkSira1j58YbQw9RM9Gj3wuEgrZI3HLmB/inSgNZU6dBMDz
n6F3aty9NaiozjGs3GI0tHI3DaZvDqR0APntIUzh7bmSCCZ5yVe6VQZidydXB3Pb
9GNIfkgGAtmY1v4++OvjvLE4W3wRB/xgzX0v1nTuab88NvNV2cZC2U7NzJEgLWJh
FOSWiCKFTkQP3jrYLt0TkpX0xtFXNfvchivDjYjv47oDInrdNRQ=
=X5pE
-----END PGP SIGNATURE-----

--x6z2egyq56mag62f--

