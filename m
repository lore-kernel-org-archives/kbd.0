Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 15 Dec 2020 21:49:54 +0100
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20201215204954.bcrtr2noluszqgwe@example.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="vh6aieilrvol4vcm"
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.4.0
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
X-List-Received-Date: Tue, 15 Dec 2020 20:49:59 -0000


--vh6aieilrvol4vcm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

kbd 2.4.0 Release Notes
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

The kbd-2.4.0 is available at

https://kernel.org/pub/linux/utils/kbd/kbd-2.4.0.tar.xz


Changes
=3D=3D=3D=3D=3D=3D=3D

- Keymaps:
  + fi.map: use newly added deadkeys
  + Added support for a few derivatives of neo
- Fonts:
  + Updated sun12x22 font
  + Updated solar24x32 font
- libkeymap:
  + Added additional deadkeys


Git repository
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git
git://git.altlinux.org/people/legion/packages/kbd.git
https://github.com/legionus/kbd.git

Feedback and bug reports, as always, are welcomed.


Changelog
=3D=3D=3D=3D=3D=3D=3D=3D=3D

Alexey Gladkov (5):
      Do not install internal library
      Update solar24x32 font
      libkfont: Use only KDFONTOP
      po: Update cs and sr translations (from translationproject.org)
      v2.4.0

Alica (1):
      Update sun12x22.psfu

Arkadij Chistyj (1):
      vlock's pam config added to destination directory

Dave Jones (1):
      Fix use-after-free of pipe_cmd

Jiri Slaby (3):
      libkeymap: remove last ushort
      libkeymap: note about --unicode use
      libkeymap: unify non/unicode accent_table generation

Marko Myllynen (1):
      fi.map: use newly added deadkeys

Oleg Bulatov (1):
      Additional deadkeys

Valentin Herrmann (1):
      Added support for a few derivatives of neo

--=20
Rgrds, legion


--vh6aieilrvol4vcm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEfyo9BymBSaB5PJpOpFq6VEz/1DQFAl/ZIXEACgkQpFq6VEz/
1DQYcQ//UNaCGOXSCOiFGXZ6MZ5cYU0vIoQMHenFowvwsOdLE3wgnIXQLOFnm1Jn
jnKgtGz10KypFbAD6Eif5Yp/gBiGk0glp90W6sQRvdZyB3ejGM/gfHNegwCMrjZh
qrqxV+pMsG5qb79GSvLPLFPdNljbWzrx69A/cu1cq7ZrSmeuIa/NSWTN2diF8NGL
IRORvk1/X2mJOlmB6B7KrFD5qMILX/qEp6rk7Pgex6xUf3iQtBj9L15m9KMcQ34r
PVl+JTE/fZHc4wsS7A2wjFUJMOrnpSm8XIJwxrM8X4H2xzXO7hZPTdtN1vZdRK6S
f5rRT9exj+k8ZWBJOhZw2wSq8g5WlHDQUmxsahzuvH3xhcURto3W2wZ5htTe87Rp
l+On871AGjVgoIv+Tfyuz2Bwr75jLwaCu6r6QvtkxPLLdAO0cmFKfRM0AJ6ZmLzx
leFlBE5FCjGwPDi/zTwPn3MFCbVEBFBUH1+TbFinWFxKr/62nAwbvbd+qA6xN5UE
AH1ZMDd9a1MeAbqHA5MHtZWGPHbu82gxI7evDxMmL4lhtuHNPNTBMxdO9p163MGK
MhDZ7W4PQSKE2goElzRs96uVJO56IEkCpbMFqKd6oHmUSoAGRner0cpX89BKG2N3
cH7Dg5MzJESlFaPdYWnOZSNHViegH++7Rft90OUkN+TcjyKTRck=
=OjDW
-----END PGP SIGNATURE-----

--vh6aieilrvol4vcm--

