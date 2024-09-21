Received: from out-176.mta1.migadu.com (out-176.mta1.migadu.com [95.215.58.176])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2225381E
	for <kbd@lists.linux.dev>; Sat, 21 Sep 2024 13:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=95.215.58.176
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1726926815; cv=none; b=jzVPhDjbxY+bQUUDQ8xzBqZjy86GoKKMih1+NJViJ3xbRfIyA0I3ngFpMg0zPEfi7FtBbWKYPvMTjh/dKj6jiDLni2IJyzQ8A4j1922t7gPSn3Mbyge0imRqspvgsO84nf+yVZ1N1ApTIyFqCdAgsrXo9tkPGzVUTHFWDyndtt0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1726926815; c=relaxed/simple;
	bh=XeLTfdMWW/gkoqlxxXJj/NUfuwJqkWW7+VX32j06AlM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=T8/4kh6/5h2fkRO5XbG7GhEDHzbE1xcOocy4rtyshSiRzNaOdKD5prh5iw7HFtS/vHXVa8a7S0+ikDvjF7fkuCGIBF4ce27k2tlWv90Vy4cvS9uTMeEA5ML0zrVAbjJvimK5yCllJCQl0uQRfjaCXmV6Kseb30GMCxTtUB6EcMY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=phNraCTO; arc=none smtp.client-ip=95.215.58.176
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="phNraCTO"
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1726926809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pHg/LUA2CKOAliKCaH1y4ZvI9O6xzyV9JX63GWvbw2I=;
	b=phNraCTOi2D0+ie7BdGCwZRliyfxmrkhkGy45AtIs2TXC0H7AqTwZUSYZL/wSAEao6F71s
	g1SdSd6DURsOmDAcvGCV0zLrejII6eSHXlNZ5KF9kYUV7u7BuBPa+9fU37Czt1g7mhTNiO
	o6Fu/X8xPYW3Vih3qzhO+bp/z4vAQEmOVZp0FNnUt/LkJf+vJrI+Wrj4hYDH9ap2C47Zwa
	MdNH3M7+fp1sXOUPLydDFU1e/3L+oO1b649IBCgA9CJ+2u273L0OHqMecmO+rA9/t/ZS09
	HoKkoC2PED9m7aHnq6Eu8Fuz0AuDGNFtvDg7TmQ3emXObgBL8rYcybpo0gaLQg==
From: Callum Andrew <contact@candrew.net>
To: kbd@lists.linux.dev
Cc: Callum Andrew <contact@candrew.net>
Subject: [PATCH v2] Update Colemak-DH keymaps to keep CapsLock unchanged
Date: Sat, 21 Sep 2024 23:52:26 +1000
Message-ID: <20240921135317.13792-1-contact@candrew.net>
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

