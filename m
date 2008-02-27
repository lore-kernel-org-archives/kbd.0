Return-Path: <ozgurmurath@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
Date: Wed, 27 Feb 2008 22:02:56 +0200
From: Ozgur Murat Homurlu <ozgurmurath@gmail.com>
To: Alexey Gladkov <gladkov.alexey@gmail.com>, kbd@lists.altlinux.org
Message-ID: <20080227220256.0b707fb6@eos.localdomain>
In-Reply-To: <47C5556A.40205@gmail.com>
References: <20080227004927.7963af6f@eos.localdomain>
	<47C5556A.40205@gmail.com>
X-Mailer: Claws Mail 3.3.0 (GTK+ 2.10.14; i386-redhat-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/u4kPCeCMI=evn/zAAM8C50Z"
X-Mailman-Approved-At: Thu, 28 Feb 2008 15:44:04 +0300
Subject: Re: [kbd] kbd keymap trq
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
X-List-Received-Date: Wed, 27 Feb 2008 20:03:29 -0000

--MP_/u4kPCeCMI=evn/zAAM8C50Z
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello,


On Wed, 27 Feb 2008 15:19:54 +0300
Alexey Gladkov <gladkov.alexey@gmail.com> wrote:


> Can you make patch for kbd-1.14.1 ?
>=20
> http://git.altlinux.org/people/legion/packages/kbd.git?p=3Dkbd.git;a=3Dsh=
ortlog;h=3D1.14.1

I've attached the patch file against keymaps/i386/qwerty/trq.map from
link above.
Please let me know if I can help further.

Sincerely,

=C3=96zg=C3=BCr


--MP_/u4kPCeCMI=evn/zAAM8C50Z
Content-Type: text/x-patch; name=kbd-trq-map.patch
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=kbd-trq-map.patch

--- trq.map.old	2008-02-27 21:36:31.000000000 +0200
+++ trq.map	2008-02-27 21:40:59.000000000 +0200
@@ -1,5 +1,5 @@
 charset "iso-8859-9"
-keymaps 0-6,8-9,12
+keymaps 0-6,8-14
 include "linux-with-alt-and-altgr"
 strings as usual
 
@@ -8,81 +8,87 @@
 keycode   2 = one exclam
 	alt       keycode   2 = Meta_one
 	alt shift keycode   2 = Meta_exclam
-keycode   3 = two apostrophe
-	control   keycode   3 = nul
-	control shift keycode 3 = nul
+keycode   3 = two apostrophe sterling
 	alt       keycode   3 = Meta_two
 	alt shift keycode   3 = Meta_apostrophe
 keycode   4 = three asciicircum numbersign
-	control   keycode   4 = Escape
+	control shift keycode   4 = Control_asciicircum
 	alt       keycode   4 = Meta_three
 	alt shift keycode   4 = Meta_asciicircum
+	alt altgr keycode   4 = Meta_numbersign
+	alt control shift keycode   4 = Meta_Control_asciicircum
 keycode   5 = four plus dollar
-	control   keycode   5 = Control_backslash
 	alt       keycode   5 = Meta_four
 	alt shift keycode   5 = Meta_plus
-keycode   6 = five percent
-	control   keycode   6 = Control_bracketright
+	alt altgr keycode   5 = Meta_dollar
+keycode   6 = five percent onehalf
 	alt       keycode   6 = Meta_five
 	alt shift keycode   6 = Meta_percent
 keycode   7 = six ampersand
-	control   keycode   7 = Control_asciicircum
 	alt       keycode   7 = Meta_six
 	alt shift keycode   7 = Meta_ampersand
 keycode   8 = seven slash braceleft
-	control   keycode   8 = Control_underscore
 	alt       keycode   8 = Meta_seven
 	alt shift keycode   8 = Meta_slash
+	alt altgr keycode   8 = Meta_braceleft
 keycode   9 = eight parenleft bracketleft
-	control   keycode   9 = Delete
 	alt       keycode   9 = Meta_eight
 	alt shift keycode   9 = Meta_parenleft
+	alt altgr keycode   9 = Meta_bracketleft
 keycode  10 = nine parenright bracketright
+	control altgr keycode  10 = Control_bracketright
 	alt       keycode  10 = Meta_nine
 	alt shift keycode  10 = Meta_parenright
+	alt altgr keycode  10 = Meta_bracketright
+	alt control altgr keycode  10 = Meta_Control_bracketright
 keycode  11 = zero equal braceright
 	alt       keycode  11 = Meta_zero
 	alt shift keycode  11 = Meta_equal
+	alt altgr keycode  11 = Meta_braceright
 keycode  12 = asterisk question backslash
-	control   keycode  12 = Control_underscore
-	control shift keycode 12 = Control_underscore
+	control altgr keycode 12 = Control_backslash
 	alt       keycode  12 = Meta_asterisk
 	alt shift keycode  12 = Meta_question
+	alt altgr keycode  12 = Meta_backslash
+	alt control altgr keycode 12 = Meta_Control_backslash
 keycode  13 = minus underscore
+	control shift keycode 13 = Control_underscore
 	alt       keycode  13 = Meta_minus
 	alt shift keycode  13 = Meta_underscore
+	alt control shift keycode 13 = Meta_Control_underscore
 keycode  14 = Delete
 	alt       keycode  14 = Meta_Delete
 keycode  15 = Tab
-	shift	keycode  15 = Meta_Tab
+	shift     keycode  15 = Meta_Tab
 	alt       keycode  15 = Meta_Tab
 keycode  16 = q
 	altgr keycode 16 = at
+	alt altgr keycode 16 = Meta_at
 keycode  17 = w
 keycode  18 = e
+	altgr keycode 18 = euro
 keycode  19 = r
 keycode  20 = t
 keycode  21 = y
 keycode  22 = u
-	altgr keycode 22 = +0373
-	altgr shift keycode 22 = +0333
-keycode  23 = +0375 +I
-	altgr keycode 23 = +0356
-	altgr shift keycode 23 = +0316
+	altgr keycode 22 = +ucircumflex
+	altgr shift keycode 22 = +Ucircumflex
+keycode  23 = +dotlessi +I
+	altgr keycode 23 = +icircumflex
+	altgr shift keycode 23 = +Icircumflex
 keycode  24 = o
-	altgr keycode 24 = +0364
-	altgr shift keycode 24 = +0324
+	altgr keycode 24 = +ocircumflex
+	altgr shift keycode 24 = +Ocircumflex
 keycode  25 = p
-keycode  26 = +0360 +0320
-	control   keycode  26 = Escape
-keycode  27 = +0374 +0334 asciitilde
-	control   keycode  27 = Control_bracketright
+keycode  26 = +gbreve +Gbreve diaeresis
+keycode  27 = +udiaeresis +Udiaeresis asciitilde
+	alt altgr keycode  27 = Meta_asciitilde
 keycode  28 = Return
 	alt       keycode  28 = 0x080d
 keycode  29 = Control
 keycode  30 = a
-	altgr keycode 30 = +0342
-	altgr shift keycode 30 = +0302
+	altgr keycode 30 = +acircumflex
+	altgr shift keycode 30 = +Acircumflex
 keycode  31 = s
 keycode  32 = d
 keycode  33 = f
@@ -91,17 +97,15 @@
 keycode  36 = j
 keycode  37 = k
 keycode  38 = l
-keycode  39 = +0376 +0336
-keycode  40 = +i +0335
-	control   keycode  40 = Control_g
+keycode  39 = +scedilla +Scedilla acute
+keycode  40 = +i +Idotabove
 keycode  41 = quotedbl eacute
-	control   keycode  41 = nul
 	alt       keycode  41 = Meta_quotedbl
 keycode  42 = Shift
 keycode  43 = comma semicolon grave
-	control   keycode  43 = Control_backslash
 	alt       keycode  43 = Meta_comma
 	alt shift keycode  43 = Meta_semicolon
+	alt altgr keycode  43 = Meta_grave
 keycode  44 = z
 keycode  45 = x
 keycode  46 = c
@@ -109,10 +113,9 @@
 keycode  48 = b
 keycode  49 = n
 keycode  50 = m
-keycode  51 = +0366 +0326
-keycode  52 = +0347 +0307
-keycode  53 = period colon slash
-	control   keycode  53 = Delete
+keycode  51 = +odiaeresis +Odiaeresis
+keycode  52 = +ccedilla +Ccedilla
+keycode  53 = period colon
 	alt       keycode  53 = Meta_period
 	alt shift keycode  53 = Meta_colon
 keycode  54 = Shift
@@ -120,6 +123,7 @@
 keycode  57 = space
 	control   keycode  57 = nul
 	alt       keycode  57 = Meta_space
+	alt control keycode  57 = Meta_nul
 keycode  58 = Caps_Lock
 keycode  86 = less greater bar
 	alt       keycode  86 = Meta_less

--MP_/u4kPCeCMI=evn/zAAM8C50Z--

