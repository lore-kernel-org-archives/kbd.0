Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <4AA8071D.3050105@gmail.com>
Date: Wed, 09 Sep 2009 23:50:53 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: kbd <kbd@lists.altlinux.org>
X-Enigmail-Version: 0.97a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [kbd] 1.15.1 schedule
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
X-List-Received-Date: Wed, 09 Sep 2009 19:55:23 -0000

Greetings!

I think it's time to make a new release and try new auto-convert
feature and other serious changes.

1.15.1 schedule:

    12 Sep 2009: 1.15.1-rc1
    18 Sep 2009: 1.15.1-rc2 (strings freeze, po/*.po > TP.org)
    24 Sep 2009: 1.15.1

Git repository:

http://git.altlinux.org/people/legion/packages/kbd.git

Here is a list of changes which are proposed for 1.15.1 :

Alexey Gladkov (18):
      Remove kbio.h include
      [keymaps] Use -n option for gzip command
      [BUILD] Fix build warnings
      Fix format error
      Update analyze.c
      Update .gitignore
      [keymaps] bg_pho-utf8 keycode 38 assignment fix
      [consolefonts] Add U+2010, U+2012, U+2013, U+2018, U+2019,
      U+2212 to the embedded character table
      loadkeys: Document -q option
      Regenerate loadkeys.c
      [keymaps] Add Kirghiz keymap
      Rename kir_alt_sh-UTF-8.map -> ky_alt_sh-UTF-8.map
      [BUILD] klibc port
      [keymaps] Add keymap for Colemak
      [keymaps] Add keymap for German Intel based Macs
      [keymaps] Add UK keymap for the Sun Type-6 keyboard
      [keymaps] Add French keymap Dvorak
      [BUILD] Fix problems at cross-compiling

Herton Ronaldo Krzesinski (1):
      Fix errors when building with -Werror=format-security gcc option

Michael Schutte (16):
      kbd_mode(1): Document the -C option
      loadkeys: Auto-convert “traditional”/Unicode keysyms
      Fix two problems with the keymap auto-conversion patch
      Support bidirectional conversion of keysyms
      Support Unicode compose tables
      Regenerate analyze.c and loadkeys.c
      Use static memory for chosen_charset
      Clarify convert_code() and ksymtocode()
      showconsolefont: Print adequate space chars
      Add documentation for loadkeys’s -q option to loadkeys.y
      dumpkeys: Use U+… in “compose” lines if KDGKBDIACRUC is
      available
      Replace “-” by “\-” in some manpages when options are mentioned
      Update setkeycodes manpage information about hardwired keycodes
      Add support for Brl_dot9 and Brl_dot10
      Never handle plain ASCII characters as Unicode
      Enable UNUMBERs in compose definitions

-- 
Rgrds, legion


