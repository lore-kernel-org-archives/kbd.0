Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E5A1EA7E4
	for <kbd@lists.linux.dev>; Mon, 18 Aug 2025 21:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.17.22
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755551731; cv=none; b=GV+3HycFyo/B5YFJ5dxOsjdzpOOiLkZtf46FtNmTKXYg948TyjOf92XL+wbnkJOvGLfMD74g51lI9pdeve2JNEOVrqKDgANRUBLr3rHF4/e5nDJ0xRjIx/dGIpPmxDac0ZYzNEgo1CTFJNkjPo88+gjmUcZCIQkObLGE13wPw/k=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755551731; c=relaxed/simple;
	bh=DNFMQSaAKsjg0hcigyorjAYAKncen+nQaekZ8BnOo9U=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=HFD6eknXdOeFE6180r1l3zB7STr6E9H2XocxxdR6Qb5VlMrC/JIdIlZf/QqJTlIKKtholg7umwvRfkWJKjB3GDdPPFlEp1yiytaYATJuzOwlAG1985BSQfAYy5xDqkgVyOiCaAvmt5v/MrtNc4claGDQgqYowgeSbp0O6VrIaF4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=pIY6nVO2; arc=none smtp.client-ip=212.227.17.22
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="pIY6nVO2"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1755551726; x=1756156526; i=matthias.von-arx@gmx.ch;
	bh=lvvCCzsD6GT56usQrXR9X0BH46xlfIB9CW147K5lDRk=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=pIY6nVO2VQyj6zlddonqYImWB7bgO8eHRTwi+N3D773jGJtpPgvcN6/YTujjEh/J
	 7q9IaeA1sOGcRTTbOu8heppvSM5SIo+y7kHBZ7LAgFVcWSxm7Mw8sw9LIAPuTRGci
	 0X/4DRovKwIXzrGvvz1jO10t00zxjyh5tOBUdDdMFu/Yw783hnpDcprk1p1k3iy11
	 27al3SD8j6aN5rRoOpuc5qNVCNNhM4Qbtby1XaPkReEq5ge0lMecDQ/wWWMyMdLET
	 5K3c8x9VkGCp/V4AWrqStLtI/wsTmAjSkAyfG7qqEZoWQjMc6DasUVUHYLJqwfdp4
	 VX1pkw42WiB3Z+OEmQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from maettu.fritz.box ([85.195.228.163]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M4Jqb-1unq5H2oPx-00Bq0D; Mon, 18
 Aug 2025 23:15:26 +0200
From: Matthias von Arx <matthias.von-arx@gmx.ch>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Matthias von Arx <matthias.von-arx@gmx.ch>
Subject: [PATCH] kbd: Add console keymap for Mac swiss german keyboards
Date: Mon, 18 Aug 2025 23:15:08 +0200
Message-ID: <20250818211508.9111-1-matthias.von-arx@gmx.ch>
X-Mailer: git-send-email 2.50.1
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2JkRQqrLEKk8VhDisqqCW5UGARqKv0Mv9jsj1XwZnjAEcDngJWi
 mX3udxKTdyxdbc7HGK/9BhOY3n/V5FHPjuM2aB08DSnx3BvRHGn+4zLydUbEv/2JmAClB+9
 8nMvZvvRM/iw/PD4l+tmKexzmSbNfwB2Kv8OLiddrnY31m8BYlF38nZIHogJxD/fK49u0il
 TSgUfs912cgpIr8lN68nw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4zFO/4Csa1U=;ItyJNj26hnj+n8CPs3kq+JVBS/x
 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
 a8gr9DcYgZukeEV4=

Add swiss german Mac keyboard layout with Mac-specific adaptations.

Signed-off-by: Matthias von Arx <matthias.von-arx@gmx.ch>
=2D--
 data/keymaps/i386/qwertz/sg-mac.map | 172 ++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)
 create mode 100644 data/keymaps/i386/qwertz/sg-mac.map

