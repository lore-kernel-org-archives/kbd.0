Received: from out-182.mta1.migadu.com (out-182.mta1.migadu.com [95.215.58.182])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DE15381E
	for <kbd@lists.linux.dev>; Sat, 21 Sep 2024 13:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=95.215.58.182
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1726926485; cv=none; b=czJPKliEf19hnfpKVD76P35e84F5vmLszE8PorIV7l1GmxgjIhjZ8lBqAv/p4u0cB3VFLVAGYEuUFVnojjp41WyIBGzKZgUK9EAjRUajrwjwaj68cGhSMDWT+3Ijif8E8poqTk22shmZAi+1CfJ1Il5tbrplNiwlEpOAZ7dhrtA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1726926485; c=relaxed/simple;
	bh=iexoGc5abTTx0qRp6Kn4jS0xjYtMQI55XGnwP13NmWY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=BN9Dc8Xqe1VSngMK3MTB/KtRbKz+oCLR/n9KQpsYivczXwSNIm9zdp1wvTHHwkvJ58xuwV89YXDVpn/sNUDoPNjWSyppnqkLzl/s08MrxNPRanDd87XNjR1cRiRSAVW/7a+5H5v0Tdj5Nx9OML98OBUGs7q/7BIUSJayhHG7KcU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=dPfD+H6P; arc=none smtp.client-ip=95.215.58.182
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="dPfD+H6P"
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1726926478;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vnwIdBUg2nekZuTquradC8YZrOZFrYwhfPKD4BVErIM=;
	b=dPfD+H6PEoCYKtfyhnJlY9imCvNc8pqZ1rjxO/bBWhLyP4ZusC+ByFFZy6xWnwayausqPW
	zVb11FhtCSKPBYGrDpfIqi9UwkvX38Lg8+iUHBc9qCe3ElEKnDb8mvvJr1wePL3Z+7xCW8
	C2tFoZUc+P01CVe6onBH8SK7GM9YBxdxnU3R3Da59d52bodOZzFetSFu5coQg40UCbFspQ
	hQ6b+82ZYAW3EVyRSmDk1X4GOjGZYnpU0FYPTZHn1hZJ6w1ow1JgaPa2dnNdFIwzNejMYo
	SdtozTyIYRMfL3t8KsRkFQ616lNF5ikgW1UiJAhEDB10zWcJ82d6Rlz0j646ww==
From: Callum Andrew <contact@candrew.net>
To: kbd@lists.linux.dev
Cc: Callum Andrew <contact@candrew.net>
Subject: [PATCH] Update Colemak-DH keymaps to keep CapsLock unchanged
Date: Sat, 21 Sep 2024 23:47:13 +1000
Message-ID: <20240921134731.13022-1-contact@candrew.net>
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
 data/keymaps/i386/colemak/mod-dh-iso-uk.map            | 2 +-
 data/keymaps/i386/colemak/mod-dh-iso-us-wide.map       | 4 ++--
 data/keymaps/i386/colemak/mod-dh-iso-us.map            | 4 ++--
 data/keymaps/i386/colemak/mod-dh-matrix-us.map         | 4 ++--
 10 files changed, 19 insertions(+), 19 deletions(-)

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
index 71779db..314428b 100644
--- a/data/keymaps/i386/colemak/mod-dh-iso-uk.map
+++ b/data/keymaps/i386/colemak/mod-dh-iso-uk.map
@@ -63,7 +63,7 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
 
 keycode  57  =  space         space        space            nobreakspace   nul
 
-! Remove this line if you want caps lock unmodified
+! Uncomment to set CapsLock key to Backspace
 keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
 
 keycode   1 = Escape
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

