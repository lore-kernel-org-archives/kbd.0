Return-Path: <sgorava@artixlinux.org>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,RP_MATCHES_RCVD
 autolearn=ham autolearn_force=no version=3.4.1
From: Juraj Oravec <sgorava@artixlinux.org>
To: kbd@lists.altlinux.org
Date: Tue, 21 Jul 2020 23:34:42 +0200
Message-ID: <1909938.sMbdTEIChi@void>
Organization: Artix Linux
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1688537.H5dkuC5tmK";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-Mailman-Approved-At: Sat, 01 Aug 2020 18:31:16 +0300
Cc: nsklaus <nsklaus@yandex.com>
Subject: [kbd] Missing macbook keymaps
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
X-List-Received-Date: Wed, 22 Jul 2020 02:22:10 -0000

--nextPart1688537.H5dkuC5tmK
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

Hello,

One of our users reported that some keymaps for his/her macbook are 
missing, which s/he was able to find in Debian.

The keymaps:
- mac-macbook-de
- mac-macbook-fr

>From our reporter:
> These keymaps are around 99% correct (they have only one key that is
> inverted, that is the "#@" key that is inverted with the "<>" key)
> it's a very little problem.
> Many macbook share the same keyboard model as me.

Probably also add/create english version if it is not some default one.

These keymaps are available in package "console-data"[1] in Debian.

Environment:
HW: MacBookPro12,1 early 2015 model, the 13" intel iris 6100 gpu only.
OS: Artixlinux (Archlinux with simple init systems)

If there is some missing information I included the original reporter in 
CC.

Best regards,
Juraj Oravec

Links:
[1] - https://packages.debian.org/unstable/console-data
--nextPart1688537.H5dkuC5tmK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQEzBAABCAAdFiEEBpkKNmNaWzNqbtkgHp511zFwd3EFAl8XX3IACgkQHp511zFw
d3GzPggAveErnX15nBAgzBkpBGe+/Mn1uooEkYng5ReJvawlySI0WlA56tZm6mTe
OjE/yBZP7eKri9pXo557Umh92URB8Ny/GFkTQojFB8z/MJwma2EzBjEwQpoUr9vt
KW+Lz0NEeHKPpgcn2Votf/ZTHSi+MBB8RJMPPZyhCA5er61+ORcMGAm70Sr2N3Sn
9jtUKkkoHVX7qjLioZEHmt46sbcOv5YiFVRiygnsT9iqs9rnWKX+KiOskuzxKe77
nIDV31R56UM3YdceRb77NRNyT18D9BSbDeHA1VZIoqRF2QHQPQWjyWgZwUxYvoFn
xbLw1MHqwCM87dFs/1sVli/+jXPpQg==
=AHWw
-----END PGP SIGNATURE-----

--nextPart1688537.H5dkuC5tmK--




