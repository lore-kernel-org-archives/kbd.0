Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.7 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 DNS_FROM_AHBL_RHSBL,FREEMAIL_FROM,NML_ADSP_CUSTOM_MED,SPF_SOFTFAIL
 autolearn=no autolearn_force=no version=3.4.0
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <55A43FD7.2060709@gmail.com>
Date: Tue, 14 Jul 2015 01:46:47 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
 Thunderbird/38.0.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [kbd] [ANNOUNCE] kbd-2.0.3 (stable)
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
X-List-Received-Date: Mon, 13 Jul 2015 22:46:35 -0000

kbd 2.0.3 Release Notes
==========================

The kbd-2.0.3 is available at

ftp://ftp.altlinux.org/pub/people/legion/kbd/
ftp://ftp.kernel.org/pub/linux/utils/kbd/

Git repository
--------------

git://git.altlinux.org/people/legion/packages/kbd.git
git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git
https://github.com/legionus/kbd.git

Feedback and bug reports, as always, are welcomed.

Changelog
---------

Alexey Gladkov (15):
      Add sun fonts
      fr-bepo.map: Add missing keycode definitions
      dvorak-es.map: Fix include
      loadkeys: Add option to search and parse keymap
      Revert part of 1.12-9-gc6af796
      Replace error() by kbd_error()
      Fix kbd_error
      Reduce perror usage
      Update README
      Add Latin American Dvorak keymap
      Close descriptor after use
      Fix memory leak
      Update pot
      po: Update translations (from translationproject.org)
      v2.0.3

Dmitry V. Levin (2):
      vlock: move some code around
      vlock: handle disappearing ttys gracefully

Felix Janda (10):
      src/kbdrate: iconv from iso-8859-2 to utf8
      libkeymap: include <sys/types.h> for u_short
      kbdrate.c, openvt.c: include <fcntl.h> for open()
      openvt.c: include <limits.h> for NAME_MAX
      <sys/io.h> is already enough to get ioperm()
      setvtrgb: Don't gratuitously use malloc
      setvtrgb: simplify loop
      setvtrgb: inline set_colormap
      kbd_error(0,...) -> kbd_warning(), so that kbd_error can be reverted to previous version
      Remove dependency on <linux/types.h> by writing out u_char and u_short

Marko Myllynen (2):
      README.eurlatgr: describe differences with other often used fonts
      Add README.eurlatgr.mappings

Merlin Dou (1):
      Add dvorak-programmer keymap

Vinícius dos Santos Oliveira (1):
      br-abnt2: added support for AltGr + Q and AltGr + W key combinations.

Álvar Ibeas (1):
      keymaps.5: Fix markup

-- 
Rgrds, legion


