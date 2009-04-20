Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Mon, 20 Apr 2009 20:39:50 +0200
From: Michael Schutte <michi@uiae.at>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20090420183950.GA4249@graeme>
Mail-Followup-To: Linux console tools development discussion
	<kbd@lists.altlinux.org>
References: <20090414174549.GA4174@graeme> <49E5021C.5040703@gmail.com>
	<20090415135344.GA3881@graeme> <49E676DE.70200@gmail.com>
	<20090416154504.GA8180@graeme> <49E7B8B5.5000302@gmail.com>
	<20090417200140.GA28229@graeme> <49EB4A7C.5080006@gmail.com>
	<20090419165046.GA17623@graeme> <49EB5BF3.80309@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="sdtB3X0nJg68CQEu"
Content-Disposition: inline
In-Reply-To: <49EB5BF3.80309@gmail.com>
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: Re: [kbd]
	=?utf-8?q?=5BPATCH=5D_loadkeys=3A_Auto-convert_=E2=80=9Ctra?=
	=?utf-8?q?ditional=E2=80=9D/Unicode_keysyms?=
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
X-List-Received-Date: Mon, 20 Apr 2009 18:40:10 -0000


--sdtB3X0nJg68CQEu
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Apr 19, 2009 at 09:14:27PM +0400, Alexey Gladkov wrote:
> I use ALTLinux.

Humm.  I could have guessed that.

> Kernel is:
>=20
> http://www.unsafe.ru/lakostis/RPMS/ALTLinux/kernel-2.6.28/repo/SRPMS.hash=
er/kernel-image-lks-wks-2.6.28-alt4.src.rpm
>=20
> Do not shy of domain name. :)

:-D

On Debian userland plus kernel-image-lks-wks-2.6.28-alt4, my patch still
works.  I also downloaded the ALTLinux 4.1.0 live CD from [1]; this one
uses kernel 2.6.25-std-def-alt8.M41.1.  I started it in qemu, copied
over the patched loadkeys binary and tested it again.  Still no problem!

I=E2=80=99m seriously confused why you are getting these weird results :-(

[1] http://en.altlinux.org/ALT_Linux_4.1_Desktop

--=20
Michael Schutte <michi@uiae.at>

--sdtB3X0nJg68CQEu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJJ7MFxAAoJEPPkEi8djCYa9OcIAJeWBjM7BXQzf96VbThd8y4s
XGvuZ+ls/Z8HvxzMsxGsUDZAnTeRpghm/7Bb8Wz5feaGG557/iY+LIOSK84CJzlz
H7VfR4zwr4gL0opa96qu9hwdelpfmjErsB+iXO/0d7yWC5R3kOx7uBOE1rCZHMoW
bF1ASQnF4UwZxkMRP7a608aE5JjR25gBrZfR7O853ondylEGBoyCDtnJ01STaLG0
wpiKfeqouLDCrqCw4HtJPFj3mEAfJ0vzXvtJVmB9VZOvntbCZyPsHu4LF6E+ZbuF
r43iNapVAjiBlA/HzjSayQkg1y2bxLkpevX2UXEfLOMMJLl9QEvYaCOIy39VXPA=
=vHMK
-----END PGP SIGNATURE-----

--sdtB3X0nJg68CQEu--

