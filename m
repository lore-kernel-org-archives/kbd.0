Received: from out-172.mta0.migadu.com (out-172.mta0.migadu.com [91.218.175.172])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B74C14F119
	for <kbd@lists.linux.dev>; Sat, 28 Sep 2024 09:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=91.218.175.172
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727517227; cv=none; b=cR4O9hzu1zAH+qTpv7PpWFCSn1mgcVGoFKqC+BTFhiomPgU+d20Bk4OzJIQGEdys34C3AkrlQA/S1C0UJrrz7FO1Kt9OEaXWrl85WsVhezwHf80tNKf6JTiNUzszPr9PO4cQu7eKH/dCPPRv/jJ6+iLTCuoT0qkFF19vQvhVSVg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727517227; c=relaxed/simple;
	bh=bvalW/OaZl5BXvc16X6FWh1T9euqdqd3K28alyKLG2E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Fvrwyh53FmJIEBORvuXfCakNmX7B+xnGOyzMZWuOGYz++1a5V5pOedfPKGXvYtKpMrauV8XxrFT5sUcrA3qyd7muLhr41PLqBOFxvzioFVWu4Hlx5yD183ep2doYzoSgfdwF6BWCU89rrqE521Di+WgVarN2hRUb5fvhhlLsIQM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=ROhjymQ+; arc=none smtp.client-ip=91.218.175.172
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="ROhjymQ+"
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1727517221;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wbZFSYIPznw0h23hcXy264kV3lFbEKezffT9ScZJaAE=;
	b=ROhjymQ+o1yTSlhv+UZGKGg24Qx65h+feBKHdIr2++BEDXJQ0Zvt5JBoFEYwbpV5Zs+r+0
	7TJnnwIlSK9jQxZyOBWfbz+ebBtwwET/pxEq5YgVoDhwvkr0Hh01zvpU8wei07WZGml6ft
	adVOfK0GcPUZYJuJRvg9zeRJOYwbpSWRn4ADIKbRJNOIvVUiqxxI6RSla3IS1QWNfkh1Sp
	63bxC01B0q5zy2AU9VkCgwIhfO5ioCSciuQfsPaJQShkR0eYE+tURI95EQ0eVSIFcmLIhn
	MK5/cs+Zv9atK17mPRYSuCurfYUS+u6xx2RB5nubri/QScWz+K66dRR+KfbjWA==
From: Callum Andrew <contact@candrew.net>
To: kbd@lists.linux.dev
Cc: Callum Andrew <contact@candrew.net>
Subject: [PATCH v3] Update Colemak-DH keymaps with upstream changes
Date: Sat, 28 Sep 2024 19:53:26 +1000
Message-ID: <20240928095328.23259-1-contact@candrew.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Migadu-Flow: FLOW_OUT

Make Wide Mod mappings consistent with layout specification

Signed-off-by: Callum Andrew <contact@candrew.net>
---
 data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map | 4 ++--
 data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map      | 4 ++--
 data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map       | 8 ++++----
 data/keymaps/i386/colemak/mod-dh-iso-us-wide.map       | 8 ++++----
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
index d77bde0..0dae32b 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
@@ -15,8 +15,8 @@ keycode  3   =  two           at           masculine        twosuperior    nul
 keycode  4   =  three         numbersign   ordfeminine      threesuperior  Escape
 keycode  5   =  four          dollar       cent             sterling       Control_backslash
 keycode  6   =  five          percent      euro             yen            Control_bracketright
-keycode  7   =  equal         plus         multiply         division
-keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  8   =  equal         plus         multiply         division
 keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
 keycode  10  =  eight         asterisk     thorn            THORN          Delete
 keycode  11  =  nine          parenleft    asciitilde       asciitilde
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
index 34cd97a..ea8d47c 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
@@ -15,8 +15,8 @@ keycode  3   =  two           at           masculine        twosuperior    nul
 keycode  4   =  three         numbersign   ordfeminine      threesuperior  Escape
 keycode  5   =  four          dollar       cent             sterling       Control_backslash
 keycode  6   =  five          percent      euro             yen            Control_bracketright
