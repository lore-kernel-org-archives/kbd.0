Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.6 required=5.0 tests=BAYES_00,FH_DATE_PAST_20XX
	autolearn=no version=3.2.5
Date: Fri, 1 Jan 2010 19:00:54 +0100
From: Michael Schutte <michi@uiae.at>
To: Roman Kyrylych <roman.kyrylych@gmail.com>,
	Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20100101180054.GB2878@graeme>
Mail-Followup-To: Roman Kyrylych <roman.kyrylych@gmail.com>,
	Linux console tools development discussion <kbd@lists.altlinux.org>
References: <577f15290912050408w2b277fe3l4bb30170fa0a188b@mail.gmail.com>
	<20100101135824.GA3258@graeme>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="vkogqOf2sHV7VnPd"
Content-Disposition: inline
In-Reply-To: <20100101135824.GA3258@graeme>
Jabber-ID: michi@uiae.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: Re: [kbd] Error on 32-bit system with 64-bit kernel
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
X-List-Received-Date: Fri, 01 Jan 2010 18:01:12 -0000


--vkogqOf2sHV7VnPd
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 01, 2010 at 02:58:24PM +0100, Michael Schutte wrote:
> On Sat, Dec 05, 2009 at 02:08:38PM +0200, Roman Kyrylych wrote:
> > Users who use 32-bit system on 64-bit kernel get this error when
> > loading a keymap:
> > sudo /bin/loadkeys -q -u us
> > KDSKBDIACRUC: Invalid argument
> >=20
> > While only very few users use 32-bit system on 64-bit kernel (mostly de=
velopers)
> > it is valid setup and it would be nice to be able to use kbd.
>=20
> This is a kernel issue (KDSKBDIACRUC is not in ioctl32()=E2=80=99s compat=
ibility
> list).  I=E2=80=99m seeing about it.

Try upgrading to 2.6.32; the problem is already fixed there.

Best regards,
--=20
Michael Schutte <michi@uiae.at>

--vkogqOf2sHV7VnPd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQEcBAEBCAAGBQJLPjhRAAoJEPPkEi8djCYaHfwH+wePpf8KYFMg7/FdJZrsr+AJ
u98r/ipmjgTAVq9fuuwHLEGp0ZVq8TE75CPyz6lXXkW7mzDY/TVmjx6V80SIfhUC
SbZB/nBikrTjQAjhR7zFV8AtrUnx5uaCQPbymZRJIi6AAAa60ohffeLHJTeJbzZz
BZc/7vBqCCMNyYhhNqGOIA/dCBIg9cAdsmwDOfLlEb514PiMf/EQTWQfwnX4eU8y
/X09Ey5RHGrdCxwwZIMaZlsvaJ5no6gftFLAnxMgHS2MPgA5GBv90jb3CgcWWm4O
Sb1FJJE8++9UMitdFOB9vx06aScsEkskWHWxnMs/Q607SrNldZhv6iHqIZAH0Dg=
=rWqm
-----END PGP SIGNATURE-----

--vkogqOf2sHV7VnPd--

