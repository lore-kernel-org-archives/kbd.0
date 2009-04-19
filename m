Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Sun, 19 Apr 2009 18:50:46 +0200
From: Michael Schutte <michi@uiae.at>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20090419165046.GA17623@graeme>
Mail-Followup-To: Linux console tools development discussion
	<kbd@lists.altlinux.org>
References: <49E7B8B5.5000302@gmail.com> <49E887B1.7020301@gmail.com>
	<20090414174549.GA4174@graeme> <49E5021C.5040703@gmail.com>
	<20090415135344.GA3881@graeme> <49E676DE.70200@gmail.com>
	<20090416154504.GA8180@graeme> <49E7B8B5.5000302@gmail.com>
	<20090417200140.GA28229@graeme> <49EB4A7C.5080006@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="mP3DRpeJDSE+ciuQ"
Content-Disposition: inline
In-Reply-To: <49EB4A7C.5080006@gmail.com>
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
X-List-Received-Date: Sun, 19 Apr 2009 16:51:02 -0000


--mP3DRpeJDSE+ciuQ
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

On Sun, Apr 19, 2009 at 07:59:56PM +0400, Alexey Gladkov wrote:
> 18.04.2009 00:01, Michael Schutte wrote:
> > I=E2=80=99ll try to come up with an idea for what I am missing during t=
his
> > weekend.  If you have got any thoughts as to what is going wrong, I
> > would be glad to hear them.
>=20
>=20
> I asked my friend for help and I confirm that your patch works
> correctly for debian.
>=20
> Can you send me a url of your kernel package ?

I tested these:

	http://packages.debian.org/lenny/linux-image-2.6.26-2-686
	http://packages.ubuntu.com/intrepid/base/linux-image-2.6.27-11-generic
	http://packages.debian.org/sid/linux-image-2.6.29-1-686

I just checked the kernel patches for the last one: Only two of them
affect drivers/char, but they don=E2=80=99t seem interesting as far as our
problem is concerned.  What=E2=80=99s your distro/kernel?

Could this be an architectural issue?  I run only x86 machines here,
perhaps you use amd64 or something else entirely?  (Then again, your
User-Agent header tells me you also run on i686.)

Regards,
--=20
Michael Schutte <michi@uiae.at>

--mP3DRpeJDSE+ciuQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJJ61ZWAAoJEPPkEi8djCYa/7sH/jGuAhqGRITNIGzMmRDlCJpi
sEwkEvMDcxk1Nw3HYqFdYJrYse0tQ1wdK78+eFOBbv3M/tQAj9liPfxfrfaPLlOq
REuzk/8ApyUoEr4srkEob1eu5wn/q/ZqE6SJYi7pJKUHxHBXbG3A5NorthdlTXE/
08NmlFU4A5O+PzPyoddsy20rKcX47Q2TilaKZXHYxW+YBFFliZPkElbHxNi+SW1U
eEezbCpM+gpEOODKMrzFzfF1CfqcBpdHV8qgxEmizc+PA4RV5KAeibMC0gWL+WBR
luMA810/MI55zvTFtH1dIvDX3m7sJs7JS04llN31poaeoz8rknslBpituGMC1cU=
=+Xkk
-----END PGP SIGNATURE-----

--mP3DRpeJDSE+ciuQ--

