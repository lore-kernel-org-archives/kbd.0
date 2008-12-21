Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Sun, 21 Dec 2008 15:07:26 +0100
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Message-ID: <20081221140726.GA18441@graeme.homenet>
Mail-Followup-To: kbd@lists.altlinux.org,
	Piotr Lewandowski <piotr.lewandowski@gmail.com>,
	508795@bugs.debian.org
References: <20081215123440.GA4669@snowball.coredump>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="+pHx0qQiF2pBVqBT"
Content-Disposition: inline
In-Reply-To: <20081215123440.GA4669@snowball.coredump>
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Cc: 508795@bugs.debian.org, Piotr Lewandowski <piotr.lewandowski@gmail.com>
Subject: Re: [kbd] Bug#508795: /bin/kbd_mode: kbd_mode: '-C' option not
	mentioned	in manpage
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
X-List-Received-Date: Sun, 21 Dec 2008 14:07:39 -0000


--+pHx0qQiF2pBVqBT
Content-Type: multipart/mixed; boundary="IJpNTDwzlM2Ie8A6"
Content-Disposition: inline


--IJpNTDwzlM2Ie8A6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

tags 508795 + patch
thanks

Hi Alexey,

On Mon, Dec 15, 2008 at 01:34:40PM +0100, Piotr Lewandowski wrote:
> Package: kbd
> Version: 1.14.1-4
> Severity: minor
> File: /bin/kbd_mode
>=20
> kbd_mode(1) does not mention the '-C' option.

Please consider the attached patch.

Thanks,
--=20
Michael Schutte <michi@uiae.at>

--IJpNTDwzlM2Ie8A6
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="508795.patch"
Content-Transfer-Encoding: quoted-printable

commit 0bb2fb1d9334033307b0cdd6001fe6440af3067f
Author: Michael Schutte <michi@uiae.at>
Date:   Sun Dec 21 14:46:19 2008 +0100

    kbd_mode(1): Document the -C option, closes: #508795
   =20
    Signed-off-by: Michael Schutte <michi@uiae.at>

diff --git a/man/man1/kbd_mode.1 b/man/man1/kbd_mode.1
index ee3316a..960b36c 100644
--- a/man/man1/kbd_mode.1
+++ b/man/man1/kbd_mode.1
@@ -6,6 +6,8 @@ kbd_mode \- report or set the keyboard mode
 .B kbd_mode
 [
 .I -a | -u | -k | -s=20
+] [
+.I -C CONSOLE
 ]
 .SH DESCRIPTION
 .IX "kbd_mode command" "" "\fLkbd_mode\fR command" =20
@@ -30,6 +32,9 @@ and these chars are transmitted to the kernel as 1, 2, or=
 3 bytes
 In these latter two modes the key mapping defined by loadkeys(1)
 is used.
=20
+kbd_mode operates on the console specified by the "\-C" option; if there
+is none, the console associated with stdin is used.
+
 Warning: changing the keyboard mode, other than between ASCII and
 Unicode, will probably make your keyboard unusable.
 This command is only meant for use (say via remote login)

--IJpNTDwzlM2Ie8A6--

--+pHx0qQiF2pBVqBT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJJTk2YAAoJEPPkEi8djCYaeD8H/1deZBHw6ebsYdVvIahD4uLK
tggp2aztm0SR/ANSl2mZp5UVqyAT/H/6VtBFuo7wXnV4PmCzz5o9DSj/5HE8nv9c
Z/UaemMDCQ8L/62R4Rsn4plH0VNmMUmSt1XTyWzz5AihE41UNe35NcBAE4UFGblf
RsCx55GWLYPmW+6wHW6gRzf05+GcTGNUqFj5CdkauoAvoGtn14kMTWOKcb0JbfGL
T6laqEL6fmhRTQkJ7emiNPd4ejJGef7g1o2T+9tVy4vFrfd/ANJf+b4B7tGDhFsb
tuyHli9QNtLxKoxgMmh0njySFZFVYZ5wOLszVHTdKs6/35ua9nsrzcfo1Zujx6g=
=xjGM
-----END PGP SIGNATURE-----

--+pHx0qQiF2pBVqBT--

