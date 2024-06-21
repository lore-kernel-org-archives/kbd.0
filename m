Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF16208C4
	for <kbd@lists.linux.dev>; Fri, 21 Jun 2024 21:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=80.241.56.161
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1719006109; cv=none; b=Kn49+V2nDG2qj1xNFga55p2S5yvAuGKsAci9bNRZ1DNibf4YI0MoROkkaYjvWWWZ3d7aDgJv+5Ay4UOG+eOz2os8NnBjx1LLgh9+KWkuI5zF3FB5bF14eaAFYQOFNTkgsTsMIDkNJVTHwE70+WkCmIRRgJtAuMi2zKxi7JbWfmw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1719006109; c=relaxed/simple;
	bh=RnTD5kFrkOZFVXiYXE+VkjRl14WjbrZ4qcnW2xjkdlQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=XeuiagVYcFFiDOSbfG+wMwIAJPTzC8gVRzjpkvT/2Edo8uky678y4qLeDAZ/8SkI/zPhcJqoH5hyY1KVodcXgS2xNVrq1DTLL5oupedq7rA/Vwe1kLzZXn18JKiJcvaJaXLviy2G7wjyETvG2d0iGx9guCIHPH90xQBGPdhHETo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bulatov.me; spf=pass smtp.mailfrom=bulatov.me; dkim=pass (2048-bit key) header.d=bulatov.me header.i=@bulatov.me header.b=pe7N+CcG; arc=none smtp.client-ip=80.241.56.161
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bulatov.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bulatov.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bulatov.me header.i=@bulatov.me header.b="pe7N+CcG"
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4W5W5g100Zz9sWZ;
	Fri, 21 Jun 2024 23:41:43 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bulatov.me; s=MBO0001;
	t=1719006103;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pJ5RPDlWJJPxSn8S3MhOFDdD6TAR4WCEoxBzxf5RRYE=;
	b=pe7N+CcG9h5AZmlwPSKHrk7+E8PZPm2qSBnChvtZY/UKxx8BMQN+c0INu/TYX88xAhfYen
	0gao1n3sBf3Eqm/QE6y+HXKwTlnx4ONBzrJPiWa7nBLvMv5gReAXK2ixBa44/SA/fiToWP
	r+QGwIWdc3BogtuleUosWzdf5X8Qjitr/Nxs7mb7us3ubvA8WHD/eUpbolM03/qBBy7pW9
	sSFQAAmUmyhR4mAls6fzII/s/cp12zG1QiO1WbSuzpzATahglSoVHQ8Y6ewI6Ek1IJr+VZ
	Ta9XFY5/fLhpBCWNls21+/D+5b1NAKlASga7EnBBKe74oyqdoU6wSQdP64kTgw==
From: Oleg Bulatov <oleg@bulatov.me>
To: kbd@lists.linux.dev
Cc: Oleg Bulatov <oleg@bulatov.me>
Subject: [PATCH] libkeymap: dump action codes for keycode 0
Date: Fri, 21 Jun 2024 23:41:09 +0200
Message-ID: <20240621214116.209379-1-oleg@bulatov.me>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4W5W5g100Zz9sWZ

