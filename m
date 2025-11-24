Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1B823BD1B
	for <kbd@lists.linux.dev>; Mon, 24 Nov 2025 02:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.17.22
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763951210; cv=none; b=CRQVdjVOcFnLrt3a9k19L9j56M3TP/IgkrucSxFm6173ywCvkKf/OQXmPdgCU87oabmBm6Jy97GYYlMznVtur1JFyhju54B6D+xs3eAPYvK5LViuHWTOFf0gs1UxAFfDahVLQ7FFnvu3kqZfuFHhWnI0uRZWCkNwV5ub/sB/N0Q=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763951210; c=relaxed/simple;
	bh=2//Qvfk1+jnKIBZ08P4QAdeIQEaz5xXdX3YFrUSzQk8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=mOmfweuxLZ4THBRJ3t3hAZ8vbcAV4b5FP/hGnpvh+DYpIwtVESkVigYTQGYXC0pG+UMA2geQ5N6XJaehG44y+2as4o462YyRhPjZxkPFdTC6xjn5crSI6KHiV1RiGfjX08bS32BksZqDRHUa1Tu/NjJRBpXChYV5nqdcPzTNdig=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=Ao6gfa3T; arc=none smtp.client-ip=212.227.17.22
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="Ao6gfa3T"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1763951205; x=1764556005; i=matthias.von-arx@gmx.ch;
	bh=BmNtuCfjtKo6MhPnHvjou6m1YKrsgk5y3IXcYEO5zuA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Ao6gfa3TWGhIV+fcWHqTLL8c2GJap/tjQXJmjwkBcUYqNv6k+HBGC0knsLbfgDZx
	 BS9pOTrfyA37IWfUIi97w2F8adW555mGQlnMISbRoQV1mlNT+BUrNXZKZwx8N3BXe
	 FICZxyFrFKg/NOQzaMvmYX3lC9vHjYer4QbN+U7ZEa+NNKedaJoOx+r9tQdRWQVdB
	 9CLwPILYoom4cA/bDVcLeFGXxJx00ifNXaKZG3KdYDXplNBYsbcmKwJ8LQgHS6tcw
	 CG+cKPZaLtHzMoN2LKpYBkT4x2Ba503u5NREv+618PJMBijDtIMSOFjEyjcQzf1Ca
	 Z7pkRBOcPdxMCIi4Mg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from maettu.fritz.box ([85.195.228.157]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MXXyJ-1vd1is2dzj-00WYe9; Mon, 24
 Nov 2025 03:26:45 +0100
From: Matthias von Arx <matthias.von-arx@gmx.ch>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Matthias von Arx <matthias.von-arx@gmx.ch>
Subject: [PATCH] Cleanup Swiss german keyboard layout and fix some wrong bindings
Date: Mon, 24 Nov 2025 03:26:38 +0100
Message-ID: <20251124022638.4311-1-matthias.von-arx@gmx.ch>
X-Mailer: git-send-email 2.51.1
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DtPVZJTGvNwlwozQVk27GvPf352dCR5sxerl3CPpL21lj32/jFm
 IXCsRV/QmEAM61O6BGM25y1rH9CRxtMsTl6+wL0EppTEQj6xLpFoqlTjPPf/EqyD/bWfkDd
 zhBGoV8I1hegQARkEgjXDEXExGfxNKc0FEgke3TUi2LPSlTS1NrCOJmnwHJs6HtLj6YB+wg
 34EOKu/FuXQ8d9aMqDMQQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:HqEmvZ72wBY=;r94CNKCkm1+bopJR5ZGhHOJJat9
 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
 z0D3GX/h4C00GOOkq2v6DPZHVop2P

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

