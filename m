Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.6 required=5.0 tests=BAYES_00,FH_DATE_PAST_20XX
	autolearn=no version=3.2.5
Date: Fri, 1 Jan 2010 14:58:24 +0100
From: Michael Schutte <michi@uiae.at>
To: Roman Kyrylych <roman.kyrylych@gmail.com>,
	Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20100101135824.GA3258@graeme>
Mail-Followup-To: Roman Kyrylych <roman.kyrylych@gmail.com>,
	Linux console tools development discussion <kbd@lists.altlinux.org>
References: <577f15290912050408w2b277fe3l4bb30170fa0a188b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="ReaqsoxgOBHFXBhH"
Content-Disposition: inline
In-Reply-To: <577f15290912050408w2b277fe3l4bb30170fa0a188b@mail.gmail.com>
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
X-List-Received-Date: Fri, 01 Jan 2010 13:58:41 -0000


--ReaqsoxgOBHFXBhH
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Roman,

On Sat, Dec 05, 2009 at 02:08:38PM +0200, Roman Kyrylych wrote:
> Users who use 32-bit system on 64-bit kernel get this error when
> loading a keymap:
> sudo /bin/loadkeys -q -u us
> KDSKBDIACRUC: Invalid argument
>=20
> While only very few users use 32-bit system on 64-bit kernel (mostly deve=
lopers)
> it is valid setup and it would be nice to be able to use kbd.

This is a kernel issue (KDSKBDIACRUC is not in ioctl32()=E2=80=99s compatib=
ility
list).  I=E2=80=99m seeing about it.

Cheers,
--=20
Michael Schutte <michi@uiae.at>

--ReaqsoxgOBHFXBhH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQEcBAEBCAAGBQJLPf96AAoJEPPkEi8djCYawMwH/Amh+VnOXbdfv/PXAiJfxlRP
Gru2IDnEFbCj13HpFK+7PKo1P2kdydIT+SEnYl2BlD83RzNPujd9ep5+c1/57Omb
fBneKXIozZvNAKDbxgmCsXil+o2sgqW6sxGCFzL+fbnYYD2cnFTfLE8xOvABNvon
ZDdeMl4+dPUkMK7b9qpxBm7I4Ahg+4pUzD7nuT5kECBJYh1q4jwBL8WIGvvnYYWN
T3Y8A1cRiQh2ff16cU5wGRkb9u9Oq4I64WWhYngwozs3hn0SotY3N1Jaozpc3ttV
CmrDVjasjONEU3/rhPXtU9dYaiT59iSPNBur5ituZb9087rR1fwS1eqMme5/EP0=
=YevP
-----END PGP SIGNATURE-----

--ReaqsoxgOBHFXBhH--

