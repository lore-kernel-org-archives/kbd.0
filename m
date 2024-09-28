Received: from out-182.mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1734FC19
	for <kbd@lists.linux.dev>; Sat, 28 Sep 2024 01:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=91.218.175.182
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727486997; cv=none; b=FHukKdCkxvQUw+h2kZtAsy3yjFOom8+sCRF/OwQ8S1fnWWzUl0IdPU3aD49+6crUZ0L+MDwHynGLnH3XtXK21B8V8SyzPT4UDfBRMmpwXOr/7IeSJO34X7FcLFG0TC0VdZAlpx/peini5MAMJtZUk7apvHHmhPI43i6Rvd9Kyg4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727486997; c=relaxed/simple;
	bh=W8xR5iG89NPzmFCLP5t9wWi9GTIXOOqgvDEENeGSeJ0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ixihK7XN72v4wK6Rsbm8oNVlEwqN91XCk0exIIg5maVd7t3Bc+YnKm4u+UJN19mVtyrRFImc3w3hmpCJS/NvmAXfYv86sfgw0e6q0y0zsn3YWCEgbY1/6n+ikmTdGul/DMBu9XHxfFdtxjl92CjIkX2PPNq+5IMvyeg8b1xikjY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=Z3YJF0nT; arc=none smtp.client-ip=91.218.175.182
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="Z3YJF0nT"
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1727486989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ObcfJ/wnALfn9Kx0FU/p5ahx85C4y6xxJNRQEQ1UNGU=;
	b=Z3YJF0nTngVKsU9w51fFLntDQ3PxMFPlD/0gq/+Xj6DO1EIcZN5oaTGXdTVTqmEPSIAXKI
	d4YoKje6z+KIW4cgYS7xzqedSCJLTy/0tudXSwbN3McoG5buS8dOK6v3S6gGyH5uiitmOk
	TOa+vnOApLi9TZx78tCUutCMaqfQKx2fun6fG0u7eN3keZY0zvrAfrIozzQpRHK4yHgc7G
	JSCfL35y4oSYPvnIlMfvSWkxdZVqVpNca1eTLUDUMN8BDZSEOhS+RfM983UpW+yJNZPLmg
	oAEJi6K4mcSAddY8Ukdr94VY52H36H0xdk4oH5XjjDamtOIyAofzfP/Q2igjJg==
From: Callum Andrew <contact@candrew.net>
To: kbd@lists.linux.dev
Cc: Callum Andrew <contact@candrew.net>
Subject: [PATCH v2] Update Colemak-DH keymaps with upstream changes
Date: Sat, 28 Sep 2024 11:29:34 +1000
Message-ID: <20240928012936.22351-1-contact@candrew.net>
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

Signed-off-by: Callum Andrew <contact@candrew.net>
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