Keymaps in mac/* use keycode 0. For example, mac-qwerty-layout has the
following definition:

    keycode 0 =3D a

Therefore, dumpkeys should print definitions starting from 0, not 1.

Signed-off-by: Oleg Bulatov <oleg@bulatov.me>
---
 src/libkeymap/dump.c                          |  4 +--
 .../dumpkeys-fulltable/mac-qwerty-layout.map  | 28 +++++++++++++++++++
 .../dumpkeys-fulltable/ruwin_cplk-UTF-8.map   |  1 +
 tests/libkeymap.at                            |  9 ++++++
 4 files changed, 40 insertions(+), 2 deletions(-)
 create mode 100644 tests/data/dumpkeys-fulltable/mac-qwerty-layout.map

diff --git a/src/libkeymap/dump.c b/src/libkeymap/dump.c
index 4dee51b..499cafd 100644
--- a/src/libkeymap/dump.c
+++ b/src/libkeymap/dump.c
@@ -429,7 +429,7 @@ void lk_dump_keys(struct lk_ctx *ctx, FILE *fd, lk_tabl=
e_shape table, char numer
 		if (!(j !=3D ja && lk_map_exists(ctx, j) && lk_map_exists(ctx, ja)))
 			continue;
=20
-		for (i =3D 1; i < NR_KEYS; i++) {
+		for (i =3D 0; i < NR_KEYS; i++) {
 			int buf0, buf1, type;
=20
 			buf0 =3D lk_get_key(ctx, j, i);
@@ -455,7 +455,7 @@ void lk_dump_keys(struct lk_ctx *ctx, FILE *fd, lk_tabl=
e_shape table, char numer
 not_alt_is_meta:
 no_shorthands:
=20
-	for (i =3D 1; i < NR_KEYS; i++) {
+	for (i =3D 0; i < NR_KEYS; i++) {
 		all_holes =3D 1;
=20
 		for (j =3D 0; j < keymapnr; j++) {
diff --git a/tests/data/dumpkeys-fulltable/mac-qwerty-layout.map b/tests/da=
ta/dumpkeys-fulltable/mac-qwerty-layout.map
new file mode 100644
index 0000000..8313b0c
--- /dev/null
+++ b/tests/data/dumpkeys-fulltable/mac-qwerty-layout.map
@@ -0,0 +1,28 @@
+keymaps 0
+alt_is_meta
+keycode   0 =3D a=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   1 =3D s=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   2 =3D d=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   3 =3D f=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   4 =3D h=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   5 =3D g=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   6 =3D z=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   7 =3D x=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   8 =3D c=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode   9 =3D v=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  11 =3D b=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  12 =3D q=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  13 =3D w=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  14 =3D e=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  15 =3D r=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  16 =3D y=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  17 =3D t=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  31 =3D o=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  32 =3D u=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  34 =3D i=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  35 =3D p=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  37 =3D l=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  38 =3D j=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  40 =3D k=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  45 =3D n=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
+keycode  46 =3D m=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
diff --git a/tests/data/dumpkeys-fulltable/ruwin_cplk-UTF-8.map b/tests/dat=
a/dumpkeys-fulltable/ruwin_cplk-UTF-8.map
index 80c6672..625b76a 100644
--- a/tests/data/dumpkeys-fulltable/ruwin_cplk-UTF-8.map
+++ b/tests/data/dumpkeys-fulltable/ruwin_cplk-UTF-8.map
@@ -1,4 +1,5 @@
 keymaps 0-255
+keycode   0 =3D 0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200=20=20=20=20=20=20=20=20=20=20
 keycode   1 =3D 0x001b           0x001b           0x001b           0x001b =
          0x0200           0x0200           0x0200           0x0200        =
   0x081b           0x0200           0x081b           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200=20=20=20=20=20=20=20=20=20=20
 keycode   2 =3D 0x0031           0x0021           0x0031           0x0021 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0831           0x0821           0x0831           0x0821           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200=20=20=20=20=20=20=20=20=20=20
 keycode   3 =3D 0x0032           0x0040           0x0032           0x0022 =
          0x0000           0x0200           0x0000           0x0200        =
   0x0832           0x0840           0x0832           0x0840           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200           0x0200           0x0200           0x0200           0x020=
0           0x0200           0x0200           0x0200           0x0200      =
     0x0200           0x0200           0x0200           0x0200           0x=
0200           0x0200           0x0200           0x0200           0x0200   =
        0x0200           0x0200           0x0200           0x0200          =
 0x0200           0x0200           0x0200           0x0200           0x0200=
           0x0200           0x0200           0x0200           0x0200       =
    0x0200           0x0200           0x0200           0x0200           0x0=
200           0x0200           0x0200           0x0200           0x0200    =
       0x0200           0x0200           0x0200           0x0200           =
0x0200           0x0200           0x0200           0x0200           0x0200 =
          0x0200           0x0200           0x0200           0x0200        =
   0x0200           0x0200           0x0200           0x0200           0x02=
00           0x0200           0x0200           0x0200           0x0200     =
      0x0200           0x0200           0x0200           0x0200           0=
x0200           0x0200           0x0200           0x0200           0x0200  =
         0x0200           0x0200           0x0200           0x0200         =
  0x0200=20=20=20=20=20=20=20=20=20=20
diff --git a/tests/libkeymap.at b/tests/libkeymap.at
index 929d1cc..a7f8ccc 100644
--- a/tests/libkeymap.at
+++ b/tests/libkeymap.at
@@ -147,6 +147,15 @@ AT_CHECK([$abs_builddir/helpers/libkeymap-dumpkeys $ab=
s_srcdir/data/dumpkeys-ful
 	[0], [expout])
 AT_CLEANUP
=20
+AT_SETUP([test 25 (keycode 0)])
+AT_KEYWORDS([libkeymap unittest])
+cp -f -- \
+	"$abs_srcdir/data/dumpkeys-fulltable/mac-qwerty-layout.map" \
+	expout
+AT_CHECK([$abs_builddir/helpers/libkeymap-dumpkeys $abs_srcdir/data/dumpke=
ys-fulltable/mac-qwerty-layout.map DEFAULT FALSE],
+	[0], [expout])
+AT_CLEANUP
+
 AT_SETUP([binary keymap (us.map)])
 AT_KEYWORDS([libkeymap unittest])
 AT_SKIP_IF([ test "$(arch)" !=3D "x86_64" ])
--=20
2.44.2

