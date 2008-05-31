Return-Path: <m.schutte.jr@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:received:date:from:to:subject:message-id:mail-followup-to:mime-version:content-type:content-disposition:jabber-id:user-agent;
	bh=wYc2V9N6GYt6NnI6SxKc2YBpRDdzoCZnAnnxgiRMev8=;
	b=JRrUXo6u+Vj6eXdsrUMBSyvJA/Z2QgYpJ00tpfqYXJ/rStH41HRBIF7ONMbSGJBXrAM+LLzKD4fZ0xOHN1XVVJwE6Oz84AX2k9QhbsRDjvweli2q/A96feA/eNimvd5pq95P+O71oeUKW9hMR4S+zSy6VptmFOQPuptukOdIKF4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:mail-followup-to:mime-version:content-type:content-disposition:jabber-id:user-agent;
	b=mFt8txmpgCuo34DZiTQuYfx5fEbtAuDhGz29ef8P3dUJkLUIibhsxsE7gFO9f6QKWZQp8m+epV6Ekw2ayH96Hk4CzhQS0Hj05ZkL06KcUoAfxSiZRr5v7qXqlAH+5W3V3+4kWHDNZNeR4TWhx5As/x6kwl84sP1seoF3M7R/r/A=
Date: Sat, 31 May 2008 09:31:15 +0200
From: Michael Schutte <m.schutte.jr@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20080531073115.GB3877@debian.homenet>
Mail-Followup-To: kbd@lists.altlinux.org
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="1LKvkjL3sHcu1TtY"
Content-Disposition: inline
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: [kbd] unicode_start should not call setfont
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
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
X-List-Received-Date: Sat, 31 May 2008 07:31:24 -0000


--1LKvkjL3sHcu1TtY
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

I think that unicode_start should not mess with the user=E2=80=99s console =
font.
It should only put the console into Unicode mode and be done with it.
The problem with the current approach is that the default Unicode fonts
considered by the script are often not what the user wants to see.
Every font should be fine to display enough characters to be readable,
anyway, and users who need a larger subset of Unicode characters can run
setfont manually.  It would also make sense because unicode_stop never
changes font.

The obvious counter-argument is backwards compatibility, but then, most
users will not call unicode_start themselves but leave it to their
distribution=E2=80=99s init scripts.  What do you think?

--=20
Michael Schutte <m.schutte.jr@gmail.com>

--1LKvkjL3sHcu1TtY
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQEVAwUBSED+w/PkEi8djCYaAQIyqgf/VueWJ5Wvi5mPtMXKQLl85Erf5FdT+XjI
R73vpX26sNN5VgOwowHeLxas+RPc5lcY22a/fExv5zZ3P5fp83BzvAhQty6kPIbl
xbEyozPs3C5f/mic1Gs1x77nT/gYD/jbJVbUI5VlEU/aWUm1X0v1c/hIOTwpwI46
xkQrqKWgTShTguk5VU5R4n/IoYjRumHsolMH/1SSym70IyCqAmA+6rP14c7L8hiC
kllsf3lR5uZ5BBb9Jk4wmAn1yJYj8JId9JkXvxNLs6uGItVcg8DDsp6WBSomUROB
YExPuyri0txwcrWEU4wH4kRJw88vNZBiyMDbQhR6z8NBYRNWxpn8YQ==
=dXzw
-----END PGP SIGNATURE-----

--1LKvkjL3sHcu1TtY--

