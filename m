Received: from out-188.mta0.migadu.com (out-188.mta0.migadu.com [91.218.175.188])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA8B188703
	for <kbd@lists.linux.dev>; Fri, 27 Sep 2024 23:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=91.218.175.188
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727478472; cv=none; b=noot/IGmSbb0vglFLyoWmrQWsZvEHZmyFVLM12DG5xsNK9YlGSRuYZmO+rlNNGYnw7O4cmk//BpoOFXBFqCu2bpyx95o1yv06ZlYFs81SIz41y/ccN+VyIeF42NUCVM7m/pev1c+GIJVfXmUGNjxnZJTg3YGXbRhcH3xtxMYuzA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727478472; c=relaxed/simple;
	bh=apnrmAvqR8Q4wG5aHdSpwK1ZbEKPmFiKaVO0EJTRLig=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Nsw96lyKup7hMc19whawVPWAVO69YMXPWw417vUEBiov3xs7bVcawwdMNKBtYu5/h8dV3lZL3F9+nePeDCOP8ouj/BV0hFR8Lt+cRJikn+FjqyRJPm7Ze2BVKaEl9nzU1BgyVgCV/sGzZ4iUPp90e8MZjA5Y5PiX4D7SthyADE8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=AtV5ZxjM; arc=none smtp.client-ip=91.218.175.188
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="AtV5ZxjM"
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1727478464;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9kpLxs3TChbRFdf4k3NxOEA0QEmaoGVcLCzlqnLMguU=;
	b=AtV5ZxjM7x/D16hvX+7nF9mv1EqvwCt6pPl9GGUJjkLEmvU0vTKP0t7RWuP+TU++XnfifG
	MZM4TtMn2030IsK5sqj6NAfBvOFA3IYLcV5fLeLT6V6DNVbVDaEhs13VUcLoSAlZw8nBTa
	333662wcRQjxIyVyHHO96/xcUTGHQ7roZUo2629r2N5BunpRSnh147dzKRAJEymGfKWz5s
	LM2uFkCQ0LouVKEoWv3yI19RaJV+k+xq9yO0nk92lo8FRGz7PPNg85IhsnuePXBS67lYcI
	0H0Uy4AadyEOHY+VArt2Ka/F/3EAYIaYgkl2u7pjRV4zxepDHN8CqFao1PdXOA==
From: Callum Andrew <contact@candrew.net>
To: kbd@lists.linux.dev
Cc: Callum Andrew <contact@candrew.net>
Subject: [PATCH] Update Colemak-DH keymaps with upstream changes
Date: Sat, 28 Sep 2024 09:06:42 +1000
Message-ID: <20240927230712.8364-1-contact@candrew.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Migadu-Flow: FLOW_OUT

- Make Wide Mod mappings consistent with specification
- Rename from mod-dh (the name of the project) to colemak-dh (the name
  of the layout)
---
 ...-dh-ansi-us-awing.map => colemak-dh-ansi-us-awing.map} | 0
 ...-us-fatz-wide.map => colemak-dh-ansi-us-fatz-wide.map} | 4 ++--
 ...od-dh-ansi-us-fatz.map => colemak-dh-ansi-us-fatz.map} | 0
 ...od-dh-ansi-us-wide.map => colemak-dh-ansi-us-wide.map} | 4 ++--
 .../{mod-dh-ansi-us.map => colemak-dh-ansi-us.map}        | 0
 ...{mod-dh-iso-uk-wide.map => colemak-dh-iso-uk-wide.map} | 8 ++++----
 .../colemak/{mod-dh-iso-uk.map => colemak-dh-iso-uk.map}  | 0
 ...{mod-dh-iso-us-wide.map => colemak-dh-iso-us-wide.map} | 8 ++++----
 .../colemak/{mod-dh-iso-us.map => colemak-dh-iso-us.map}  | 0
 .../{mod-dh-matrix-us.map => colemak-dh-matrix-us.map}    | 0
 10 files changed, 12 insertions(+), 12 deletions(-)
 rename data/keymaps/i386/colemak/{mod-dh-ansi-us-awing.map => colemak-dh-ansi-us-awing.map} (100%)
 rename data/keymaps/i386/colemak/{mod-dh-ansi-us-fatz-wide.map => colemak-dh-ansi-us-fatz-wide.map} (97%)
 rename data/keymaps/i386/colemak/{mod-dh-ansi-us-fatz.map => colemak-dh-ansi-us-fatz.map} (100%)
 rename data/keymaps/i386/colemak/{mod-dh-ansi-us-wide.map => colemak-dh-ansi-us-wide.map} (97%)
 rename data/keymaps/i386/colemak/{mod-dh-ansi-us.map => colemak-dh-ansi-us.map} (100%)
 rename data/keymaps/i386/colemak/{mod-dh-iso-uk-wide.map => colemak-dh-iso-uk-wide.map} (94%)
 rename data/keymaps/i386/colemak/{mod-dh-iso-uk.map => colemak-dh-iso-uk.map} (100%)
 rename data/keymaps/i386/colemak/{mod-dh-iso-us-wide.map => colemak-dh-iso-us-wide.map} (94%)
 rename data/keymaps/i386/colemak/{mod-dh-iso-us.map => colemak-dh-iso-us.map} (100%)
 rename data/keymaps/i386/colemak/{mod-dh-matrix-us.map => colemak-dh-matrix-us.map} (100%)

diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map b/data/keymaps/i386/colemak/colemak-dh-ansi-us-awing.map
similarity index 100%
rename from data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
rename to data/keymaps/i386/colemak/colemak-dh-ansi-us-awing.map
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map b/data/keymaps/i386/colemak/colemak-dh-ansi-us-fatz-wide.map
similarity index 97%
rename from data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
rename to data/keymaps/i386/colemak/colemak-dh-ansi-us-fatz-wide.map
index d77bde0..0dae32b 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
+++ b/data/keymaps/i386/colemak/colemak-dh-ansi-us-fatz-wide.map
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
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map b/data/keymaps/i386/colemak/colemak-dh-ansi-us-fatz.map
similarity index 100%
rename from data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
rename to data/keymaps/i386/colemak/colemak-dh-ansi-us-fatz.map
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map b/data/keymaps/i386/colemak/colemak-dh-ansi-us-wide.map
similarity index 97%
rename from data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
rename to data/keymaps/i386/colemak/colemak-dh-ansi-us-wide.map
index 34cd97a..ea8d47c 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
+++ b/data/keymaps/i386/colemak/colemak-dh-ansi-us-wide.map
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
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us.map b/data/keymaps/i386/colemak/colemak-dh-ansi-us.map
similarity index 100%
rename from data/keymaps/i386/colemak/mod-dh-ansi-us.map
rename to data/keymaps/i386/colemak/colemak-dh-ansi-us.map
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map b/data/keymaps/i386/colemak/colemak-dh-iso-uk-wide.map
similarity index 94%
rename from data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
rename to data/keymaps/i386/colemak/colemak-dh-iso-uk-wide.map
index c3879e6..2b89894 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
+++ b/data/keymaps/i386/colemak/colemak-dh-iso-uk-wide.map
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
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk.map b/data/keymaps/i386/colemak/colemak-dh-iso-uk.map
similarity index 100%
rename from data/keymaps/i386/colemak/mod-dh-iso-uk.map
rename to data/keymaps/i386/colemak/colemak-dh-iso-uk.map
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map b/data/keymaps/i386/colemak/colemak-dh-iso-us-wide.map
similarity index 94%
rename from data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
rename to data/keymaps/i386/colemak/colemak-dh-iso-us-wide.map
index 1bf157b..5058603 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
+++ b/data/keymaps/i386/colemak/colemak-dh-iso-us-wide.map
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
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us.map b/data/keymaps/i386/colemak/colemak-dh-iso-us.map
similarity index 100%
rename from data/keymaps/i386/colemak/mod-dh-iso-us.map
rename to data/keymaps/i386/colemak/colemak-dh-iso-us.map
diff --git a/data/keymaps/i386/colemak/mod-dh-matrix-us.map b/data/keymaps/i386/colemak/colemak-dh-matrix-us.map
similarity index 100%
rename from data/keymaps/i386/colemak/mod-dh-matrix-us.map
rename to data/keymaps/i386/colemak/colemak-dh-matrix-us.map
-- 
2.45.2

