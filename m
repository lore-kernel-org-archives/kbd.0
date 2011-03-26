Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.5 required=5.0 tests=BAYES_00,DNS_FROM_OPENWHOIS
	autolearn=no version=3.2.5
Date: Sat, 26 Mar 2011 18:33:40 +0100
From: Michael Schutte <michi@uiae.at>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20110326173340.GA8668@graeme>
Mail-Followup-To: Linux console tools development discussion
	<kbd@lists.altlinux.org>
References: <20110321214236.GA13370@graeme> <4D8C9693.9040006@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="DocE+STaALJfprDB"
Content-Disposition: inline
In-Reply-To: <4D8C9693.9040006@gmail.com>
Jabber-ID: michi@uiae.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: Re: [kbd] New vt_mode tool for kbd?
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
X-List-Received-Date: Sat, 26 Mar 2011 17:33:59 -0000


--DocE+STaALJfprDB
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Mar 25, 2011 at 04:20:19PM +0300, Alexey Gladkov wrote:
> 22.03.2011 00:42, Michael Schutte wrote:
> > The console-setup package in Debian needs a way to check for the
> > text/graphics mode of the active VT (from a shell script).  This can be
> > done with =E2=80=9Csetfont -v -o /dev/null=E2=80=9D, for example, but t=
hat isn=E2=80=99t very
> > elegant.  Julien Cristau has proposed a small utility (which I=E2=80=99=
m calling
> > =E2=80=9Cvt_mode=E2=80=9D for now) to report this information in a cano=
nical fashion.
>=20
> May be something like this (see attachment) ?
>=20
> I thing this utility is more script-friendly and more extensible.

That=E2=80=99s much better, of course!

Cheers,
--=20
Michael Schutte                   | michi@{uiae.at,debian.org}
Innsbruck, Austria                | happily accepting encrypted mail
OpenPGP: 0x16fb 517b a866 c3f6 8f11 1485 f3e4 122f 1D8C 261A

--DocE+STaALJfprDB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iQEcBAEBCAAGBQJNjiNtAAoJEPPkEi8djCYaNwQH/iQB8FIQyGuDvJ/zmIpFNz/T
PjKtJ4Hj33sW38SZtTOv8ukq+BwnMogWaCmwN/m22sVOAuzJOMn6A9rigObY0PeA
AzrQy/sULe0DZ2pd5NE5yTqiV+Th1ar/Kytdj24blyer/cMZWOQMxY7UuKz459N3
Vfzp32KtPrgmwPE+jRtD5zvj/7QuiVB+OVx1tiQJaP66u+bk2jJNafbSzpkaZwb4
hnH8B2w1aTkD357RUatj5VEXCFh4RK2oA1kgwfiOJVJrZZLkbFaLeTZ63hGWu0jQ
6y5c2CEzgWgPN0izRlLouOe5/GPQtVZEH1zYKcTp5RCXfo9Ev5Zqy7e+f4iq79c=
=tYy+
-----END PGP SIGNATURE-----

--DocE+STaALJfprDB--

