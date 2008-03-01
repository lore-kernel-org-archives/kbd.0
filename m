Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.2 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Date: Sat, 1 Mar 2008 00:20:43 +0000
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20080301002043.GA13732@deepthought>
References: <577f15290802280303g617ebe1dm7f0c1c97260a59e1@mail.gmail.com>
	<47C7559C.7000601@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <47C7559C.7000601@gmail.com>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
Cc: Roman Kyrylych <roman.kyrylych@gmail.com>
Subject: Re: [kbd] kbd package
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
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
X-List-Received-Date: Sat, 01 Mar 2008 00:20:48 -0000

On Fri, Feb 29, 2008 at 03:45:16AM +0300, Alexey Gladkov wrote:
> Roman Kyrylych wrote:
> > Hi!
> >=20
> > I'm a developer of Arch Linux (known as Romashka)
> > and I have question/requests. :-)
> >=20
> > 1) one Czech user claims that cz.map.gz should be moved to qwertz dir=
ectory
> > http://bugs.archlinux.org/task/9619
> > (but I'm not sure that's a valid claim).
>=20
> 2kbd.list: Can anyone help me to confirm this bug ?
>=20
 I assume the correct location for the map is supposed to be
determined by the key 'family' (azerty,qwerty,qwertz...) - in this
case (looking at the old 1.14.1wip) -
ken@bluesbreaker ~ $grep 'keycode *21 '=20
kbd-1.14.1wip/data/keymaps/i386/qwert?/cz*
 tells us (chopped at right to avoid excessively long lines)
kbd-1.14.1wip/data/keymaps/i386/qwerty/cz-cp1250.map:keycode 21 =3D y
kbd-1.14.1wip/data/keymaps/i386/qwerty/cz-lat2.map:keycode 21 =3D y
kbd-1.14.1wip/data/keymaps/i386/qwerty/cz-lat2-prog.map:keycode 21 =3D y
kbd-1.14.1wip/data/keymaps/i386/qwerty/cz.map:keycode  21 =3D +z	Z=20
kbd-1.14.1wip/data/keymaps/i386/qwertz/cz-us-qwertz.map:keycode 21 =3D z =
Z y Y

 From this, I assume that the Czech republic has people using qwertz
and qwerty keyboards.  Alternatively, perhaps somebody with an
American keyboard needed to type czech on it and contributed a
layout.  The choice of which map to use (and whether qwerty or qwertz)
is probably best left to the distro (and then modified by the
individual user to suit his or her needs), but logic suggests cz.map
belongs in the qwertz directory.

 Now, can _I_ ask something, please ?  What is your policy for
accepting keymaps ?  I can remember several years ago I had to
modify a map to get something suitable for my "british" ibook (G3),
and there was a stony silence when I tried to feed it back.  FWIW,
it no longer worked when I had to get a G4 ibook, so it's not a
long-term loss, I'm just curious.

=C4=B8en
--=20
das eine Mal als Trag=C3=B6die, das andere Mal als Farce

