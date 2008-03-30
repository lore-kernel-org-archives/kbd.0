Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd <kbd@lists.altlinux.org>
Date: Sun, 30 Mar 2008 13:14:25 -0400
User-Agent: KMail/1.9.7
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1334227.6mBxShihh6";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200803301314.25946.vapier@gentoo.org>
Subject: [kbd] [patch] do not use -s with `install`
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Mar 2008 17:29:48 -0000

--nextPart1334227.6mBxShihh6
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

stripping is for the admin to do, not the package.  it also breaks things a=
s=20
`install -s` will always execute `strip` which may not be the strip you wan=
t=20
when cross-compiling.

i just run: sed -i 's:install -s:install:' src/Makefile.in
=2Dmike

--nextPart1334227.6mBxShihh6
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.7 (GNU/Linux)

iQIVAwUAR+/KcUFjO5/oN/WBAQJ7yRAAnHcXnB8PigXLKFxZeEWJ/kAW9tW/Uzhm
C05P8Y+Sg9LIvDflaeWVOe+mRj43adOp4xXXE/B/NcOWFxH1UqMbRv8A2fuHTZGw
jR5EbLnkcMwGyG9YtiP+dMMUpm4jzXvsMFubQXsL9zvb0PUaClismiZ1Y2wDKJQF
R+/kXoGAZv8YftWJUn0J6IoUgKCUr2I16TGNCCXhs+XYjiFL3ipR4CiGoT/R4+Cl
hQDM+QfjhJ8eRorEBhImLbq1Gyw53Ltz2CWmQQ8J5bRLIavfDR1QQRuG/pMzVvtV
ziL6cCQu/+Hqa7gCeKStUKarAmKSgPSGxPumAO+ezZdalsavnfKHQBTWMA+XKDJh
sdTHkBVv7mfrgzER3cFSuo8TsocI5PETr9iyk1FJK9ghlpNeNCYkXk5eoq1B2SAf
GvpXe67lzYhnEdR429+XWfCY1D00Vc0k8sv3lP8O73RCnT6XKD6Tbp9AVugWTTn9
683IzRBnYDgMimalMp3O6UdCK3r1q5VWq3jCunVYzMWm+aMEeBLWcH0WJzRtJgBd
eypBUeqRBecmZ09zyljKqE9+UWmtgmTSxrwYNfBfA+XzE5H+KG8032ncBkFVi/8v
vPVWtXaBLsBH1sha4kw8zzmeP1uDF64hehGV9qtK413ZNWgdExXi/uShbKhUBRe1
3HcAWhc2RZ4=
=Zk/5
-----END PGP SIGNATURE-----

--nextPart1334227.6mBxShihh6--

