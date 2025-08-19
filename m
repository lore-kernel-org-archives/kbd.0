Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD02219A81
	for <kbd@lists.linux.dev>; Tue, 19 Aug 2025 19:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.17.20
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755633493; cv=none; b=HubbDDV4uRgOlmmCqtCwVkgflBmkxZuz4lFcb4X8Px1HCgwfS9W6cxOr1+RHTrZ3bbjxw9dfNpuJlgMXdu44bU3qqK2dHdhzQCKjt7sJ0Zg7IJ8RsmrjdZ5l0Hwac7IpLTseHqBGYseInIB1g6OHSqg9l1wxI01UKTTgOHTSLW4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755633493; c=relaxed/simple;
	bh=FPDr4XSEfh280MPzQu+H9U/Ed53r+InVokLlpfvDsbE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=f/e+7dDbMBaqc6jUcDLLVG1rdoDUIIPtvM9WdxBqX5U/URZMHpzVTU5jN8S/3GmlLUms65Xk7sspggXVPjPtDARLsTVHeLrmnpm4m9FFxJdv2QQp1kyvPcUU3C07d+C5aYoPeCBAJEZo84VLfN+YmUB1PxJ7isADsuxQkJCue1s=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=JVjJin7D; arc=none smtp.client-ip=212.227.17.20
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="JVjJin7D"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1755633488; x=1756238288; i=matthias.von-arx@gmx.ch;
	bh=IYAVQ+Pkw9QxA81Dob0ZOizdL/BNQj74aCuWqAr/DCo=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=JVjJin7DVBQCb+zYiBjf6QQW3lGqkEa1hufV+tPQBnw9752uN2DKPsM11SgCqcUa
	 9L0ySZZhTxYYE0sXlFjcAk7Le422k0ouCCF7rmVY0YUfHAhV60/wvWCppA2ZE6ekN
	 NDgFrMJTStPKucEvb4jyQZtTN+F0/hDFDVPCq9oXLQdrSUzBRmh+8DKTnSkvSUp+m
	 aZumZLNZ9agAmg3teBLg9KDD4iEZvWapPgyUvZWCSKCM1SUrycZcczFpXnmVlqF1z
	 2+zH9BvSem1kil3CGh9U2A/aPf9SiF6KOXH6anZnOLxW3ZqZgzGM71RVpbMoOEzok
	 jZFJMvtKTUtnGOA7iw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from maettu.fritz.box ([85.195.228.163]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N7R1J-1uTeJ048Kb-00xOFr; Tue, 19
 Aug 2025 21:58:08 +0200
From: Matthias von Arx <matthias.von-arx@gmx.ch>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Matthias von Arx <matthias.von-arx@gmx.ch>
Subject: [PATCH v2] kbd: Add console keymap for Mac swiss german keyboards
Date: Tue, 19 Aug 2025 21:57:19 +0200
Message-ID: <20250819195719.6796-1-matthias.von-arx@gmx.ch>
X-Mailer: git-send-email 2.50.1
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:t1NXMrYZUVM5ntvppduKoaPQiL+05ybHPSThMiacW0PAjxALDDE
 X63RN+joXCv9QlqziilJFC9PS/fKxM6UvVgz7guEnC8p5dfYIR3NuUJg/k6MxqQT5PljR68
 smnchN78n9HSxS9uo+FUAnklqLUVgk9jvXyHp0wyb+dm0qd2iBqcwwoEK6aQenPv5NtJ+h5
 PQXG1MXOWQiG1Hx5DKRkg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:w2DUdd3vJd4=;gQoSxfUcFU0mBuKuu2ISLoboW31
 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
 0KxU5g4=

Add swiss german Mac keyboard layout with Mac-specific adaptations.

Signed-off-by: Matthias von Arx <matthias.von-arx@gmx.ch>
=2D--
 data/keymaps/i386/qwertz/sg-mac.map | 172 ++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)
 create mode 100644 data/keymaps/i386/qwertz/sg-mac.map

diff --git a/data/keymaps/i386/qwertz/sg-mac.map b/data/keymaps/i386/qwert=
z/sg-mac.map
new file mode 100644
index 0000000..19bba98
=2D-- /dev/null
+++ b/data/keymaps/i386/qwertz/sg-mac.map
@@ -0,0 +1,172 @@
+# Swiss German keyboard layout for Mac
+
+keymaps 0-2,4-6,8,12
+include "qwertz-layout"=20
+include "linux-with-alt-and-altgr"
+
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

