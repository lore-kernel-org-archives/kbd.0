Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <49344838.5060601@gmail.com>
Date: Mon, 01 Dec 2008 23:25:28 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081124 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <49306EB9.7030909@gmail.com>
In-Reply-To: <49306EB9.7030909@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: [kbd] [ANNOUNCE] kbd-1.15 (stable)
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
X-List-Received-Date: Mon, 01 Dec 2008 20:25:36 -0000

kbd 1.15-rc2 Release Notes
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D

The kbd-1.15 is available at

ftp://devel.altlinux.org/legion/kbd/

Fast links:

ftp://devel.altlinux.org/legion/kbd/kbd-stable.lsm
ftp://devel.altlinux.org/legion/kbd/kbd-stable.tar.gz

Feedback and bug reports, as always, are welcomed.

Changelog:
----------

o Build system:
  - Use automake.
  - Add --enable-strip configure option.
  - Propagates configure options (Charles Cl=D0=93=C2=A9ment)

o Programs:
  - Fix internationalization (Benno Schulenberg).
  - unicode_start: Without any arguments utility will only set unicode
mode.
  - analyze.l: Add warning for on U+xxxx keysym specifications >=3D 0xf00=
0.
  - analyze.l: Understand the CapsShift modifiers (Michael Schutte).
  - openvt: Document the -f switch (Michael Schutte).
  - openvt: Print an error message when calls to exec* functions fail.
  - loadkeys: dump binary keymap (Michel Stempin).
  - loadunimap should use UNIMAPDIR.

o Keymaps:
  - Add qwerty/cz.map keymap.
  - Recognize Ctrl-[ as Escape.
  - ruwin_*: Use qwerty-layout.inc.
  - Revert "include/*euro.map: Change 'currency' to 'euro' symbol".
  - be-latin1 keycode 7 assignment fix (Herton Ronaldo Krzesinski).

o Fonts:
  - iso07u-16.psfu: Update font (Lefteris Dimitroulakis)

o Unimaps:
  - Update 8859-7_to_uni.trans

--=20
Rgrds, legion



