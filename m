Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Thu, 30 Jul 2009 14:36:05 +0200
From: Michael Schutte <michi@uiae.at>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20090730123605.GA15142@amilo.homenet>
Mail-Followup-To: Linux console tools development discussion
	<kbd@lists.altlinux.org>
References: <1248436538-21478-1-git-send-email-michi@uiae.at>
	<4A6F7E7E.30207@gmail.com> <20090729075544.GA3610@amilo.homenet>
	<4A7183AE.3000402@gmail.com> <20090730113932.GA22357@amilo.homenet>
	<4A718F6C.2060409@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="PNTmBPCT7hxwcZjr"
Content-Disposition: inline
In-Reply-To: <4A718F6C.2060409@gmail.com>
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: Re: [kbd] [PATCH] Enable UNUMBERs in compose definitions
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
X-List-Received-Date: Thu, 30 Jul 2009 12:36:40 -0000


--PNTmBPCT7hxwcZjr
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Jul 30, 2009 at 04:17:48PM +0400, Alexey Gladkov wrote:
> On 30.07.2009 15:39, Michael Schutte wrote:
> > Since 18eadfe=E2=80=A6, loadkeys supports the composition of two Unicod=
e keysyms
> > to another Unicode keysym.  Whereas the resulting char could already be
> > specified as U+=E2=80=A6, diacr and base had to be given as 8-bit chara=
cters,
> > which is ugly with today=E2=80=99s Unicode support.  Since it isn=E2=80=
=99t realistic to
> > make keymaps capable of UTF-8, I was asked by a Debian developer to at
> > least make it possible to specify Unicode codepoints.  rvalue is
> > unsuitable at this point (because it does some trickery with KT_LATIN
> > vs. KT_LETTER which is not applicable here), I decided to add this to a
> > new expression just for compose.
> =09
> Now everything is clear. If you do not mind, I will add this
> description in the comment.

Please go ahead! :-)

--=20
Michael Schutte <michi@uiae.at>

--PNTmBPCT7hxwcZjr
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJKcZOwAAoJEPPkEi8djCYavGEH/Ryf/+sMDhaRu3lN8stCKGnU
SyDWvanTxpFmiYkBluaiADzpBHvU+WnTSaw5fq9yOAg4uM39lqu4ik4m5dMOAF8v
hnZf8xFv6AU1UX0gt6Bhk4vBK8FMGoUP3b0WZHf42v/nTvE7IGo07G7WAtD9IAAG
vKnOf4eQcg7Rsyy7iwYXJ5UJtPKtU2/abUGQaaoOqNg6FRFu9LS/K56wO7x4X5YH
dSvHEUcTJ0uVzmM27SPhXxj9msXLh+ok8m4Czn9FXez1tEa+uyIa9SUb7ptDEvUn
mbt0YOw72ADoanxzT5vByvUN/othtN2evVRweSNH8fLp3yn5i+poPof3/rSQUPc=
=JA8/
-----END PGP SIGNATURE-----

--PNTmBPCT7hxwcZjr--