-keycode  7   =  equal         plus         multiply         division
-keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  8   =  equal         plus         multiply         division
 keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
 keycode  10  =  eight         asterisk     thorn            THORN          Delete
 keycode  11  =  nine          parenleft    asciitilde       asciitilde
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
index c3879e6..2b89894 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
@@ -15,8 +15,8 @@ keycode  3   =  two           quotedbl     masculine        twosuperior    nul
 keycode  4   =  three         sterling     ordfeminine      threesuperior  Escape
 keycode  5   =  four          dollar       cent             sterling       Control_backslash
 keycode  6   =  five          percent      euro             yen            Control_bracketright
-keycode  7   =  equal         plus         multiply         division
-keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  8   =  equal         plus         multiply         division
 keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
 keycode  10  =  eight         asterisk     thorn            THORN          Delete
 keycode  11  =  nine          parenleft    asciitilde       asciitilde
@@ -34,7 +34,7 @@ keycode  23  =  l             L            asciitilde       asciitilde     Contr
 keycode  24  =  u             U            uacute           Uacute         Control_u
 keycode  25  =  y             Y            udiaeresis       Udiaeresis     Control_y
 keycode  26  =  semicolon     colon        odiaeresis       Odiaeresis
-keycode  27  =  numbersign    asciitilde   dead_circumflex  asciitilde
+keycode  27  =  slash         question     questiondown     asciitilde
 keycode  43  =  apostrophe    at           otilde           Otilde
 
 keycode  30  =  a             A            aacute           Aacute         Control_a
@@ -55,7 +55,7 @@ keycode  45  =  c             C            ccedilla         Ccedilla       Contr
 keycode  46  =  d             D            dead_diaeresis   asciitilde     Control_d
 keycode  47  =  v             V            oe               OE             Control_v
 keycode  48  =  backslash     bar          asciitilde       asciitilde     Control_backslash
-keycode  49  =  slash         question     questiondown     asciitilde     Delete
+keycode  49  =  numbersign    asciitilde   dead_circumflex  asciitilde
 keycode  50  =  k             K            asciitilde       asciitilde     Control_k
 keycode  51  =  h             H            asciitilde       asciitilde     Control_h
 keycode  52  =  comma         less         dead_cedilla     asciitilde
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
index 1bf157b..5058603 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
@@ -15,8 +15,8 @@ keycode  3   =  two           at           masculine        twosuperior    nul
 keycode  4   =  three         numbersign   ordfeminine      threesuperior  Escape
 keycode  5   =  four          dollar       cent             sterling       Control_backslash
 keycode  6   =  five          percent      euro             yen            Control_bracketright
-keycode  7   =  equal         plus         multiply         division
-keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
+keycode  8   =  equal         plus         multiply         division
 keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
 keycode  10  =  eight         asterisk     thorn            THORN          Delete
 keycode  11  =  nine          parenleft    asciitilde       asciitilde
@@ -34,7 +34,7 @@ keycode  23  =  l             L            asciitilde       asciitilde     Contr
 keycode  24  =  u             U            uacute           Uacute         Control_u
 keycode  25  =  y             Y            udiaeresis       Udiaeresis     Control_y
 keycode  26  =  semicolon     colon        odiaeresis       Odiaeresis
-keycode  27  =  numbersign    asciitilde   dead_circumflex  asciitilde
+keycode  27  =  slash         question     questiondown     asciitilde
 keycode  43  =  apostrophe    quotedbl     otilde           Otilde
 
 keycode  30  =  a             A            aacute           Aacute         Control_a
@@ -55,7 +55,7 @@ keycode  45  =  c             C            ccedilla         Ccedilla       Contr
 keycode  46  =  d             D            dead_diaeresis   asciitilde     Control_d
 keycode  47  =  v             V            oe               OE             Control_v
 keycode  48  =  backslash     bar          asciitilde       asciitilde     Control_backslash
-keycode  49  =  slash         question     questiondown     asciitilde     Delete
+keycode  49  =  numbersign    asciitilde   dead_circumflex  asciitilde
 keycode  50  =  k             K            asciitilde       asciitilde     Control_k
 keycode  51  =  h             H            asciitilde       asciitilde     Control_h
 keycode  52  =  comma         less         dead_cedilla     asciitilde
-- 
2.45.2

