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
 bh=sI+b9eD0C94eqEs2oBeAZgmzToE9hIpqLaA3pO2CvzE=;
 b=PvpWe6yHpINCrprFdhYO3Zozf+c/+b2iXm0EnSVl8yieNrodgs9X6B2yhNlJsUg4//
 dtctYbEb2X5B5+VizCREFlyDQBVi1pfoHvv2mlk8Kg0ZM0LKmh4Es4veSR1STrTuhFGa
 dwJ8iEFMz3XMT6o4RfgHD0FofEnMZUHDFdpPLUC676wiz31INJmQ1WbQY8j20x2sfd3l
 qwsKHxxbNkT3oxl20D61cK5wpL/GkWMcnxnr8ASxUIZuDMRfh6Wo5oi2ZwjT0rGRKN3o
 K4rr3HaQT8TpCN+7lY2UFhaZgdgHpzqu3uhJIXX4IfJsr5cNVfvVVjmtz1ngMmDtnYNB
 8v5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=sI+b9eD0C94eqEs2oBeAZgmzToE9hIpqLaA3pO2CvzE=;
 b=gUDsj0CiXOSVi46mTPboXVZfsgdSKQ8X8lZ1EDdhbIq7smNGVebh9ODnr8MqhfUpld
 0G3wt63Ikju3kBVlGX30ld91pczXnKry8VcjrliRz/M2ct5WDV+auVDr0tNmVouhNcjP
 9gVlbo2cknD0WpD1q49swL9XPWEll0ZamSxOGrsT5mVKIsLoq47nrFO3jXMLxvKfPeCD
 Ox88l6FLNoLeHMjmyleTLW7eCFLzAZfGQY7jpZB2Xupr+GGCIo79A1M+UnIiobey3J3y
 Ll3DXZLcxaogVsjfj2iFdTgSvzsW2dHO7S5Q4etEiKcd6skkmev6ek2Ol4bwkjcdyyaU
 s+gg==
X-Gm-Message-State: AOAM532VntpKTMbX2FNuG5kvlfWOYLsBGiCoB3470Ztqy4c+TlFxQP+Q
 ypp5nPC/3QFvH6UTcT2JQTuCdMlt1/U=
X-Google-Smtp-Source: ABdhPJzOV8wNPTh135fajhoHNB5Ws27angKMoFCy3YVYFUGCRVmp227izVJZS/FeeQlQ6Aq8//pRZA==
X-Received: by 2002:adf:8b55:: with SMTP id v21mr13841826wra.187.1590840589887; 
 Sat, 30 May 2020 05:09:49 -0700 (PDT)
Date: Sat, 30 May 2020 14:09:47 +0200
From: "Daniel G." <audobra@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20200530120947.GA29466@i7>
References: <20200516162009.GA8332@i7>
 <20200528220642.GA11577@llamedos.localdomain>
 <20200530092708.GA27882@i7>
 <20200530101309.fzaxzwnknlxsmvce@comp-core-i7-2640m-0182e6>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="+QahgC5+KEYLbs62"
Content-Disposition: inline
In-Reply-To: <20200530101309.fzaxzwnknlxsmvce@comp-core-i7-2640m-0182e6>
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
X-List-Received-Date: Sat, 30 May 2020 12:09:52 -0000


--+QahgC5+KEYLbs62
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, May 30, 2020 at 12:13:09PM +0200, Alexey Gladkov wrote:
> On Sat, May 30, 2020 at 11:27:08AM +0200, Daniel G. wrote:
> > Hi:
> > Sorry for top posting, but after after considering and trying your answ=
ers
> > I've found out that the issue is more related with this.
> >=20
> > If you try to load de Spanish keymap with:
> > $ loadkeys es
> >=20
> > It takes you "somewhere" with a Spanish misconfigured map that shows th=
e =F1
> > correctly, but with some issues with the acute accents, which appear, f=
or
> > example, as +a instead of a-acute. I have no idea of which "default" map
> > could it be.
> >=20
> > But if you put the absolute path to the map, the problem is fixed.
> > $ loadkeys /usr/share/keymaps/i386/qwerty/es.map.gz
>=20
> Do you have /usr/share/keymaps/i386/olpc/es.map.gz ?
> If yes, can you try the following?
>=20
> $ loadkeys /usr/share/keymaps/i386/olpc/es.map.gz

I've tried it. And it loads the incorrect map, I mean, one showing +a inste=
ad
of a-cute.

I have just removed that map from the system, and 'loadkeys es' works
properly, loading a correct Spanish map. It seems we have found the
"culprit".

As an immediate solution it is easy to remove /olpc/es.map.gz to make it
work as expected with 'loadkeys es'.

But it could be interesting to know why the default path to the Spanish
keymap goes to /olpc instead of /qwerty.  I've tried to study the code of
loadkeys, but sorry, it is out of my range :-(.=20

>=20
> > I can't tell if it happens with other keymaps, because its hard to guess
> > with only an Spanish keyboard.
> >=20
> > Although it can be a solution, I'm interested in understanding what can=
 be
> > the problem. Maybe a cross-compilation problem?
> >=20
> > Thank you!
>=20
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

--+QahgC5+KEYLbs62
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEAREIAB0WIQS1raMiU5bsr7a3y3S3Wzj35iygOAUCXtJNBgAKCRC3Wzj35iyg
OJtbAP0Umd1oN0qD6OvJiDNQw7n2ItwJqgzlELa+2DrXpC9sIQD/RB3pGhJZ/5M1
4oBVFJTq99yzQvfApwnHYn0Xn7yIw84=
=f/Mj
-----END PGP SIGNATURE-----

--+QahgC5+KEYLbs62--

