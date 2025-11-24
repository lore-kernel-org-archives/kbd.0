Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316C42F363C
	for <kbd@lists.linux.dev>; Mon, 24 Nov 2025 23:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.15.19
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1764025947; cv=none; b=H9cTmC6FdIWlOXDAvTl/R5c4sYZggTxy2jxd8jKPEVVF1+Tw0G78NXpcLFncc8FmOZn3mEA+J4morDRJcRgw6SAj+6qEFFIDtCLpvLPt+QXnQSKAso8RXWMgr27d3FlbxazLDNaLw/lf7BGOwG/AVNy53bvcXVCHlLFPr8+UrAM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1764025947; c=relaxed/simple;
	bh=8ipm3Brd9iJNX5AKDxNcQP8HDSbWoD4jDGgL+XkJ+1c=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=UHyNyB+ubTr6CJh7V7RL7JXqFcHHcdKXqvUBk8n9U/VWsoK2/XB9aJsETgz/zsdHZDlsW6lAKS/shs0ZxkKRoO+1/u3L5T6PS6KQQkHRUCD5WRj81qS+K7Mqra6mwBF+aSJGeArOqZWpaRrNn+iF5ZApMF6OxK6fLTFlocJ9Nz4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=g+XM0Esh; arc=none smtp.client-ip=212.227.15.19
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="g+XM0Esh"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1764025941; x=1764630741; i=matthias.von-arx@gmx.ch;
	bh=waKs8l+NLICkmFPcNsfO+dmx6bk0xZ8TucLwCjXeCnI=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=g+XM0EshZrJ3MEJAfA7/HAsSuGG4SMsopFOIaClQUZpUqC8aidx1jjvDqF9b63vZ
	 3cgpldGpHQKwyLPaKdK3JoxVF1ojraW1uIe6P7H0GyjVmXjSwEDZBOj6lCX8KGcGj
	 Ohc1BhBwsyWCvZ2hJq19kWQicIGCVMCngyCSRMKYmN4hLcksDxVNhPXG+6i1xIkkN
	 fAP6fDXbNp2dJfxFv+yo69JYpUlwgJr75qF/9wHFbvJqtKAmFNNC+B0msUKs5jmob
	 0b8qx7rEMfiznJBDKVRxzd4PyNaftj78fOXpIsYlmuOXiYkqUHcH/mf2XU6kIFL1h
	 ZtKH90xkMju61vEpxQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from maettu.fritz.box ([85.195.228.157]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mwwdl-1wLiCU2Lhj-00uDYj; Tue, 25
 Nov 2025 00:12:21 +0100
From: Matthias von Arx <matthias.von-arx@gmx.ch>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Matthias von Arx <matthias.von-arx@gmx.ch>
Subject: [PATCH] Swiss german keyboard adjustements
Date: Tue, 25 Nov 2025 00:12:11 +0100
Message-ID: <20251124231211.3550-1-matthias.von-arx@gmx.ch>
X-Mailer: git-send-email 2.51.1
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2D2oiBKF2LhE9P6XMj6ZQgHdr3yC3ZldIUjkQ3h1vuUUccdGPEt
 PPtwlzal6dkMMaEZuV4hWyrA6XQ4G2qAtWDj/CeY2hgcPiS4WBEFxVbXwGT1KiMMwkNeH7B
 Cz6UJo4x//naJ1gKfGlo8vdkf9gRwqyIPM5EKNymZQ5zpNvky0SzGJrgsABIKUNSRwfCaJ0
 3Yc4wUndYoc22nocKeMVg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:475JwYWT8wU=;RE438aGcreuxoQqYqogtj860MWm
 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
 Np7TF9wEfDtLKyeDHGV1aGQZIsJEhiDZESzgRk

What changed:
- Removed meta and alt modifier for numbers and punctuation since they are=
 not needed
  for this layout
- Moved some keybindings to with the column-style instead of
  explicitly defining in a separate line - also avoiding duplication
- Move backslash to the correct position. This was in a wrong position
  for Mac Swissgerman keyboards
  shift 7
- Removed control_g for keycode 40 since that was wrong
- Include keymap 3 in keymaps since it is needed for the correct backslash=
 keybind

Signed-off-by: Matthias von Arx <matthias.von-arx@gmx.ch>
=2D--
 data/keymaps/i386/qwertz/sg-mac.map | 61 +++++------------------------
 1 file changed, 10 insertions(+), 51 deletions(-)

diff --git a/data/keymaps/i386/qwertz/sg-mac.map b/data/keymaps/i386/qwert=
z/sg-mac.map
index 3b11a8f..0c68ae3 100644
=2D-- a/data/keymaps/i386/qwertz/sg-mac.map
+++ b/data/keymaps/i386/qwertz/sg-mac.map
@@ -1,50 +1,31 @@
 # Swiss German keyboard layout for Mac
=20
-keymaps 0-2,4-6,8,12
+keymaps 0-6,8,12
 include "qwertz-layout"
 include "linux-with-alt-and-altgr"
=20
 strings as usual
=20
+# Keycode     # No mod         # Shift          # AltGr          # Shift =
+ AltGr
+# MapBinary   # 000            # 001            # 010            # 011
+# Map         # 0              # 1              # 2              # 3
+
 keycode   1 =3D Escape           Escape
-	alt     keycode   1 =3D Meta_Escape
 keycode   2 =3D one              plus             plusminus
-	alt     keycode   2 =3D Meta_one
 keycode   3 =3D two              quotedbl         quotedbl
-	control keycode   3 =3D nul
-	alt     keycode   3 =3D Meta_two
 keycode   4 =3D three            asterisk         numbersign
-	control keycode   4 =3D Escape
-	alt     keycode   4 =3D Meta_three
 keycode   5 =3D four             ccedilla         Ccedilla
-	control keycode   5 =3D Control_backslash
-	alt     keycode   5 =3D Meta_four
 keycode   6 =3D five             percent          bracketleft
-	control keycode   6 =3D Control_bracketright
-	alt     keycode   6 =3D Meta_five
 keycode   7 =3D six              ampersand        bracketright
-	control keycode   7 =3D Control_asciicircum
-	alt     keycode   7 =3D Meta_six
-keycode   8 =3D seven            slash            bar
-	control keycode   8 =3D Control_underscore
-	alt     keycode   8 =3D Meta_seven
+keycode   8 =3D seven            slash            bar              backsl=
ash
 keycode   9 =3D eight            parenleft        braceleft
-	control keycode   9 =3D Delete
-	alt     keycode   9 =3D Meta_eight
 keycode  10 =3D nine             parenright       braceright
-	alt     keycode  10 =3D Meta_nine
 keycode  11 =3D zero             equal
-	alt     keycode  11 =3D Meta_zero
 keycode  12 =3D apostrophe       question         dead_acute
-	control keycode  12 =3D Control_underscore
-	alt     keycode  12 =3D Meta_minus
 keycode  13 =3D dead_circumflex  dead_grave       dead_tilde
-	alt     keycode  13 =3D Meta_equal
 keycode  14 =3D Delete           Delete
-	alt     keycode  14 =3D Meta_Delete
-keycode  15 =3D Tab              Meta_Tab
-	alt     keycode  15 =3D Meta_Tab
=20
+keycode  15 =3D Tab              Tab
 keycode  16 =3D q                Q
 	control keycode  16 =3D Control_q
 	alt     keycode  16 =3D Meta_q
@@ -77,14 +58,8 @@ keycode  25 =3D p                P
 	alt     keycode  25 =3D Meta_p
=20
 keycode  26 =3D udiaeresis       egrave           section
-	altgr   keycode  26 =3D section
-	control keycode  26 =3D Escape
-	alt     keycode  26 =3D Meta_udiaeresis
 keycode  27 =3D dead_diaeresis   exclam           bracketright
-	control keycode  27 =3D Control_bracketright
-	alt     keycode  27 =3D Meta_bracketright
 keycode  28 =3D Return
-	alt     keycode  28 =3D Meta_Control_m
 keycode  29 =3D Control
=20
 keycode  30 =3D a                A
@@ -116,19 +91,10 @@ keycode  38 =3D l                L
 	alt     keycode  38 =3D Meta_l
=20
 keycode  39 =3D odiaeresis       eacute           cent
-	alt     keycode  39 =3D Meta_odiaeresis
 keycode  40 =3D adiaeresis       agrave           ae
-	altgr   keycode  40 =3D ae
-	control keycode  40 =3D Control_g
-	alt     keycode  40 =3D Meta_adiaeresis
-keycode  41 =3D section          degree           backslash
-	control keycode  41 =3D nul
-	alt     keycode  41 =3D Meta_grave
+keycode  41 =3D section          degree
 keycode  42 =3D Shift
 keycode  43 =3D dollar           sterling         pilcrow
-	altgr   keycode  43 =3D pilcrow
-	control keycode  43 =3D Control_backslash
-	alt     keycode  43 =3D Meta_backslash
=20
 keycode  44 =3D y                Y
 	control keycode  44 =3D Control_y
@@ -154,19 +120,12 @@ keycode  50 =3D m                M                mu
 	alt     keycode  50 =3D Meta_m
=20
 keycode  51 =3D comma            semicolon
-	alt     keycode  51 =3D Meta_comma
 keycode  52 =3D period           colon
-	alt     keycode  52 =3D Meta_period
 keycode  53 =3D minus            underscore
-	control keycode  53 =3D Delete
-	alt     keycode  53 =3D Meta_slash
-	shift control keycode  53 =3D Control_underscore
+
 keycode  54 =3D Shift
 keycode  56 =3D Alt
 keycode  57 =3D space            space
-	control keycode  57 =3D nul
-	alt     keycode  57 =3D Meta_space
 keycode  58 =3D Caps_Lock
-keycode  86 =3D less             greater          backslash
-	alt     keycode  86 =3D Meta_less
+keycode  86 =3D less             greater
 keycode  97 =3D Control
=2D-=20
2.51.1

