Return-Path: <audobra@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:subject:message-id:references:mime-version
 :content-disposition:in-reply-to;
 bh=KabOIp0vOZqpk60vYCD1hOjkaB+uzJF8hf6H2wD8kg0=;
 b=FQunfgBmiiA0oF/CKJQOKfLx1AmTJePKqosYtZsxCLLC+cQkKLY27xHi/PVewrSaQe
 bCH92WR0SjKJEZAX1/n0gzQJRIZ7dFim6MJ8c7I9gjaKTzMaqeKn6hhqSFuN8H3Urdot
 fdXYkOJB4w/Oi/M6tSn8tWLTcpO4HEn5tlI8l4U0QBU9IIA+rGzWZ3fb9l7SG1+1UOL1
 bVkacXsrONrCtcwuJkOe63CF1QIxrycZD/rVUJYE6ZVg8l4ewPUMovzPeQXGg2CQntNV
 uwAdOhv0/qB1fZDot/W523/kBY4HiDH1yqxPzHde9zIlG3ncpRaRBjewPUu4JhLAZeXR
 YgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=KabOIp0vOZqpk60vYCD1hOjkaB+uzJF8hf6H2wD8kg0=;
 b=t9X0s/s6on0yn84W0vUBIrHuivNIZ3Ffhblf0DHefsp23y6v4YCVuU9DvPdT2yb9ga
 2fryRdneH+UmEFSZ4JCkBrQgrpgwtVpm8p5DsKohG3MKOf9FW64y1+8H0XvIAJEs8KeZ
 pEWDh61SKmxhIjCh62dNUAwz5VCIF8sSh3Snx3FQ1fL3CF5gPjj9XdsMKK3pUEgyUhUi
 x9xFMp0UfznJwfJLPPIZJr/IQfLtYEk2Ld8bW3kRVjuuEzSlXNbSVdVPxorp6xmEq9t8
 0otAUbEv8+UKW4bK/RDZOU/Fs1taVWs8x5sND0lh8xbaoQaB/FiqUtl/Q7Nupi5CkAc9
 zqgA==
X-Gm-Message-State: AOAM531gX6Oz4sO/nULHyYtxzLW0grg2mvbdveUEcQuTocBYkWrkhud4
 Jx6e6jFvwE6/99ZpG9uvt/s61liyfxw=
X-Google-Smtp-Source: ABdhPJxszxqgIANEPM/0re/sT1A6577kuMb2PzMAKpHgYuovNrgeaSgXRSlVyCsDEOOCqWlkuyUISw==
X-Received: by 2002:a1c:1d49:: with SMTP id d70mr13667773wmd.49.1590851711662; 
 Sat, 30 May 2020 08:15:11 -0700 (PDT)
Date: Sat, 30 May 2020 17:15:08 +0200
From: "Daniel G." <audobra@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20200530151508.GA30525@i7>
References: <20200516162009.GA8332@i7>
 <20200528220642.GA11577@llamedos.localdomain>
 <20200530092708.GA27882@i7>
 <20200530101309.fzaxzwnknlxsmvce@comp-core-i7-2640m-0182e6>
 <20200530120947.GA29466@i7>
 <20200530124125.fcthljmihgk4hpnp@comp-core-i7-2640m-0182e6>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="17pEHd4RhPHOinZp"
Content-Disposition: inline
In-Reply-To: <20200530124125.fcthljmihgk4hpnp@comp-core-i7-2640m-0182e6>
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
X-List-Received-Date: Sat, 30 May 2020 15:15:14 -0000


--17pEHd4RhPHOinZp
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, May 30, 2020 at 02:41:25PM +0200, Alexey Gladkov wrote:
> On Sat, May 30, 2020 at 02:09:47PM +0200, Daniel G. wrote:
> > > > If you try to load de Spanish keymap with:
> > > > $ loadkeys es
> > > >=20
> > > > It takes you "somewhere" with a Spanish misconfigured map that show=
s the =F1
> > > > correctly, but with some issues with the acute accents, which appea=
r, for
> > > > example, as +a instead of a-acute. I have no idea of which "default=
" map
> > > > could it be.
> > > >=20
> > > > But if you put the absolute path to the map, the problem is fixed.
> > > > $ loadkeys /usr/share/keymaps/i386/qwerty/es.map.gz
> > >=20
> > > Do you have /usr/share/keymaps/i386/olpc/es.map.gz ?
> > > If yes, can you try the following?
> > >=20
> > > $ loadkeys /usr/share/keymaps/i386/olpc/es.map.gz
> >=20
> > I've tried it. And it loads the incorrect map, I mean, one showing +a i=
nstead
> > of a-cute.
>=20
> Just as I suspected.
>=20
> > I have just removed that map from the system, and 'loadkeys es' works
> > properly, loading a correct Spanish map. It seems we have found the
> > "culprit".
> >=20
> > As an immediate solution it is easy to remove /olpc/es.map.gz to make it
> > work as expected with 'loadkeys es'.
>=20
> or you could use:
>=20
> $ loadkeys qwerty/es

Undoubtedly, a much better solution.
>=20
> > But it could be interesting to know why the default path to the Spanish
> > keymap goes to /olpc instead of /qwerty.  I've tried to study the code =
of
> > loadkeys, but sorry, it is out of my range :-(.=20
>=20
> This is because loadkeys recursively searches for keymap in
> the /usr/share/keymaps/*/* subdirectories (on your system). Directory
> names are sorted alphabetically.
>=20
> keymaps/i386/azerty
> keymaps/i386/bepo
> keymaps/i386/carpalx
> keymaps/i386/colemak
> keymaps/i386/dvorak
> keymaps/i386/fgGIod
> keymaps/i386/neo
> keymaps/i386/olpc
> keymaps/i386/qwerty
> keymaps/i386/qwertz
>=20
> as you can see /olpc goes before /qwerty.

Thank you for the explanation.
>=20
> --=20
> Rgrds, legion
>=20



> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd


--=20
----------------
Daniel Guti=E9rrez

--17pEHd4RhPHOinZp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEAREIAB0WIQS1raMiU5bsr7a3y3S3Wzj35iygOAUCXtJ4dwAKCRC3Wzj35iyg
OGIaAP9o0zQVIETyvjYVwm5o9lYvvTzR/B/8M9MZNwwGgZ9r7wD9GkZTVVvztoGn
jCk0gSJvpD7SxuIg0cKkJqPTnYcFQF0=
=516k
-----END PGP SIGNATURE-----

--17pEHd4RhPHOinZp--

