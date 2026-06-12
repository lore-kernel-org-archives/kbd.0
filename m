Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DEE23AE9B
	for <kbd@lists.linux.dev>; Fri, 12 Jun 2026 01:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.149
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781228941; cv=none; b=IU9K2rdpKe2mikMui0DrU3EhDQ7L7ncIkvkfuN6vCSLFCI2N6Y021j8MVoUC1qSVvvaeRE8/jAr0DU/Qy8oOqsjFqiFdqUIjSoUlI2RtUTxD+poCNRTfWc0zmYBkoEWTwUKM2kD+YHdk2UNUsoXBF4N16hnBMy4zVRyZ8BQixHQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781228941; c=relaxed/simple;
	bh=mAVkIaHY/ST504JFww4210XJ8eQJW5K6Ao53kqXZE00=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=sU+hvC816KLX6A649d81f8KeLoolKaEKlqb0joqMRKCgRk5qY5msK7Z9gOs58B79AtnBBWaJlE1V8QIb9SiumKxHaTnoCLSrx/Zmv+vJlTO8zsYQbLr5IMecBe9FODQnre52HjKvR7O4A4ml4zVO1ZxQPaMFpL/0JV6R3GeJpZk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=lVbpDpvX; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=WGh0FjUv; arc=none smtp.client-ip=103.168.172.149
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="lVbpDpvX";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="WGh0FjUv"
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 9348CEC00F2;
	Thu, 11 Jun 2026 21:48:58 -0400 (EDT)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Thu, 11 Jun 2026 21:48:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1781228938; x=
	1781315338; bh=8Eqi6bx71HUxic9IjM55NuDwdzHBYeucOEDL0GE8K/8=; b=l
	VbpDpvXwoicyvboSLYvFjMZGVn+8rboEFz47toCToJtf5dldhYDnMuX9v2hTfLp3
	fZMrosTXaNVtJpP6cPx7TUpoLLfV1SyEkoRXcPGEq0mDJc7tck6hADVzu7iVenlY
	iAlgvd9xasdxcy6BBpVyIvvBH0pEu3HFKPdju+lqKA4lk+hJ0yJGldv9o6MhTsbm
	aUCiLylHxLchCG+MoXPVpFUSlfqC42R7MAUhlq9AC471qA3ioq2YioWEYvnjeEz/
	+DCC4wypVtd6ZSL68OpNAACvyPGlV9KzoOsiUCr18VOlF6Y27ukRDsoJ+QAMdTB2
	Oo84g0CskJCfOlSoP7FTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1781228938; x=1781315338; bh=8
	Eqi6bx71HUxic9IjM55NuDwdzHBYeucOEDL0GE8K/8=; b=WGh0FjUv0JK6T5ciD
	uUwjkn/jRy7Tc8F8UsXeK6cH9u7v/VFKVTEcZEGQn9rRXDJD7UEz0IoxV9NP+T4F
	aI1Mizq4bcDzsemPeYXD1xFyQOycG+FxPR7ymzCrHdX2C5ldhzXdIXbhnV7OUorr
	RU1uxop5s+lG+rWBLz14cxqP1ORm04IkzCoEBnZR3C6fS5RzxlpXGSIaIc0LfZyO
	ExBFbulAmw79bbPu0uWAGQNWx57smbVaG/EIRpcTlPUEr0oLoXjgIMZoAvu9n+aF
	f+u4jMEDhIRyw7AOH+uIOG+UkyFlmVho28/0z+7Rs04nPMQ8ZVcy9TWBPuYHCXvq
	rhhzA==
X-ME-Sender: <xms:imUrahifQbSfQHSvAEoOq9e1HR0Dshbcod7AWMn0-wD2sgbyd9pekA>
    <xme:imUrasDskwfDGVPQ7Xvjo8kA1UN2V3kvqPOZWHcH5Rooxr5d9mSxQi3TnNc4DWI9g
    ZiUMj3q6c6_hYJaV49xR9YL6Q_ilh6asI5PqZKLDjlmA0cRW1vqdUWd>
