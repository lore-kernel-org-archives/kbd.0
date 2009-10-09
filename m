Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <4ACF541F.7070509@gmail.com>
Date: Fri, 09 Oct 2009 19:17:51 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
X-Enigmail-Version: 0.97a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [kbd] [ANNOUNCE] kbd-1.15.1 (stable)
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
X-List-Received-Date: Fri, 09 Oct 2009 15:18:11 -0000

kbd 1.15.1 Release Notes
==========================

The kbd-1.15.1 is available at

ftp://ftp.kernel.org/pub/linux/utils/kbd/

Fast links:

ftp://ftp.kernel.org/pub/linux/utils/kbd/kbd-stable.lsm
ftp://ftp.kernel.org/pub/linux/utils/kbd/kbd-stable.tar.gz

Git repository:

git://git.altlinux.org/people/legion/packages/kbd.git
http://git.altlinux.org/people/legion/packages/kbd.git

Feedback and bug reports, as always, are welcomed.

Changelog:
----------

o Build system:
  - Add klibc support.
  - Fix errors when building with -Werror=format-security
    gcc option (Herton Ronaldo Krzesinski).
  - Fix cross-compiling problems.

o Programs:
  - loadkeys: Auto-convert “traditional”/Unicode keysyms (Michael Schutte).
  - loadkeys: Support bidirectional conversion of keysyms (Michael Schutte).
  - loadkeys: Support Unicode compose tables (Michael Schutte).
  - showconsolefont: Print adequate space chars (Michael Schutte).
  - dumpkeys: Use U+… in “compose” lines if KDGKBDIACRUC is available (Michael Schutte).
  - Add support for Brl_dot9 and Brl_dot10 (Michael Schutte).
  - Never handle plain ASCII characters as Unicode (Michael Schutte).
  - Enable UNUMBERs in compose definitions (Michael Schutte).

o Keymaps:
  - bg_pho-utf8 keycode 38 assignment fix.
  - Add keymap for Colemak.
  - Add keymap for German Intel based Macs.
  - Add UK keymap for the Sun Type-6 keyboard.
  - Add French keymap Dvorak.
  - Add Kirghiz keymap.
  - Add Tajik keymap.

-- 
Rgrds, legion


