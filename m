Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-4.2 required=5.0 tests=AWL,BAYES_00,
	FH_DATE_PAST_20XX, RCVD_IN_DNSWL_MED,
	SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd@lists.altlinux.org
Date: Mon, 4 Jan 2010 19:28:36 -0500
User-Agent: KMail/1.12.4 (Linux/2.6.32.2; KDE/4.3.4; x86_64; ; )
References: <4B3FDD09.3070504@gmail.com>
In-Reply-To: <4B3FDD09.3070504@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart8428371.m3RzfKReej";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201001041928.36955.vapier@gentoo.org>
Cc: Alexey Gladkov <gladkov.alexey@gmail.com>
Subject: Re: [kbd] NR_KEYS value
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
X-List-Received-Date: Tue, 05 Jan 2010 00:29:00 -0000

--nextPart8428371.m3RzfKReej
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Saturday 02 January 2010 18:55:53 Alexey Gladkov wrote:
> Greetings!
>=20
> I think that the value of the macro NR_KEYS in kernel much behind the
> times. Now there are many keyboards with a lot of keys (notebooks,
> media keyboard, etc).
>=20
> include/linux/keyboard.h:#define NR_KEYS 256
>=20
> First way is simple: increase NR_KEYS.
> Second way is much more harder: create a sysctl value to define NR_KEYS.
>=20
> I don't really understand how best to fix it.

since it's a kernel issue, perhaps it'd be better to e-mail lkml about it ?
=2Dmike

--nextPart8428371.m3RzfKReej
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.14 (GNU/Linux)

iQIcBAABAgAGBQJLQoe0AAoJEEFjO5/oN/WB8soP/1ms7nbpgV1BpqnCUGRiA2Uz
51VPgVEi2RYPV/cI2EigntMlhWzCzayIXPy3XdaEPQlZDegpQ6jNFsF3uf01R+UJ
e5Q1LCXVvTn2YLKnFDQjYYnGpcCYjjXxUmiE+37XtZ9U/Uk3YUs/qVJjPp+fHMaE
yDK+N6JJyIZLrnSI3uH8GOhTTG4YGJSBN1PiGYJ19Ybcd5q1ZgHYrpLP1Gwym+Dm
j8dayoKmPbq2+4k4I2vx8OoF0OuCfpySkxcRFw4mCwVixU7s5y6HHNSg3mDdb/7j
IsCqN4CHaqSM4NiP+VuzRbOMRjmwm8tyEAFY2igzrGO/yaD3ZBo8uwQrN9LwFcMR
RUItXRpV1rFHUJTFsqh5XVO2Lk+QL08I1jS4u6zXMNnEntmvlWIyYpxCml3WoNtr
Hh2aZ40/m+iebZ9k09eOkzBRzNQXFc2ICEdR3245tR92OSsApMf9QMHYZfpNyJN3
5udlRGfb5PGp9h6VeBKxrlou1Y5JR1yt4Q2C5FCtd0RAS8k4kD2K9IfiQ+hIr8pl
PtNZFzcVPELspDCAaTKAatlF3VVcXXGsCWh9pfYtBxXi04jCEOdUrF6xC0ekyx+j
QKZHwJWbJKz3GuvIKavbSQ/6ZH3UDCxxlsYiQ9cd5x+QSPkol3PrMuLt9vo0kN8P
wCpLk/vc6wxxsQBsncZt
=ZhB8
-----END PGP SIGNATURE-----

--nextPart8428371.m3RzfKReej--

