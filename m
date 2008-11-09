Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Sun, 9 Nov 2008 13:42:26 +0100
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Message-ID: <20081109124226.GA16538@graeme.homenet>
Mail-Followup-To: kbd@lists.altlinux.org
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="1yeeQ81UyVL57Vl7"
Content-Disposition: inline
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: [kbd] U+f000 and above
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
X-List-Received-Date: Sun, 09 Nov 2008 12:42:36 -0000


--1yeeQ81UyVL57Vl7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Alexey,

Do you agree with me that it would make sense to make loadkeys fail (or
at least warn the user) on U+xxxx keysym specifications >=3D 0xf000?
Currently, these will simply be seen by the kernel as non-Unicode syms,
which is confusing at best.

As far as I can tell, there are no widespread keymap files which use
this feature.

Cheers,
--=20
Michael Schutte <michi@uiae.at>

--1yeeQ81UyVL57Vl7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJJFtqqAAoJEPPkEi8djCYaasYIAInaPxSFKxNKIg1Rjauickov
7T5AdYlqyp7TnItvWTJmK3H8PiB5gTxn+Bi+ILCtgUsM/QvPG0hS+hraccmREx0O
LN5wbm0OgpSxBGNjsEqv0QiXiVjvCnBoeMPbuXMl0m2opzVUSkYMh4qfOJZ3UMfW
An4XF/Oom6VnBXUcE+OmBHvrIsbfy+DwCeRwTHGeYRmRhVGK5tR1o0+3jkHwr+Zo
ymjfbDH3zGnccVmH8uGejpR7xVufXNABE1rKjEZl11EfvHOxvdxlmVD3nAmM/5eU
/+ZMkpxsPq0vwqJgga5TWnIAXCI06lbmPEGNsVO5PB75f3D85GdaeULnLfKel2I=
=7fGM
-----END PGP SIGNATURE-----

--1yeeQ81UyVL57Vl7--

