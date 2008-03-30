Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd <kbd@lists.altlinux.org>
Date: Sun, 30 Mar 2008 13:15:53 -0400
User-Agent: KMail/1.9.7
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_Jr87HdxWcegN21B"
Message-Id: <200803301315.54000.vapier@gentoo.org>
Subject: [kbd] [patch] support CTRL+[ in jp106.map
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
X-List-Received-Date: Sun, 30 Mar 2008 17:12:23 -0000

--Boundary-00=_Jr87HdxWcegN21B
Content-Type: multipart/signed;
  boundary="nextPart13741388.bJqNx0fILQ";
  protocol="application/pgp-signature";
  micalg=pgp-sha1
Content-Transfer-Encoding: 7bit

--nextPart13741388.bJqNx0fILQ
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

this patch fixes CTRL+[ in the jp106.map:
http://bugs.gentoo.org/71870
-mike

--nextPart13741388.bJqNx0fILQ
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.7 (GNU/Linux)

iQIVAwUAR+/KyUFjO5/oN/WBAQIoQxAA5VHjB6hn9V3NUQ/OqH52yytsEOLWBD8l
5BkuhrO0x/N6lH9/LwinOtxEPHPDJFdkg22wx+yFfzCysFNZrB6mJ10Ge+kpbzW2
kQWG42cPNwI0XJsEIsSnfir27CZcfssOvkel0cRgLJ9o5WWqUy0utRR9ew7DS3gZ
GhgPOekEra7ab/fAGlO+rQ7qhxrAeuao3vdDiB7qYcfvooKZc3aKrOQi+PBDWWwu
0ggWLFcgoksGQBhKxEsPKTGn/YVzDmV/rzWJacGVGt3GfapuGeFj3U7FVsxlxqWN
1M5WYiK1BOxvSLgHAM65uY784xRfzEw0tMFHkatauy7FFSNfUxb2uyjyOfpdFY41
ygMGY/v2dGGdATRVt0IQHcnL7nhgzqkHfIpqdqcMAARH0KdtjWmpugCwxSYj6EB4
SVxqEwxzC4l2EbprX0gdj2TCt5NauLNQr4XuJaidGk0JbZgZtGkkOJhbbFW7pAjf
9Vy5m90+H/M2EzjmAjjHsHeQHsEqRmI3MTEaA5MYD6SxI7wTM4uu+saMkkcW8y+J
zY/lc9FH2SqHfpTYCQ8ZnOBW6VQ7VJP6O5I/WKRd7WVPmmjkGVdCXDxSPJDslU2v
2Ex8lKmeJjOBPqdPKqV/MIiyEdbl8PkKLBHWbu2oNCK/W6DnoTHuOIPGyih67W+i
VLEddv7K7Z0=
=sI5g
-----END PGP SIGNATURE-----

--nextPart13741388.bJqNx0fILQ--

--Boundary-00=_Jr87HdxWcegN21B
Content-Type: text/x-diff;
  charset="us-ascii";
  name="kbd-1.12-jp-escape.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="kbd-1.12-jp-escape.patch"

Recognize Ctrl-[ as Escape.

Patch by OKUMURA N. Shin-ya.

http://bugs.gentoo.org/71870

--- data/keymaps/i386/qwerty/jp106.map
+++ data/keymaps/i386/qwerty/jp106.map
@@ -35,6 +35,7 @@
 keycode  26 = at               grave
 	control	keycode  26 = nul
 keycode  27 = bracketleft      braceleft
+	control	keycode  27 = Escape
 keycode  28 = Return
 	alt	keycode  28 = Meta_Control_m
 keycode  29 = Control

--Boundary-00=_Jr87HdxWcegN21B--

