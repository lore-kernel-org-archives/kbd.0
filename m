Return-Path: <dimiter.p@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:mime-version:content-type:content-disposition:user-agent;
	bh=1AWDx4q4N9MVgLWMi8mrhm7wHNBZTroM/4JRdjDv1WA=;
	b=U7GTeAG48v3fbQi/dTNd2VbhjAwE/5FO1N2XXIf4PNDnMcD+FwdjnLhgSC69UxMkRr
	yU4NkQLd0rYJIpDS3pIXq4BtEW/cnInE/3nd6kjk30NR9EzB6pzRIzw+CCKqKQ8Wiax2
	MzWRaylE4o7LLgXSGNyA7Qtzi0BUeKI5DC/TQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-disposition:user-agent;
	b=vaezxUGTZeXyhfMp5nBDScci2MC5C8ABKx3edx6Igt3y09G5GQUH2PU75Qs9WfFXfy
	hZzzC5K8hDR6dzrjVTpcvCL8p+95UiD+T2UCRLgP4dsOmV2shE1ugn4j6DmLcgkfv5W4
	0RwolSuk7br9N5iosijPy8h7IopVQiGKPNuyc=
Date: Mon, 2 Mar 2009 00:07:26 +0100
From: Dimiter Petrov <dimiter.p@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20090301230726.GA1881@dim-laptop.home>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="PmA2V3Z32TCmWXqI"
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Mailman-Approved-At: Mon, 02 Mar 2009 10:36:26 +0300
Subject: [kbd]  bg_pho-utf8 keycode 38 assignment fix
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
X-List-Received-Date: Sun, 01 Mar 2009 23:07:33 -0000


--PmA2V3Z32TCmWXqI
Content-Type: multipart/mixed; boundary="ZGiS0Q5IWpPtfppv"
Content-Disposition: inline


--ZGiS0Q5IWpPtfppv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

I noticed that when using the bulgarian phonetic utf8 keymap, a cyrillic "i" was output
instead of a cyrillic "l".

I'm attaching a patch fixing that.

--ZGiS0Q5IWpPtfppv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="kbd-1.15-bg_pho-ut8.patch"
Content-Transfer-Encoding: quoted-printable

--- kbd-1.15/data/keymaps/i386/qwerty/bg_pho-utf8.map.orig	2008-10-23 21:03=
:59.000000000 +0200
+++ kbd-1.15/data/keymaps/i386/qwerty/bg_pho-utf8.map	2009-03-02 00:00:40.8=
87701000 +0100
@@ -304,8 +304,8 @@
 	shift	altgr	alt	keycode  37 =3D Meta_K         =20
 keycode  38 =3D +l              =20
 	shift	keycode  38 =3D +L              =20
-	altgr	keycode  38 =3D U+0438
-	shift	altgr	keycode  38 =3D U+0418
+	altgr	keycode  38 =3D U+043B
+	shift	altgr	keycode  38 =3D U+041B
 	control	keycode  38 =3D Control_l      =20
 	shift	control	keycode  38 =3D Control_l      =20
 	altgr	control	keycode  38 =3D Control_l      =20

--ZGiS0Q5IWpPtfppv--

--PmA2V3Z32TCmWXqI
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkmrFS4ACgkQx6aOyzehlMUDSQCg4dd43SuIp+Pd0JOXdoGRv+lB
SiwAoPEb3lNaZXJYWk81zp6fTyqdjEuY
=eLG1
-----END PGP SIGNATURE-----

--PmA2V3Z32TCmWXqI--