diff --git a/data/keymaps/i386/qwertz/sg-mac.map b/data/keymaps/i386/qwert=
z/sg-mac.map
new file mode 100644
index 0000000..f94c0e4
=2D-- /dev/null
+++ b/data/keymaps/i386/qwertz/sg-mac.map
@@ -0,0 +1,172 @@
+# Swiss German keyboard layout for Mac
+
+keymaps 0-2,4-6,8,12
+include "qwertz-layout"=20
+include "linux-with-alt-and-altgr"
+	plain keycode  83 =3D KP_Period
+strings as usual
+
+keycode   1 =3D Escape           Escape
+	alt     keycode   1 =3D Meta_Escape
+keycode   2 =3D one              plus             plusminus
+	alt     keycode   2 =3D Meta_one
+keycode   3 =3D two              quotedbl         quotedbl
+	control keycode   3 =3D nul
+	alt     keycode   3 =3D Meta_two
+keycode   4 =3D three            asterisk         numbersign
+	control keycode   4 =3D Escape
+	alt     keycode   4 =3D Meta_three
+keycode   5 =3D four             ccedilla         Ccedilla
+	control keycode   5 =3D Control_backslash
+	alt     keycode   5 =3D Meta_four
+keycode   6 =3D five             percent          bracketleft
+	control keycode   6 =3D Control_bracketright
+	alt     keycode   6 =3D Meta_five
+keycode   7 =3D six              ampersand        bracketright
+	control keycode   7 =3D Control_asciicircum
+	alt     keycode   7 =3D Meta_six
+keycode   8 =3D seven            slash            bar
+	control keycode   8 =3D Control_underscore
+	alt     keycode   8 =3D Meta_seven
+keycode   9 =3D eight            parenleft        braceleft
+	control keycode   9 =3D Delete
+	alt     keycode   9 =3D Meta_eight
+keycode  10 =3D nine             parenright       braceright
+	alt     keycode  10 =3D Meta_nine
+keycode  11 =3D zero             equal
+	alt     keycode  11 =3D Meta_zero
+keycode  12 =3D apostrophe       question         dead_acute
+	control keycode  12 =3D Control_underscore
+	alt     keycode  12 =3D Meta_minus
+keycode  13 =3D dead_circumflex  dead_grave       dead_tilde
+	alt     keycode  13 =3D Meta_equal
+keycode  14 =3D Delete           Delete
+	alt     keycode  14 =3D Meta_Delete
+keycode  15 =3D Tab              Meta_Tab
+	alt     keycode  15 =3D Meta_Tab
+
+keycode  16 =3D q                Q
+	control keycode  16 =3D Control_q
+	alt     keycode  16 =3D Meta_q
+keycode  17 =3D w                W
+	control keycode  17 =3D Control_w
+	alt     keycode  17 =3D Meta_w
+keycode  18 =3D e                E                currency
+	control keycode  18 =3D Control_e
+	alt     keycode  18 =3D Meta_e
+keycode  19 =3D r                R
+	control keycode  19 =3D Control_r
+	alt     keycode  19 =3D Meta_r
+keycode  20 =3D t                T
+	control keycode  20 =3D Control_t
+	alt     keycode  20 =3D Meta_t
+keycode  21 =3D z                Z
+	control keycode  21 =3D Control_z
+	alt     keycode  21 =3D Meta_z
+keycode  22 =3D u                U                degree
+	control keycode  22 =3D Control_u
+	alt     keycode  22 =3D Meta_u
+keycode  23 =3D i                I
+	control keycode  23 =3D Control_i
+	alt     keycode  23 =3D Meta_i
+keycode  24 =3D o                O
+	control keycode  24 =3D Control_o
+	alt     keycode  24 =3D Meta_o
+keycode  25 =3D p                P
+	control keycode  25 =3D Control_p
+	alt     keycode  25 =3D Meta_p
+
+keycode  26 =3D udiaeresis       egrave           section
+	altgr   keycode  26 =3D section
+	control keycode  26 =3D Escape
+	alt     keycode  26 =3D Meta_udiaeresis
+keycode  27 =3D dead_diaeresis   exclam           bracketright
+	control keycode  27 =3D Control_bracketright
+	alt     keycode  27 =3D Meta_bracketright
+keycode  28 =3D Return
+	alt     keycode  28 =3D Meta_Control_m
+keycode  29 =3D Control
+
+keycode  30 =3D a                A
+	control keycode  30 =3D Control_a
+	alt     keycode  30 =3D Meta_a
+keycode  31 =3D s                S                ssharp
+	control keycode  31 =3D Control_s
+	alt     keycode  31 =3D Meta_s
+keycode  32 =3D d                D
+	control keycode  32 =3D Control_d
+	alt     keycode  32 =3D Meta_d
+keycode  33 =3D f                F
+	control keycode  33 =3D Control_f
+	alt     keycode  33 =3D Meta_f
+keycode  34 =3D g                G                at
+	control keycode  34 =3D Control_g
+	alt     keycode  34 =3D Meta_g
+keycode  35 =3D h                H
+	control keycode  35 =3D Control_h
+	alt     keycode  35 =3D Meta_h
+keycode  36 =3D j                J
+	control keycode  36 =3D Control_j
+	alt     keycode  36 =3D Meta_j
+keycode  37 =3D k                K
+	control keycode  37 =3D Control_k
+	alt     keycode  37 =3D Meta_k
+keycode  38 =3D l                L
+	control keycode  38 =3D Control_l
+	alt     keycode  38 =3D Meta_l
+
+keycode  39 =3D odiaeresis       eacute           cent
+	alt     keycode  39 =3D Meta_odiaeresis
+keycode  40 =3D adiaeresis       agrave           ae
+	altgr   keycode  40 =3D ae
+	control keycode  40 =3D Control_g
+	alt     keycode  40 =3D Meta_adiaeresis
+keycode  41 =3D section          degree           backslash
+	control keycode  41 =3D nul
+	alt     keycode  41 =3D Meta_grave
+keycode  42 =3D Shift
+keycode  43 =3D dollar           sterling         pilcrow
+	altgr   keycode  43 =3D pilcrow
+	control keycode  43 =3D Control_backslash
+	alt     keycode  43 =3D Meta_backslash
+
+keycode  44 =3D y                Y
+	control keycode  44 =3D Control_y
+	alt     keycode  44 =3D Meta_y
+keycode  45 =3D x                X
+	control keycode  45 =3D Control_x
+	alt     keycode  45 =3D Meta_x
+keycode  46 =3D c                C                copyright
+	control keycode  46 =3D Control_c
+	alt     keycode  46 =3D Meta_c
+keycode  47 =3D v                V
+	control keycode  47 =3D Control_v
+	alt     keycode  47 =3D Meta_v
+keycode  48 =3D b                B
+	control keycode  48 =3D Control_b
+	alt     keycode  48 =3D Meta_b
+keycode  49 =3D n                N                dead_tilde
+	altgr   keycode  49 =3D dead_tilde
+	control keycode  49 =3D Control_n
+	alt     keycode  49 =3D Meta_n
+keycode  50 =3D m                M                mu
+	control keycode  50 =3D Control_m
+	alt     keycode  50 =3D Meta_m
+
+keycode  51 =3D comma            semicolon
+	alt     keycode  51 =3D Meta_comma
+keycode  52 =3D period           colon
+	alt     keycode  52 =3D Meta_period
+keycode  53 =3D minus            underscore
+	control keycode  53 =3D Delete
+	alt     keycode  53 =3D Meta_slash
+	shift control keycode  53 =3D Control_underscore
+keycode  54 =3D Shift
+keycode  56 =3D Alt
+keycode  57 =3D space            space
+	control keycode  57 =3D nul
+	alt     keycode  57 =3D Meta_space
+keycode  58 =3D Caps_Lock
+keycode  86 =3D less             greater          backslash
+	alt     keycode  86 =3D Meta_less
+keycode  97 =3D Control
=2D-=20
2.50.1

