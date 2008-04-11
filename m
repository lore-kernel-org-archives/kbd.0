Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd@lists.altlinux.org
Date: Thu, 10 Apr 2008 20:54:16 -0400
User-Agent: KMail/1.9.7
References: <1207798360-7912-1-git-send-email-vapier@gentoo.org>
	<200804092357.47778.vapier@gentoo.org> <47FE9998.70003@gmail.com>
In-Reply-To: <47FE9998.70003@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1580082.36qyEmktm8";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200804102054.17278.vapier@gentoo.org>
Cc: Alexey Gladkov <gladkov.alexey@gmail.com>
Subject: Re: [kbd] sparc: drop asm/kbio.h include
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
X-List-Received-Date: Fri, 11 Apr 2008 00:54:20 -0000

--nextPart1580082.36qyEmktm8
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thursday 10 April 2008, Alexey Gladkov wrote:
> Mike Frysinger wrote:
> > actually i see this was fixed with kbd-1.13 but then it was reverted for
> > kbd-1.14.  what's up ?
>
> This patch (kbd-1.12-sparc.patch) changed two things at once. First is
> rate time up to 20.0. Secondly is remove asm/kbio.h header. After
> discussion with Andries I have reverted it.

the header no longer exists for sparc, so including it will clearly result =
in=20
build failures ...

not entirely sure what version of the kernel it was dropped, but it's been=
=20
gone for quite some time.

i'm only interested in dropping the include from setleds.c and kbdrate.c.
=2Dmike

--nextPart1580082.36qyEmktm8
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.7 (GNU/Linux)

iQIVAwUAR/62uUFjO5/oN/WBAQIVFBAA0NrS4QgWQBDYL3LLI0V7oYFJPfNKFfkn
A369qya0a4CHxaNjdnFmylXrkGtb7CsZcXXCzGRUlTcC3OXz9mWkEgCwWIb/xCZZ
TrdO8tUUhAk7VfDNJPtxfOFOv8UEknXNICRzMu1iveHgKDIxA6dtihGZJyP/PXE0
RJ0qkyzmkZOEuS40sdc9St+dsCqEvOjZXpPuDl8aB6CN2XbcpkS8OMmCBUQkuv+o
pj8JfOYD97vDD1vSjwWWpKbxYXoR2MZb9aHkfeeLUDtbOGM/ZDS+qy7XYbRBgQLf
cxtY3iFCs37mGP+2hY02DOp7Bm8f8JvYuJCCrbQvV7NIaUexbMT9VjtCCllH+WEW
nbFA9KtjMpsovKUwe725YnqQTQHoK8uRxfHQ1lCnHax9fyM4ursC1iuH2XW7izsg
s79EIfwoqSC/IT9oEypDLrZKGmoZkJ2TTQXs6JpCCIdxgFQDlJhUD1fDX4R9D5ln
UFaNGE+5w8yiTZcC4kaL3jtKaU1Z3ZI0fZzqkHrvOwazm3ReA4iKIlMHnl8h0gro
cokeWETV+9Q5B4p7aiy7BHkYmnMjjttFnEnNbEW3xxMpBpPteWiYEmvGCW/oUzdW
8U2Nd4s0CTB9uMUZihwTw5xHOxqwGC7ouSDjtTz8IwM58zN4gZeYDAoWbBSTadR4
7oxuNmqHv/4=
=bUpX
-----END PGP SIGNATURE-----

--nextPart1580082.36qyEmktm8--

