Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Wed, 6 May 2009 21:06:08 +0200
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Message-ID: <20090506190608.GA4840@graeme>
Mail-Followup-To: kbd@lists.altlinux.org
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="ibTvN161/egqYuK8"
Content-Disposition: inline
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: [kbd] Pull request for auto-convert-keymaps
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
X-List-Received-Date: Wed, 06 May 2009 19:06:32 -0000


--ibTvN161/egqYuK8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hey,

May I ask you to

    git pull git://git.debian.org/pkg-kbd/kbd.git auto-convert-keymaps

into your auto-convert-keymaps branch?  This is the one-line log:

    5aa247b Regenerate analyze.c and loadkeys.c
    18eadfe Support Unicode compose tables
    b9f77f5 Support bidirectional conversion of keysyms
    68cbd1c Fix two problems with the keymap auto-conversion patch

Cheers,
--=20
Michael Schutte <michi@uiae.at>

--ibTvN161/egqYuK8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJKAd+bAAoJEPPkEi8djCYai+0IAIQYba9Qs5mbpbRfPgtyvJUq
ZTvsjBws2nY1TUKKp98JQ2pYtuIpNfqfVtsFjc1CurokaW7Gkf+2mlhzyi4qxPG4
0n94O1Ed+AcSmwuM25RlgW+Zmup+YyDP6nblPMD9vfNaFJ4nBAoWHKznuAIBI/SQ
7Sj+T9ZjQJ/ZJrcsgsTO3kDuh0+FmKWlxX1b5d1eXTtxeE5BXSd94Z/HkV0qw9IV
RSPku7nr+mpUy0NkgETdD0KlWfxRA5J49qxkQk1JrEq9vc8BNXox4dy3SudV2wsZ
dGV5FeiBzg9cBwuaOw3c86IMu30S2m7F7HYbCqQ0l+URvtJ8f9sR6zuBp1mi2KI=
=2VsM
-----END PGP SIGNATURE-----

--ibTvN161/egqYuK8--

