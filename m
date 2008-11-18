Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <4922DF0D.3090004@gmail.com>
Date: Tue, 18 Nov 2008 18:28:13 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.14) Gecko/20080717 Thunderbird/2.0.0.14 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
Subject: [kbd] 1.15 schedule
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
X-List-Received-Date: Tue, 18 Nov 2008 15:28:18 -0000

Greetings!

1.15 schedule:

    19 Nov 2008: 1.15-rc1
    26 Nov 2008: 1.15-rc2   (strings freeze, po/*.po > TP.org)
    01 Dec 2008: 1.15

Git repository:

http://git.altlinux.org/people/legion/packages/kbd.git

Here is a list of changes which are proposed for 1.15 :

Alexey Gladkov (14):
      Add qwerty/cz.map keymap
      Recognize Ctrl-[ as Escape
      Add --enable-strip configure option
      loadunimap should use UNIMAPDIR
      Use automake
      Process a return code of 'write' function
      Revert "include/*euro.map: Change 'currency' to 'euro' symbol"
      loadkeys.c: Regenerate source
      unicode_start: Without any arguments utility will only set unicode =
mode
      [keymaps] Cleanup of formatting
      [keymaps] ruwin_*: Use qwerty-layout.inc
      [consoletrans] Update 8859-7_to_uni.trans
      analyze.l: Add warning for on U+xxxx keysym specifications >=3D 0xf=
000
      po/cat-id-tbl.c: Update messages

Benno Schulenberg (1):
      Fix internationalization

Charles Cl=C3=A9ment (1):
      Propagates configure options

Herton Ronaldo Krzesinski (1):
      be-latin1 keycode 7 assignment fix

Lefteris Dimitroulakis (1):
      iso07u-16.psfu: Update font

Michael Schutte (3):
      Understand the CapsShift modifiers
      openvt: Document the -f switch
      Print an error message when calls to exec* functions fail

Michel Stempin (1):
      loadkeys: dump binary keymap

--=20
Rgrds, legion


