Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.2 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd@lists.altlinux.org
Date: Sun, 2 Dec 2012 15:46:18 -0500
User-Agent: KMail/1.13.7 (Linux/3.6.5; KDE/4.6.5; x86_64; ; )
References: <50BB4266.3010408@gmail.com> <op.woow3weiodbuyo@darkness>
In-Reply-To: <op.woow3weiodbuyo@darkness>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1404815.zYq8DPN5Pi";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201212021546.18921.vapier@gentoo.org>
Subject: Re: [kbd] [ANNOUNCE] kbd-1.15.4 (stable)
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
X-List-Received-Date: Sun, 02 Dec 2012 20:46:26 -0000

--nextPart1404815.zYq8DPN5Pi
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sunday 02 December 2012 08:00:58 Dmitriy Perlow wrote:
> [   33s] rm -f es.gmo && /usr/bin/msgfmt -c --statistics -o es.gmo es.po

i wonder why gettext is being run at all.  looks like the tarball was creat=
ed=20
incorrectly -- it should have had the .gmo files in there.  seems like ther=
e=20
are ~ files too in the tarball.

is it just not being created with `make distcheck` ?
=2Dmike

--nextPart1404815.zYq8DPN5Pi
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAABAgAGBQJQu74aAAoJEEFjO5/oN/WBuq4P/3FDNwXh5uA+YdrSJZZGhoPU
QyhGLrZNqdUd2JXpA26Y0NpNKwLS9vdzHWVFpvxIcreaqcSnkucONf+iE30hBBUC
1w20kxE5CD9rEJIZt+t3meDyi8hEmWLcvOB8z1gPIyXGLNLaKvADxSQS934OW9zb
1HfN15BmZaITj04CXbCsfOsegaVrAulOyEQdWrTtLyO6tfxhq8FQ/pAmoKgdLo2m
GHhkG2wy7TFxK+Bvpv/yFKHzOT1ik1v2kclqH+PqhHPIDWRRTz3VS0a96tqzmneP
J4TOkxq2xA5Lkxy82lMdjxvpQ0xSJ6ndDjtmr5VXRYx2gFU9DLcBlT+uAK4hyOvZ
lqSJ6XohBbQ/PdXcez3Q+Xry7Ps1fAB7M316Fu40D218Ks2UQf2custWGM4HClOj
KAZhi6OX7bvmu+arglhrl059WXvt5m6YEGmI2+EaZQYiigPeBMhsJWwCMfGrrx9i
pgqW/vYnN0xuK2oDbgjKnQ8S/ON0kdLtOn9VO18zNjnbEnaioOlQmayq1ljM9cEt
cQsaSz/4s3gu1INGFQ4eSStZ+FqQ60JcNUfzwqqtcc58w4HLXR1u/RW1j7ox3ASV
y2xw5lM1RUkqjGchF3VubFMCNVsJ8TaIgvMXL6MF/R3PbXsSgd1nMIpfmqOQsGZ0
nQYzWz85HpxbICNE7KMH
=prK3
-----END PGP SIGNATURE-----

--nextPart1404815.zYq8DPN5Pi--

