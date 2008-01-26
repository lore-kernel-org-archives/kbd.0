Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd@lists.altlinux.org
Date: Sat, 26 Jan 2008 12:30:15 -0500
User-Agent: KMail/1.9.7
References: <479B3AD6.5090209@gmail.com>
In-Reply-To: <479B3AD6.5090209@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1232290.ouSA9vlgVv";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200801261230.16250.vapier@gentoo.org>
Subject: Re: [kbd] [ANNOUNCE] kbd-1.14
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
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
X-List-Received-Date: Sat, 26 Jan 2008 17:30:25 -0000

--nextPart1232290.ouSA9vlgVv
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 26 January 2008, Alexey Gladkov wrote:
> kbd 1.14 Release Notes
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> The kbd-1.14 release is available at:
>
> ftp://ftp.altlinux.org/pub/people/legion/kbd/
>
> Feedback and bug reports, as always, are welcomed.

erm, the tarball doesnt have a configure script ?

any reason you dont use automake ?

you should ship loadkeys.c and analyze.c with the tarball so people who=20
compile dont need yacc/lex

AC_ARG_ENABLE(nls) is incorrect in configure.in ... third argument should=20
read:
enable_nls=3D$enable_val
and then the tests afterwards should read:
if test "$enable_val" =3D "yes"; then

similar issue with AC_ARG_ENABLE(optional-progs)
=2Dmike

--nextPart1232290.ouSA9vlgVv
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.7 (GNU/Linux)

iQIVAwUAR5tuKEFjO5/oN/WBAQJwPRAAhHK97JkxbqLwrX5kkSPXWeC11wmxNKBL
6NcVtnzftrnGDNTUmawEU7hjnmgcyUiGohSphCu04ezEoPmXWwGbQfTwT1c6HKAQ
B2pyh+T+46X3I9YhuL/o5gkhodF9rGCyiU9L1RGACUvV76HIMQRPG8+dH2VFhXDR
8IMIlhDJ/oL8cihwEspoYjlNW8RXfmC9a5ds0M90yk7pwxOltIYqffsX0dRW0eXB
6RfEpNv3fvK+BbhaJZ4SG/1wS8RASkAITMVJomyVd37eqcjEZrQrNbGep5VxQ7xq
6bF8o3PXQEUF3R1WGjopZgtVkfZ5omEvTscXnwOjioZHHzDGCE8i1o3lyWZi8xvX
9XFfVgcbuY+Thln666S3V/HhRKwEYeRvPfaEGiCYkiogceW9T2iJvLxnJKNIY4FN
gac25xTVXGm7piMucZGy4RQbkb31cj8UxiKnrEEn652RafuPRooTtc9Q0Lixv9Yg
2l5gdrZwpiSiY9znUPHrErl/h7E6ViBz/4plIEjI7v/Rv1LUnr14W6WDXHped1Ah
gPFA9Cyyk55A2HyjtzQ9vBZbXmrLl/z26IRmUNn2veWglSeVfs2dLwXArnFFztns
v4e+IotxiyPN3cGZp4eu/Y6kOmXvgZCxa2dSjntuWFGF3iwoQURc4IHDYYIEcovS
7BTgl7P64sI=
=xR9J
-----END PGP SIGNATURE-----

--nextPart1232290.ouSA9vlgVv--

