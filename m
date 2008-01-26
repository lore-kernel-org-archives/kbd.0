Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <479B3AD6.5090209@gmail.com>
Date: Sat, 26 Jan 2008 16:51:18 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
Organization: ALT Linux
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.6) Gecko/20070803 Thunderbird/2.0.0.6 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: kbd <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: [kbd] [ANNOUNCE] kbd-1.14
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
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
X-List-Received-Date: Sat, 26 Jan 2008 13:51:24 -0000

kbd 1.14 Release Notes
======================

The kbd-1.14 release is available at:

ftp://ftp.altlinux.org/pub/people/legion/kbd/

Feedback and bug reports, as always, are welcomed.

Changelog:
---------

o Use autoconf for build system.
o Build system:
  - Add --enable-nls option.
  - Add --enable-optional-progs option.
o Keymaps:
  - Add OLPC (One Laptop Per Child) keymaps
  - Add more romanian keymaps (Vitezslav Crhonek)
  - Add another ukrainian keymap
  - Add Belarusian (Belarus) keymaps
  - Add Kazakh keymap
  - Add Kyrgyz keymap
  - Add Bashkir (Russia) keymap
  - Add Tatar keymaps
  - Add more russian keymaps
o Fonts:
  - Add unicode fonts (UniCyrExt_8x16.psf, UniCyr_8x14.psf,
    UniCyr_8x16.psf, UniCyr_8x8.psf)
  - Add Lat2-Terminus16 font
  - Fix sun12x22 font unicode mapping table (Vitezslav Crhonek)
o Programs:
  - Add '.acm' suffix for compatibility with console-tools

-- 
Rgrds, legion

