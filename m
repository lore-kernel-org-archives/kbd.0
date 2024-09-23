Received: from out-180.mta1.migadu.com (out-180.mta1.migadu.com [95.215.58.180])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E728C06
	for <kbd@lists.linux.dev>; Mon, 23 Sep 2024 23:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=95.215.58.180
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727133697; cv=none; b=i1Ss9xLRqzyny1T/7CFk5Aji5NAPB/YbTv6s+rdT0wH20QfPKgCQxv2AIxLS52oUUEaS1aEn2yVhyrhMI5ThkosAe/RmtlUm1Q23rGD6TIz+tVxOOvuN5sGBtEAIVH658BqV6krHQE0/WzoeqrKnw6koTNdoMiytoEufPcGJPqc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727133697; c=relaxed/simple;
	bh=NkanUz0Cyvvjl6WftxRPBszrsKfgH0Y0+rDJ9ZQguHU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=rWiHlWfiy688r+Db4rVywlFDLl1oVH0/AC7JJjrLuA7GuLkRUF/WcV2xC2u4ocQSBoPrVjFEWT51LMW73d/kHCJbCgnbr6NecaZ2mn398EWizE+QTOEtFmKp4NzWNsUJuWiEU0CiroOz3blSE/5KSPWdD5Cj/va5fJn14W9pNFQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=hh3zlcns; arc=none smtp.client-ip=95.215.58.180
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="hh3zlcns"
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1727133689;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rngIBNeHk2azPeo0S3atgPn2kLCCu4DoYWDmLr2b1QM=;
	b=hh3zlcnsrxnDPxzpuE2AESM2af7FvnGxIcEm0PeHIh6VB3An0cpWZwhC54Sh0u4IIrliOE
	OyLTlG4cyfWI3q6DqRoO/pKsXG4v/VZr47ssMIAS97E2ATzFqEO74up787iGYcVMvFbyao
	ysNyUP1EtrAtY52SDA+6DR40hPzAz6hP+ukVee/DqqKAVznM2xaD8DnSt5B17dThszG1me
	EuWj5Y6BbRvWjFszD2giArJFmUKLgFFxNNvrMskUImePSkEb6a+xWTGnlgCWySdB0yHnE5
	frLIKcUB7Ch6Tyj5vV7s3mDWSFbEVVlRsvzkhp11EZCFrZNZtdDwPNxMr/Rwww==
From: Callum Andrew <contact@candrew.net>
To: kbd@lists.linux.dev
Cc: Callum Andrew <contact@candrew.net>
Subject: [PATCH v3] Update Colemak-DH keymaps to keep CapsLock unchanged
Date: Tue, 24 Sep 2024 09:21:07 +1000
Message-ID: <20240923232113.5242-1-contact@candrew.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Migadu-Flow: FLOW_OUT

Keep CapsLock key as CapsLock by default.
This is the default behaviour in the Colemak-DH specification
(https://colemakmods.github.io/mod-dh/keyboards.html)
and the Colemak-DH author has given the OK to the same change in XKB
(https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/merge_requests/756#note_2578777)

Signed-off-by: Callum Andrew <contact@candrew.net>
---
 data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map     | 4 ++--
 data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map | 4 ++--
 data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map      | 4 ++--
 data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map      | 4 ++--
 data/keymaps/i386/colemak/mod-dh-ansi-us.map           | 4 ++--
 data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map       | 4 ++--
 data/keymaps/i386/colemak/mod-dh-iso-uk.map            | 4 ++--
 data/keymaps/i386/colemak/mod-dh-iso-us-wide.map       | 4 ++--
 data/keymaps/i386/colemak/mod-dh-iso-us.map            | 4 ++--
 data/keymaps/i386/colemak/mod-dh-matrix-us.map         | 4 ++--
 10 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
index 8c895e8..9374927 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
@@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
index b9aa128..d77bde0 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
@@ -65,8 +65,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
 keycode  56  =  Shift
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
index 5b42d0c..fe60a64 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
@@ -65,8 +65,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
 keycode  56  =  Shift
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
index c09692d..34cd97a 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
@@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us.map b/data/keymaps/i386/colemak/mod-dh-ansi-us.map
index ee2a8f8..e31440e 100644
--- a/data/keymaps/i386/colemak/mod-dh-ansi-us.map
+++ b/data/keymaps/i386/colemak/mod-dh-ansi-us.map
@@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
index 6209d84..c3879e6 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
@@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk.map b/data/keymaps/i386/colemak/mod-dh-iso-uk.map
index 71779db..37d8b66 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-uk.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-uk.map
@@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
index 998e779..1bf157b 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
@@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us.map b/data/keymaps/i386/colemak/mod-dh-iso-us.map
index 0e55dee..353ab63 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-us.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-us.map
@@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
diff --git a/data/keymaps/i386/colemak/mod-dh-matrix-us.map b/data/keymaps/i386/colemak/mod-dh-matrix-us.map
index c80d825..2bd94a5 100644
--- a/data/keymaps/i386/colemak/mod-dh-matrix-us.map
+++ b/data/keymaps/i386/colemak/mod-dh-matrix-us.map
@@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
-keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
+! Uncomment to set CapsLock key to Backspace
+! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
 keycode  14 = Delete
-- 
2.45.2