X-ME-Received: <xmr:imUrautD-RWfO3ycY1Z1KyIW0-_ATUeTSYx2UUMfDWJTGG-Ih8ERy0IildNuq0Bjl3BU4o346viUdVasF5EJDqiO5XdBqtRAfs9bARP0GzdFMsM>
X-ME-Proxy-Cause: dmFkZTFgnMtqg9bo/z/K4bqWgcksQNwUYE5QmddTqz80EVfx09FhpIOE54yCkKluNnsJ7s
    C32HX4n5pAEEgo912yveEJQ1gLF9JkvzK8bNqdJnVCvdAbp61H9YecHrcjQwwuDvIK5Fb+
    kVjy61G3Q9GI+mHCBeXVvv9Shk3/eYYzO/izdR/qe8f23gz6DKPpPEPNIWwuyFqp6o86m4
    BgW0CWBEWoPdGxr+XQ8fw7oY7h4d1LfNcbs6VIsyJWeAIZbLsf4lmK/h1Hr1VwlKyfsjcB
    dy+dDXI7xINtS8PacKIgS2g0p82TrwU7mdGsIDWlVZUrQzfJMajjQbdpL7AtcAQ1yW10KR
    7AFUUJmbQB8NWJ6U17vqWsqIPWj91WnOSGw1I3HEVJg7+e6xd7Q3KqpAVU2Gd2k1XzyrOT
    szOStgcLVvR5aFRoTNNoQufMsri2J3cD6U3qwE+PEkk7C61heA5uE7SDYGv6d1olNpa7fK
    GQhWxrHVDB0l4PPFTOZq5OIUUN4A6iE/qA+ZK6prLKAEvnCpCLhmPIJm1eiwcoBWrV56Fd
    Y/A3++QzjaAoyaQB6Z4/jifuee2QTj2rHDlPKTYVI3sGpXa5NB/2RIyTmwIuBY/AsqOXkZ
    NpZBxHRZDjaZHfXOmUOy3hvU8C5SuQwfhZk5YXYa1i2t76D4mtkyVxhCVIkg
X-ME-Proxy: <xmx:imUrahZWpdwWdCzMY8j5purkRbCUwex0LmOQRFiuHwxeJcdA9986mA>
    <xmx:imUrahXpy9fzUWzIcHVPjQF46-ggvx158uCIfPmlS4la7bZa8kwB0A>
    <xmx:imUral4HL8jufIOwf6NxdqsBJ-nnNYQ3h_NQVoio8RBjYOSATeIo-w>
    <xmx:imUrashJ4aZkiDcO5MmTuA7z_wpUTP6KKLsg3dhntiHRx0agQmgp9Q>
    <xmx:imUrapTL4haVL6QqZ5oyNKHPiiXvY__WS4cNV1WpCCpGXwRfUZFAs5Xq>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 11 Jun 2026 21:48:58 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id C963B167E1CF;
	Thu, 11 Jun 2026 21:48:57 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH 3/3] keymaps: convert include files to use CSI keysyms
