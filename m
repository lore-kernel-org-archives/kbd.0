Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47E98552.8070202@gmail.com>
Date: Wed, 26 Mar 2008 02:05:54 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.12) Gecko/20080304 Thunderbird/2.0.0.12 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: kbd <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Subject: [kbd] [ANNOUNCE] kbd-1.14.1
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
X-List-Received-Date: Tue, 25 Mar 2008 23:05:56 -0000

kbd 1.14.1 Release Notes
========================

The kbd-1.14.1 release is available at:

ftp://ftp.altlinux.org/pub/people/legion/kbd/

Feedback and bug reports, as always, are welcomed.

Changelog:
---------

o Build system:
   - Fix computing of the host-system type.
   - Fix options handling (thanks for the help to Mike Frysinger).
   - Fix DESTDIR handling.
o Programs:
   - unicode_{start,stop}: To run loadkeys is allowed only to root.
o Localization:
   - Update German translation.
o Keymaps:
   - Add Norwegian dvorak keymap.
   - Add turkish F (trf) keyboard map.
   - Fix turkish Q (trq) keyboard map (Ozgur Murat Homurlu).
   - Move qwerty/cz.map -> qwertz/cz.map.
   - include/*euro.map: Change 'currency' to 'euro' symbol.

-- 
Rgrds, legion


