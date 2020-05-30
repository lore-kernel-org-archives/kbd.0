Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Sat, 30 May 2020 12:13:09 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20200530101309.fzaxzwnknlxsmvce@comp-core-i7-2640m-0182e6>
References: <20200516162009.GA8332@i7>
 <20200528220642.GA11577@llamedos.localdomain>
 <20200530092708.GA27882@i7>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="4hsff5bjheptgdc4"
Content-Disposition: inline
In-Reply-To: <20200530092708.GA27882@i7>
Subject: Re: [kbd] Plus instead acute accent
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
X-List-Received-Date: Sat, 30 May 2020 10:13:15 -0000


--4hsff5bjheptgdc4
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, May 30, 2020 at 11:27:08AM +0200, Daniel G. wrote:
> Hi:
> Sorry for top posting, but after after considering and trying your answers
> I've found out that the issue is more related with this.
>=20
> If you try to load de Spanish keymap with:
> $ loadkeys es
>=20
> It takes you "somewhere" with a Spanish misconfigured map that shows the =
=F1
> correctly, but with some issues with the acute accents, which appear, for
> example, as +a instead of a-acute. I have no idea of which "default" map
> could it be.
>=20
> But if you put the absolute path to the map, the problem is fixed.
> $ loadkeys /usr/share/keymaps/i386/qwerty/es.map.gz

Do you have /usr/share/keymaps/i386/olpc/es.map.gz ?
If yes, can you try the following?

$ loadkeys /usr/share/keymaps/i386/olpc/es.map.gz

> I can't tell if it happens with other keymaps, because its hard to guess
> with only an Spanish keyboard.
>=20
> Although it can be a solution, I'm interested in understanding what can be
> the problem. Maybe a cross-compilation problem?
>=20
> Thank you!


--=20
Rgrds, legion


--4hsff5bjheptgdc4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEfyo9BymBSaB5PJpOpFq6VEz/1DQFAl7SMbQACgkQpFq6VEz/
1DQR2Q//V/KbUznUpkhgarZobnmV39vqeT+5wqlmHJM5LTlYIOHclPFCyAKKelel
D5Xt9HRCDkVSGig4uousotSVJD88NIgztRVtAVhAb9TskNZaWbEqbHNRrp3ljMMP
shmEp2GkHxOu9vWIznyjkJyaJKQdghjRc7nPamDoU/UnxjJw7VXM+Y6rIX3GEc+R
2P2vNEnpO0QMJVgpXJf6wzzukE+rNCUbBVkDvETN/yuHoQNHI68x92JrRZesvO90
KUbGckR8QsT596MsfUKyvWzdPfQ2vnCOgkVFIrTgqO5QacxTuy2yjSCImAVZbV3g
zD8Ql83r4VTPHenB8MWJodfYWuDnE5f/Y3ufRhbXI0Lt645Sk6lU9kTgkKbY6sbZ
dL84z6wdPIfLKmi2iIfqC0rB9fDsu+antqbnnz/YpMMDCcA5C38Mc1irjlreCwG1
Av+K33XF/ukmu2nN0AyAXb+AM5gdufl59ehuHa3IAtlWmhP1uGb89L4+ZL+yDZVj
WPzLBkW1J4+21cFvQgYDWBjTfw3B4aOqrT0PnWnrPIu3NG95FuHIjtD9hNaTTJYh
tVvoLlxcMa9fCWuu9lVr5oKSFuFlgp2PznxI4gu3dL3mPT8dc407Ows4u9lgCEoD
Ozn8t94PSyMI36ZtSCHIqWI3efqgCfKsuajoBeGYJgeBjnmaBcA=
=qy0q
-----END PGP SIGNATURE-----

--4hsff5bjheptgdc4--

