Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.2 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
Organization: wh0rd.org
To: kbd@lists.altlinux.org
Date: Sat, 17 Nov 2012 13:17:08 -0500
User-Agent: KMail/1.13.7 (Linux/3.6.5; KDE/4.6.5; x86_64; ; )
References: <50A791CD.70001@gmail.com>
In-Reply-To: <50A791CD.70001@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1845966.Lf1GZ5TSeL";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201211171317.09393.vapier@gentoo.org>
Cc: Alexey Gladkov <gladkov.alexey@gmail.com>
Subject: Re: [kbd] 1.15.4 schedule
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
X-List-Received-Date: Sat, 17 Nov 2012 18:17:26 -0000

--nextPart1845966.Lf1GZ5TSeL
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit

On Saturday 17 November 2012 08:31:57 Alexey Gladkov wrote:
> I think it's time to make a new release and try new auto-convert
> feature and other serious changes.

the latest versions have caused problems with default names:
# loadkeys es
Loading /usr/share/keymaps/i386/olpc/es.map.gz
assuming iso-8859-1 diaeresis -> this message could be related

whereas older versions:
# loadkeys es
Loading /usr/share/keymaps/i386/qwerty/es.map.gz

we rename the maps in our builds to avoid this:
	cd data/keymaps/i386
	mv dvorak/no.map dvorak/no-dvorak.map
	mv fgGIod/trf.map fgGIod/trf-fgGIod.map
	mv olpc/es.map olpc/es-olpc.map
	mv olpc/pt.map olpc/pt-olpc.map
	mv qwerty/cz.map qwerty/cz-qwerty.map

fedora does the same thing
-mike

[1] https://bugs.gentoo.org/293228

--nextPart1845966.Lf1GZ5TSeL
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAABAgAGBQJQp9SlAAoJEEFjO5/oN/WB6I4P/0ZmlMzF0xPdpEiO+lEYMnlh
e8y9QY04wzm5iIeNPeZWHvCsOi5CDKbYxeNDnYOGF/Qa5BAMEOfnJeozZmdRdZDf
ALiW958/d5tHvBH07Cs8Et/NIw9Gesoo+kRixe6uCkLvUg6ymFIwbTDUMh5aGmho
SyCIwu/8+2FcsBaP+BJC2aMweBDKoUsvMOZnF2N641PGuwxaXk9DFpg+A7nIwdkt
E4lJqQZjKocJORAVEFkXXIMrgO34BeUkazF1w7dO5grApDj+ej5qGdLoRL6EGu33
2X2KrsVGa6KTL1T0Hv+CBmtXAgfuRXM+XQRhPRNdngBiz3NXIzk+4cds/OK+k7ly
fMiXDeHp2t/tyUxl86v2ANELacH2wKjdoVFzToAR1+LI+AeQVz4FJvEShHmbagoz
taNt+PJkU5dsnlayHtKkxSL+WbXva9uJ4MjfMVs4zguCkgJTaibDJGXdlN6DTxPP
AxABr4pQTLNerZt9hnGmaWUCJ1+ySQrwOzUmLg4RfUr15iqI804kUlHsOx8crv5J
y7U6Eyv8U8MGyWM9ImPsyLquOhjs20/NlQxTfUQ1isAGRN4SW1Q/t5BDynwfxgMr
tTHOXJuUT4AGNVwtcYJ+CFTMOn08TCpJIbMG30ed/9qT6VAZMEl83NUZztKmN6sr
njMKOqDl6yqPQxmrMeTW
=xk9D
-----END PGP SIGNATURE-----

--nextPart1845966.Lf1GZ5TSeL--