Date: Thu, 11 Jun 2026 21:48:57 -0400
Message-ID: <20260612014857.1668427-4-nico@fluxnic.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260612014857.1668427-1-nico@fluxnic.net>
References: <20260612014857.1668427-1-nico@fluxnic.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Convert the shared keymap include files to use the new Csi_* keysyms
for function keys (F1-F12) and navigation keys (Home, End, Insert,
Delete, PageUp, PageDown). This fixes the long-standing discrepancy
where F1-F5 used non-standard sequences (\e[[A through \e[[E) while
F6 and above used standard CSI sequences.

The Csi_* keysyms automatically encode modifier state into the output
sequence, so explicit shift/control bindings for F13-F36 are no longer
needed and have been removed. The alt/control-alt bindings for console
switching (Console_1 through Console_24) and other special actions
(Scroll_Backward, Scroll_Forward, Boot) are preserved.

Updated files:
  - linux-keys-bare.inc
  - linux-keys-extd.inc
  - linux-with-modeshift-altgr.inc

Legacy versions of these files are preserved as *-legacy.inc for
keymaps that need the old F1-F246 keysym behavior.

Note: Standalone keymaps that don't use these include files (such as
defkeymap.map and various language-specific keymaps) are not updated
and will continue to use the legacy keysyms.

Note: The Csi_* keysyms require Linux kernel 7.1 or later. Keymaps
built from these include files will leave the function and navigation
keys inoperative on older kernels (and loadkeys additionally reports
errors for them on non-Unicode consoles). Systems that must run
pre-7.1 kernels should use the *-legacy.inc include files instead.

Signed-off-by: Nicolas Pitre <nico@fluxnic.net>
---
 .../i386/include/linux-keys-bare-legacy.inc   | 170 ++++++++++++++++++
 data/keymaps/i386/include/linux-keys-bare.inc |  76 +++-----
 .../i386/include/linux-keys-extd-legacy.inc   |  37 ++++
 data/keymaps/i386/include/linux-keys-extd.inc |  23 +--
 .../linux-with-modeshift-altgr-legacy.inc     | 101 +++++++++++
 .../include/linux-with-modeshift-altgr.inc    |  52 ++----
 6 files changed, 356 insertions(+), 103 deletions(-)
 create mode 100644 data/keymaps/i386/include/linux-keys-bare-legacy.inc
 create mode 100644 data/keymaps/i386/include/linux-keys-extd-legacy.inc
 create mode 100644 data/keymaps/i386/include/linux-with-modeshift-altgr-legacy.inc

diff --git a/data/keymaps/i386/include/linux-keys-bare-legacy.inc b/data/keymaps/i386/include/linux-keys-bare-legacy.inc
new file mode 100644
index 0000000..30379aa
--- /dev/null
+++ b/data/keymaps/i386/include/linux-keys-bare-legacy.inc
@@ -0,0 +1,170 @@
+# Linux-specific (and language-independent) keys
+#
+# This file describes function keys, console switching keys,
+# keypad, cursor keys, and SysRq, ScrollLock, Pause
+#
+# It does not use the AltGr modifier, so that the user can opt
+# to have both Alt keys produce the same effect.
+# As a consequence, the Hex_* keys are missing, as are
+#	control altgr keycode  83 = Boot
+#	control altgr keycode 111 = Boot
+#
+# One culture-specific item that will be overridden in many keymaps
+# is the KP_Period: many countries have a KP_Comma instead.
+#
+# One user-preference item will be the function of the Delete key.
+#
+# Old keyboards have 10 function keys, and keymaps have
+# sometimes used shift+F1 = F11, and sometimes shift+F1 = F13.
+# Here we assume an enhanced keyboard (with 12 function keys).
+#
+plain keycode  59 = F1
+plain keycode  60 = F2
+plain keycode  61 = F3
+plain keycode  62 = F4
+plain keycode  63 = F5
+plain keycode  64 = F6
+plain keycode  65 = F7
+plain keycode  66 = F8
+plain keycode  67 = F9
+plain keycode  68 = F10
+plain keycode  87 = F11
+plain keycode  88 = F12
+shift keycode  59 = F13
+shift keycode  60 = F14
+shift keycode  61 = F15
+shift keycode  62 = F16
+shift keycode  63 = F17
+shift keycode  64 = F18
+shift keycode  65 = F19
+shift keycode  66 = F20
+shift keycode  67 = F21
+shift keycode  68 = F22
+shift keycode  87 = F23
+shift keycode  88 = F24
+control keycode  59 = F25
+control keycode  60 = F26
+control keycode  61 = F27
+control keycode  62 = F28
+control keycode  63 = F29
+control keycode  64 = F30
+control keycode  65 = F31
+control keycode  66 = F32
+control keycode  67 = F33
+control keycode  68 = F34
+control keycode  87 = F35
+control keycode  88 = F36
+#
+# The canonical assignment for F37-F48 uses
+#	control shift keycode  59 = F37
+# etc. If you want that, load linux-keys-extd.inc
+#
+# Both Alt+Fn and Control+Alt+Fn switch to Console n
+# (in order to please Linux / dosemu / X).
+# Here Consoles 1..12. For 13..24 load linux-keys-extd.inc
+#
+alt keycode  59 = Console_1
+alt keycode  60 = Console_2
+alt keycode  61 = Console_3
+alt keycode  62 = Console_4
+alt keycode  63 = Console_5
+alt keycode  64 = Console_6
+alt keycode  65 = Console_7
+alt keycode  66 = Console_8
+alt keycode  67 = Console_9
+alt keycode  68 = Console_10
+alt keycode  87 = Console_11
+alt keycode  88 = Console_12
+control alt keycode  59 = Console_1
+control alt keycode  60 = Console_2
+control alt keycode  61 = Console_3
+control alt keycode  62 = Console_4
+control alt keycode  63 = Console_5
+control alt keycode  64 = Console_6
+control alt keycode  65 = Console_7
+control alt keycode  66 = Console_8
+control alt keycode  67 = Console_9
+control alt keycode  68 = Console_10
+control alt keycode  87 = Console_11
+control alt keycode  88 = Console_12
+
+#
+# Tab and Backtab
+#
+keycode  15 = Tab
+shift keycode  15 = Backtab
+alt keycode  15 = Meta_Tab
+
+#
+# Keypad keys
+#
+keycode  69 = Num_Lock
+keycode  98 = KP_Divide
+keycode  55 = KP_Multiply
+keycode  74 = KP_Subtract
+keycode  78 = KP_Add
+keycode  96 = KP_Enter
+#
+keycode  71 = KP_7
+keycode  72 = KP_8
+keycode  73 = KP_9
+keycode  75 = KP_4
+keycode  76 = KP_5
+keycode  77 = KP_6
+keycode  79 = KP_1
+keycode  80 = KP_2
+keycode  81 = KP_3
+keycode  82 = KP_0
+#
+keycode  83 = KP_Period			# or KP_Comma
+control alt keycode  83 = Boot
+#
+alt keycode  71 = Ascii_7
+alt keycode  72 = Ascii_8
+alt keycode  73 = Ascii_9
+alt keycode  75 = Ascii_4
+alt keycode  76 = Ascii_5
+alt keycode  77 = Ascii_6
+alt keycode  79 = Ascii_1
+alt keycode  80 = Ascii_2
+alt keycode  81 = Ascii_3
+alt keycode  82 = Ascii_0
+#
+# The four cursor keys
+#
+keycode 103 = Up
+keycode 105 = Left
+keycode 106 = Right
+keycode 108 = Down
+alt keycode 103 = KeyboardSignal
+alt keycode 105 = Decr_Console
+alt keycode 106 = Incr_Console
+#
+# The six edit keys
+#
+keycode 110 = Insert
+keycode 102 = Home		# Find
+keycode 104 = PageUp		# Prior
+keycode 111 = Remove
+keycode 107 = End		# Select
+keycode 109 = PageDown		# Next
+shift keycode 104 = Scroll_Backward
+shift keycode 109 = Scroll_Forward
+control	alt keycode 111 = Boot
+#
+# The three system keys
+#
+keycode  84 = Last_Console		# Alt+SysRq/PrintScrn
+#keycode  99 = VoidSymbol		# SysRq/PrintScrn
+keycode  99 = Compose			# SysRq/PrintScrn
+alt	keycode  99 = Control_backslash
+control	keycode  99 = Control_backslash
+
+plain   keycode  70 = Scroll_Lock
+shift	keycode  70 = Show_Memory
+control keycode  70 = Show_State
+alt	keycode  70 = Show_Registers
+
+keycode 101 = Break			# Ctrl+Break/Pause
+keycode 119 = Pause			# Break/Pause
+
diff --git a/data/keymaps/i386/include/linux-keys-bare.inc b/data/keymaps/i386/include/linux-keys-bare.inc
index 30379aa..998b7bf 100644
--- a/data/keymaps/i386/include/linux-keys-bare.inc
+++ b/data/keymaps/i386/include/linux-keys-bare.inc
@@ -14,50 +14,25 @@
 #
 # One user-preference item will be the function of the Delete key.
 #
-# Old keyboards have 10 function keys, and keymaps have
-# sometimes used shift+F1 = F11, and sometimes shift+F1 = F13.
-# Here we assume an enhanced keyboard (with 12 function keys).
-#
-plain keycode  59 = F1
-plain keycode  60 = F2
-plain keycode  61 = F3
-plain keycode  62 = F4
-plain keycode  63 = F5
-plain keycode  64 = F6
-plain keycode  65 = F7
-plain keycode  66 = F8
-plain keycode  67 = F9
-plain keycode  68 = F10
-plain keycode  87 = F11
-plain keycode  88 = F12
-shift keycode  59 = F13
-shift keycode  60 = F14
-shift keycode  61 = F15
-shift keycode  62 = F16
-shift keycode  63 = F17
-shift keycode  64 = F18
-shift keycode  65 = F19
-shift keycode  66 = F20
-shift keycode  67 = F21
-shift keycode  68 = F22
-shift keycode  87 = F23
-shift keycode  88 = F24
-control keycode  59 = F25
-control keycode  60 = F26
-control keycode  61 = F27
-control keycode  62 = F28
-control keycode  63 = F29
-control keycode  64 = F30
-control keycode  65 = F31
-control keycode  66 = F32
-control keycode  67 = F33
-control keycode  68 = F34
-control keycode  87 = F35
-control keycode  88 = F36
-#
-# The canonical assignment for F37-F48 uses
-#	control shift keycode  59 = F37
-# etc. If you want that, load linux-keys-extd.inc
+# Function keys use Csi_* keysyms which generate standard CSI sequences
+# and automatically encode modifier state. This fixes the long-standing
+# discrepancy where F1-F5 used non-standard sequences (\e[[A through
+# \e[[E) while F6 and above used standard CSI sequences.
+#
+# For the legacy F1-F246 keysyms, use linux-keys-bare-legacy.inc instead.
+#
+keycode  59 = Csi_F1
+keycode  60 = Csi_F2
+keycode  61 = Csi_F3
+keycode  62 = Csi_F4
+keycode  63 = Csi_F5
+keycode  64 = Csi_F6
+keycode  65 = Csi_F7
+keycode  66 = Csi_F8
+keycode  67 = Csi_F9
+keycode  68 = Csi_F10
+keycode  87 = Csi_F11
+keycode  88 = Csi_F12
 #
 # Both Alt+Fn and Control+Alt+Fn switch to Console n
 # (in order to please Linux / dosemu / X).
@@ -142,12 +117,12 @@ alt keycode 106 = Incr_Console
 #
 # The six edit keys
 #
-keycode 110 = Insert
-keycode 102 = Home		# Find
-keycode 104 = PageUp		# Prior
-keycode 111 = Remove
-keycode 107 = End		# Select
-keycode 109 = PageDown		# Next
+keycode 110 = Csi_Insert
+keycode 102 = Csi_Home		# Find
+keycode 104 = Csi_PgUp		# Prior
+keycode 111 = Csi_Delete
+keycode 107 = Csi_End		# Select
+keycode 109 = Csi_PgDn		# Next
 shift keycode 104 = Scroll_Backward
 shift keycode 109 = Scroll_Forward
 control	alt keycode 111 = Boot
@@ -167,4 +142,3 @@ alt	keycode  70 = Show_Registers
 
 keycode 101 = Break			# Ctrl+Break/Pause
 keycode 119 = Pause			# Break/Pause
-
diff --git a/data/keymaps/i386/include/linux-keys-extd-legacy.inc b/data/keymaps/i386/include/linux-keys-extd-legacy.inc
new file mode 100644
index 0000000..401a456
--- /dev/null
+++ b/data/keymaps/i386/include/linux-keys-extd-legacy.inc
@@ -0,0 +1,37 @@
+#
+# More function keys and console assignments
+# These are not in the main map in order to save keymaps
+# Load after the main keymap, or include in the main keymap.
+#
+keymaps 5,9
+
+control shift keycode  59 = F37
+control shift keycode  60 = F38
+control shift keycode  61 = F39
+control shift keycode  62 = F40
+control shift keycode  63 = F41
+control shift keycode  64 = F42
+control shift keycode  65 = F43
+control shift keycode  66 = F44
+control shift keycode  67 = F45
+control shift keycode  68 = F46
+control shift keycode  87 = F47
+control shift keycode  88 = F48
+#
+alt shift keycode  59 = Console_13
+alt shift keycode  60 = Console_14
+alt shift keycode  61 = Console_15
+alt shift keycode  62 = Console_16
+alt shift keycode  63 = Console_17
+alt shift keycode  64 = Console_18
+alt shift keycode  65 = Console_19
+alt shift keycode  66 = Console_20
+alt shift keycode  67 = Console_21
+alt shift keycode  68 = Console_22
+alt shift keycode  87 = Console_23
+alt shift keycode  88 = Console_24
+#
+# It would be reasonable to add lines like
+#	control alt shift keycode  59 = Console_13
+# but that would again require an extra key map, and is not worth it.
+#
diff --git a/data/keymaps/i386/include/linux-keys-extd.inc b/data/keymaps/i386/include/linux-keys-extd.inc
index 401a456..79a7019 100644
--- a/data/keymaps/i386/include/linux-keys-extd.inc
+++ b/data/keymaps/i386/include/linux-keys-extd.inc
@@ -1,23 +1,14 @@
 #
-# More function keys and console assignments
-# These are not in the main map in order to save keymaps
+# Extended console assignments
+#
+# These are not in the main map in order to save keymaps.
 # Load after the main keymap, or include in the main keymap.
 #
-keymaps 5,9
-
-control shift keycode  59 = F37
-control shift keycode  60 = F38
-control shift keycode  61 = F39
-control shift keycode  62 = F40
-control shift keycode  63 = F41
-control shift keycode  64 = F42
-control shift keycode  65 = F43
-control shift keycode  66 = F44
-control shift keycode  67 = F45
-control shift keycode  68 = F46
-control shift keycode  87 = F47
-control shift keycode  88 = F48
+# Note: F37-F48 bindings have been removed as CSI keysyms automatically
+# encode modifier state. For the legacy bindings, use linux-keys-extd-legacy.inc
 #
+keymaps 9
+
 alt shift keycode  59 = Console_13
 alt shift keycode  60 = Console_14
 alt shift keycode  61 = Console_15
diff --git a/data/keymaps/i386/include/linux-with-modeshift-altgr-legacy.inc b/data/keymaps/i386/include/linux-with-modeshift-altgr-legacy.inc
new file mode 100644
index 0000000..29012ba
--- /dev/null
+++ b/data/keymaps/i386/include/linux-with-modeshift-altgr-legacy.inc
@@ -0,0 +1,101 @@
+# For keymaps in which AltGr_Lock is used to switch between two alphabets.
+#
+# A common construction is
+#	alt keycode  42 = AltGr_Lock
+#	altgr alt keycode  42 = AltGr_Lock
+#
+# All Linux keys have the same meaning with or without AltGr.
+# No convention for Hex_* has been established.
+
+include "linux-keys-bare"
+
+keycode 100 = AltGr
+
+altgr keycode  59 = F1
+altgr keycode  60 = F2
+altgr keycode  61 = F3
+altgr keycode  62 = F4
+altgr keycode  63 = F5
+altgr keycode  64 = F6
+altgr keycode  65 = F7
+altgr keycode  66 = F8
+altgr keycode  67 = F9
+altgr keycode  68 = F10
+altgr keycode  87 = F11
+altgr keycode  88 = F12
+altgr shift keycode  59 = F13
+altgr shift keycode  60 = F14
+altgr shift keycode  61 = F15
+altgr shift keycode  62 = F16
+altgr shift keycode  63 = F17
+altgr shift keycode  64 = F18
+altgr shift keycode  65 = F19
+altgr shift keycode  66 = F20
+altgr shift keycode  67 = F21
+altgr shift keycode  68 = F22
+altgr shift keycode  87 = F23
+altgr shift keycode  88 = F24
+altgr control keycode  59 = F25
+altgr control keycode  60 = F26
+altgr control keycode  61 = F27
+altgr control keycode  62 = F28
+altgr control keycode  63 = F29
+altgr control keycode  64 = F30
+altgr control keycode  65 = F31
+altgr control keycode  66 = F32
+altgr control keycode  67 = F33
+altgr control keycode  68 = F34
+altgr control keycode  87 = F35
+altgr control keycode  88 = F36
+#
+altgr alt keycode  59 = Console_1
+altgr alt keycode  60 = Console_2
+altgr alt keycode  61 = Console_3
+altgr alt keycode  62 = Console_4
+altgr alt keycode  63 = Console_5
+altgr alt keycode  64 = Console_6
+altgr alt keycode  65 = Console_7
+altgr alt keycode  66 = Console_8
+altgr alt keycode  67 = Console_9
+altgr alt keycode  68 = Console_10
+altgr alt keycode  87 = Console_11
+altgr alt keycode  88 = Console_12
+altgr control alt keycode  59 = Console_1
+altgr control alt keycode  60 = Console_2
+altgr control alt keycode  61 = Console_3
+altgr control alt keycode  62 = Console_4
+altgr control alt keycode  63 = Console_5
+altgr control alt keycode  64 = Console_6
+altgr control alt keycode  65 = Console_7
+altgr control alt keycode  66 = Console_8
+altgr control alt keycode  67 = Console_9
+altgr control alt keycode  68 = Console_10
+altgr control alt keycode  87 = Console_11
+altgr control alt keycode  88 = Console_12
+#
+altgr alt keycode  71 = Ascii_7
+altgr alt keycode  72 = Ascii_8
+altgr alt keycode  73 = Ascii_9
+altgr alt keycode  75 = Ascii_4
+altgr alt keycode  76 = Ascii_5
+altgr alt keycode  77 = Ascii_6
+altgr alt keycode  79 = Ascii_1
+altgr alt keycode  80 = Ascii_2
+altgr alt keycode  81 = Ascii_3
+altgr alt keycode  82 = Ascii_0
+#
+altgr alt keycode 103 = KeyboardSignal
+altgr alt keycode 105 = Decr_Console
+altgr alt keycode 106 = Incr_Console
+#
+altgr shift keycode 104 = Scroll_Backward
+altgr shift keycode 109 = Scroll_Forward
+#
+# altgr control keycode  83 = Boot
+altgr control alt keycode  83 = Boot
+# altgr control keycode 111 = Boot
+altgr control alt keycode 111 = Boot
+#
+# an exception - altgr changes the function
+#
+altgr   keycode  70 = Show_Registers
diff --git a/data/keymaps/i386/include/linux-with-modeshift-altgr.inc b/data/keymaps/i386/include/linux-with-modeshift-altgr.inc
index 29012ba..2a00681 100644
--- a/data/keymaps/i386/include/linux-with-modeshift-altgr.inc
+++ b/data/keymaps/i386/include/linux-with-modeshift-altgr.inc
@@ -6,47 +6,27 @@
 #
 # All Linux keys have the same meaning with or without AltGr.
 # No convention for Hex_* has been established.
+#
+# Note: shift/control altgr F-key bindings have been removed as CSI keysyms
+# automatically encode modifier state. For legacy bindings, use
+# linux-with-modeshift-altgr-legacy.inc instead.
 
 include "linux-keys-bare"
 
 keycode 100 = AltGr
 
-altgr keycode  59 = F1
-altgr keycode  60 = F2
-altgr keycode  61 = F3
-altgr keycode  62 = F4
-altgr keycode  63 = F5
-altgr keycode  64 = F6
-altgr keycode  65 = F7
-altgr keycode  66 = F8
-altgr keycode  67 = F9
-altgr keycode  68 = F10
-altgr keycode  87 = F11
-altgr keycode  88 = F12
-altgr shift keycode  59 = F13
-altgr shift keycode  60 = F14
-altgr shift keycode  61 = F15
-altgr shift keycode  62 = F16
-altgr shift keycode  63 = F17
-altgr shift keycode  64 = F18
-altgr shift keycode  65 = F19
-altgr shift keycode  66 = F20
-altgr shift keycode  67 = F21
-altgr shift keycode  68 = F22
-altgr shift keycode  87 = F23
-altgr shift keycode  88 = F24
-altgr control keycode  59 = F25
-altgr control keycode  60 = F26
-altgr control keycode  61 = F27
-altgr control keycode  62 = F28
-altgr control keycode  63 = F29
-altgr control keycode  64 = F30
-altgr control keycode  65 = F31
-altgr control keycode  66 = F32
-altgr control keycode  67 = F33
-altgr control keycode  68 = F34
-altgr control keycode  87 = F35
-altgr control keycode  88 = F36
+altgr keycode  59 = Csi_F1
+altgr keycode  60 = Csi_F2
+altgr keycode  61 = Csi_F3
+altgr keycode  62 = Csi_F4
+altgr keycode  63 = Csi_F5
+altgr keycode  64 = Csi_F6
+altgr keycode  65 = Csi_F7
+altgr keycode  66 = Csi_F8
+altgr keycode  67 = Csi_F9
+altgr keycode  68 = Csi_F10
+altgr keycode  87 = Csi_F11
+altgr keycode  88 = Csi_F12
 #
 altgr alt keycode  59 = Console_1
 altgr alt keycode  60 = Console_2
-- 
2.54.0

