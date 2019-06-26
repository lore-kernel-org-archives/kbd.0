Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Wed, 26 Jun 2019 12:34:20 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20190626103420.GF10968@localhost.localdomain>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
 protocol="application/pgp-signature"; boundary="fXStkuK2IQBfcDe+"
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.0.90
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
X-List-Received-Date: Wed, 26 Jun 2019 10:34:24 -0000


--fXStkuK2IQBfcDe+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Greetings!

Since accumulated a lot of important changes I am planning a new stable
release. I decided to change the release versioning rules. I will bump the
major and minor version number for each stable release. The patch version
will change for beta and pre-releases.

To summarize, the next stable release will be 2.1.0 while 2.0.9x is
a pre-releases.

Feedback and bug reports, as always, are welcomed.

ChangeLog:

Alexey Gladkov (45):
      Add libfindfile
      libfindfile: Fix build warnings
      Add includes to fix build
      Rename libfindfile -> src/libkbdfile
      Update docs and add info how to contribute
      Fix keymaps compression
      dvorak-programmer keymap key error
      Merge COPYING and CREDITS, add LICENSE
      Remove garbage
      Add code coverage
      Move common code to separate internal library
      Rewrite libkbdfile library
      Fix memory leak
      vlock: Fix build warnings
      Fix build warnings (part 1)
      Fix build warnings (part 2)
      Update travis file
      Fix build warnings (part 3)
      Revert "Fix memory leaks"
      Fix build error
      Add help and version options
      Add help and version options
      Add Arabic layout from Debian
      openvt: initialize variable to make a static analyzer happy
      kbdrate: Add help and long options
      kbdrate: Add option to print current values
      kbdrate: Do not define useless function
      Update kbdrate.8 manpage
      kbdinfo: Add long options and manpage
      setvtrgb: Add long options and --console option
      Rewrite autogen.sh and update autotools stuff
      Refactor tests and remove dependency on libcheck
      libkbdfile: Check pathname variable size when it is filled
      setmetamode: Add long options and update manpage
      Move attributes to headers
      Update Travis CI
      Add verbosity for charset generation
      Use EX_USAGE exit code for bad usage
      libkeymap: Fix build warnings
      openvt: Check vtname variable size when it is filled
      libkbdfile: free namelist
      Initialize the kbdfile context internally if necessary
      Update Doxyfile and add some documentation
      Update po
      v2.0.90

Andreas Henriksson (1):
      setmetamode: use unsigned int type for KDGKBMETA / KDSKBMETA

Balint Reczey (1):
      kbd_mode: Add -f option and deny dangerous mode switches without it

Ben Blain (1):
      Add dvorak-ukp.map

Eric S. Raymond (2):
      Problems with codepage.1
      Problems with loadkeys.1

Erlend Pedersen (1):
      Renamed dvorak/no keymap to avoid shadowing qwerty/no.

Fredrik Noring (5):
      Add Apple USB keyboard model A1048 with keypad, plastic, Swedish
      Add Apple USB keyboard model A1243 with keypad, aluminium, Swedish
      Add Apple USB keyboard model A1243, Swedish, reverse function keys
      Add Apple USB keyboard/trackpad (ISO), Swedish
      Add Apple USB keyboard/trackpad (ISO), Swedish, reverse function keys

Garry Filakhtov (1):
      configure.ac: Fix logic of vlock configure switch

Hagbard Celine (1):
      Please accept this patch to make Norwegian kb-layout actually match t=
he markings on most Norwegian keyboards.

Leonard Lausen (1):
      Add neo layout and neo.map

Mateusz Piotrowski (1):
      Fix a typo in the openvt help message

Oleg Bulatov (1):
      Check existance of map before dumping it

Petter Thorsen (1):
      Create mac-no-latin1.map keymap

Vitezslav Crhonek (3):
      Fix infinite loop of vlock if locked VC is closed
      Fix memory leaks
      Fix typo in man loadkeys

Zt (1):
      Add sr-latin keymap

--=20
Rgrds, legion


--fXStkuK2IQBfcDe+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIcBAEBAgAGBQJdE0osAAoJEKRaulRM/9Q0c+gQAImqA1KIBipREcvlSsKfKZKM
YQzidA3OajeBFjMS59ApAY0xQ/0wed3XQlSId57yokVetVo5INTApzURvpcmx95T
VL3Mv9/ZDFJlY69FQUsbvyyMjfn03SIZKQHkwnzRY3DrII3VHgUU3OuqVw1/y5cP
N47EKJBB8hmZ/k8ezhyep0KPk1R/JD4ylQCqniYTWaObVvhcjdrgG8OG6q3iRAcN
SnNqtJVnBotzE5pdxZb42UNDk8c6FXn/JF0h83incs1ZLG7w+BV6+/Eixa2XCQsQ
JzerKV+iZcKytuSHHmoGPUgWUdypr9Qdzdxq6NQYo5NikVMP8UkPcduOgGaTOkj7
58pSyh/i7Awo0G2N4GmchNxNAbnaImH2HxKcJZ5sF8FskuCxrHi0aMohcaRcyv1Q
vaYEJMrrFf2sRTbG3vnHE1R2ZPj4wwdUjssC5EVHTi8jtrEDMOgpKSOOImGRPfpt
zuVAxFYfhas916psJtiTN8oT1Gwt3f4tw6TSEBG5QC+eoKp0xdxI374Z1HO2+gnb
ARoSR6io/5Y6ZnLofb1VCKvDfTp35bBRrIwnHz8jtbb9pm2KAFS2xOSgdEX3d9Gl
VvIv31w5vqeBEkxMDLcXJT8GrRKm4ZEKc6zpULvyZ7fJioS0ONgczvuDi1VtYHb1
evNdWbQWibehysegyVlo
=8QRx
-----END PGP SIGNATURE-----

--fXStkuK2IQBfcDe+--

