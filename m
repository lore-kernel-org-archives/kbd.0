Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8194836F426
	for <kbd@lists.linux.dev>; Tue, 23 Jun 2026 22:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.147
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782254942; cv=none; b=Oa5VuMQUsXGl8I1P9s7xkdpOfWQA4wx89XXtGOpOyzrQ4cs6pScoZZBMA5AzPpD3fwtCmcAOOSRK8zwSkNY94oSTBoP15p+/EDQlKTJoe0bHHMnC2TFWaD7JSj6p4YLsizKE2Ack7MgPbUogdjvjgIv4a2+2a0mQWbn7DNFo+Qs=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782254942; c=relaxed/simple;
	bh=ew35Gt/WiAy2vGkU7gZIuiStd3LkMPlgTn7FNeJkGcE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=i8PedMnjAkk2qR4A/+vZdAW2rgYvMM0L5MWLUV84NveRddBpkUru/l4C+OiWca8DABiI36xrdHw2kXCE1/JCeTq4aEaLnVQh8BJDyfLN6VORLwDJBBJzKDsbA8igb2u4OwcwoQiI8DvDLcrL0l6C96S23uzhSpgc+ZcI84wJ9yc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=UE9oB2pA; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=h5xicJWn; arc=none smtp.client-ip=103.168.172.147
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="UE9oB2pA";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="h5xicJWn"
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id E57C9EC0336;
	Tue, 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Tue, 23 Jun 2026 18:48:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1782254939; x=
	1782341339; bh=O430sDymoSGGCrN6NLj08738cWs8KJtD4fQ/sryTfyo=; b=U
	E9oB2pAtKnr7HVTuHwxGKeKCQCmFzrZIxGjqJSovT6pwYy5mvlAygD08RgbXeAvv
	vOwnjSZGaEqiAXSakylKdXELgkfU/im8oupIugdUjEs0Jg6CifOQTuzXZSKTFF73
	bceRJiCplAs7aJYiAVzUoegxzxcgU3swubng7LOV2LCHwbbWSWFmwMmyTye6icRQ
	DbLaEO6xc492ZD55krEmTgXk2Tl9t/im/HeweirD22uZ1NB0VlBvvS+a5OvWCIkn
	koUs7Eh1XKEL4tq2oYt4MADbkFTxkEY8ejNcmMh91L74/8WHnCCVyigD/VNb+4wy
	eEbOcA5r9cZm53r/KTy0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1782254939; x=1782341339; bh=O
	430sDymoSGGCrN6NLj08738cWs8KJtD4fQ/sryTfyo=; b=h5xicJWnFORnP/ds8
	GbafVghib+NCeSikOBQ7bjtfFWV4Y3m/Z8A4LEptTK6Ggqkuy3scoJSuykWxd90u
	MFPWIyWH9RlzqchYHSGX5fUdeKaqwO3CLmBJwRB5cvR5E7UqSS4ndoalL4cXmq5L
	5YBb9dX0a5MAPHi1xRqJsoiRwvzzDVBTLXrop48kwGrMorxVSqRbfBKGVBh9S0eR
	dOGcAuf1cfMIrAwyfdcXPKwVHOYKIn3M2K2yU9U0AfokbYFfcNkf/lZtvTOsswM6
	vhr+AjJqd9xMlRn67ihtbAD4pJxlqG5NcLrvMe9lgPZFpzUPW8duTXCjl3nsscaH
	zjKVg==
X-ME-Sender: <xms:Ww07agsvTg_DolQ9G7q5TtNwa5iJtcEYItcBMp_Zj2leGgCmztO_lQ>
    <xme:Ww07ajeJRYMi6a6a_TfQgWMA0wRxdO2YQ7uLt7RN-TMFwIMRulg5cw3VD8WEqpP1X
    aAn5QghNDwWyS9AV1VEvq7w4PhyjgAJaZ7AbCj6a_wyrQ4wQLaxGA>
X-ME-Received: <xmr:Ww07apbM38KSD9E8TKwGHNY30stwKppsD6JFKlRKSEsQg6cSGluWx5dYiEmfHG1XKePtiTlGv-0CW9V27yTUIR90mv1AECUWwD79ZpZierO2AEE>
X-ME-Proxy-Cause: dmFkZTEC8EPMS6jQQsKWNnzm8lpQhxTXhV+SbYGLiIoG2eiKEY2YFOfdJU7DdF+Jk3MGNA
    AqEq56Ri5rDAYHCH8gX9ugtSi5085/MkMuqFZopKrPT+3W6hbWh2WpTfMnNbfr5rhq+K8A
    CG4PwBsRBs+8JW8Dz6jaIX+Ket1fyo7T/0zWMSgdn6s3RmsU55/4JgOoUj6XIE1CCYHdx6
    BqTrfJG4ntIUeCQXgtv+3v49h4HqI5/Odpb9pEGrgvHDWjAQ8/1Lq9kWAV3up9jwWnboxI
    r9GiGBBPitpos3fLxwtmIouvJs0ngwY+cIh4Z+YV3/b3ntPLtAzKJKursA8wtVhHjf7+tn
    HysXjioddpImq5a645x6409AphooEX1hYD2dGN+KJyEmu+wXaHnBXGEkOKwrfYlPnMouQR
    7PYLTX20hQK/TPDfp8setRdVRyfJ3mtsuRebL0GKwtYlk0zKu0OhmIuDf02244NEv79gLF
    owcRxyTEJ+fAV3ALrAI6uy7VLXlbA4IOBTkEXaOmjdCnex40BWybwYkElMUTcFEiyEBqLC
    tvxLbCwgwCtGdREG0cS5ZFcGVdp9RNYCF4K2F+CJTG4R3Q8Nl9gkwr+J4cv+jHSmfBGldt
    yCSlVbWEkh71NO8D+FR+PfLcVHn8YvzkugCp2DWISH4K3Z/RWH7uIPxBa6lA
X-ME-Proxy: <xmx:Ww07auUoO-G_p8_8Un_X8sSHBmllYcVu6iRL2Sf2TrvNEPJXfsQKug>
    <xmx:Ww07ajil0D_1E5qDfoPy9KZg5M9LCud8EDVhGtbP6yaRfHjCYgF7iA>
    <xmx:Ww07akWUfh0WfQ3q6VlSPJP6zFG2qjKISZhh4fRle6SQ2gW0By3a_Q>
    <xmx:Ww07aiPSS6lCx8uj38NKTgFG4SC6FSWJHInlngnz-OaGVrVjVn8TpQ>
    <xmx:Ww07arfiSy3q7ObrK0qGhFGXCs6_8fLEaHYi40bQ5f-66oyY-5exbhxq>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id CF736169AD70;
	Tue, 23 Jun 2026 18:48:58 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH v2 1/3] libkeymap: add support for KT_CSI keysym type
Date: Tue, 23 Jun 2026 18:48:56 -0400
Message-ID: <20260623224858.3249421-2-nico@fluxnic.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260623224858.3249421-1-nico@fluxnic.net>
References: <20260623224858.3249421-1-nico@fluxnic.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add support for the new KT_CSI keysym type which provides modifier-aware
CSI escape sequences for navigation and function keys. This eliminates
the need to exhaust the limited func_table string entries for modifier
combinations.

The new Csi_* keysyms (Csi_Home, Csi_End, Csi_Delete, Csi_Insert,
Csi_PgUp, Csi_PgDn, Csi_F1-F20) generate tilde-format CSI sequences
with automatic modifier encoding when used with a supporting kernel.

The kernel automatically falls back to the plain keymap entry when
modifiers are held, encoding the modifier state into the output
sequence, so only plain map entries need to be defined.

Also bump NR_TYPES in summary.c so that the new KT_CSI type is included
in the action-code range listing of "dumpkeys --long-info", add
documentation for modifier-aware keys to keymaps(5), and update the
libkeymap test fixture for the extended symbol table.

Note: Requires Linux kernel 7.1 or later for KT_CSI support. On older
kernels these keysyms load without effect on consoles in Unicode mode
(the affected keys produce no output), and are rejected with EINVAL on
non-Unicode consoles (loadkeys reports an error for each such entry
but carries on).

Signed-off-by: Nicolas Pitre <nico@fluxnic.net>
---
 docs/man/man5/keymaps.5        | 77 ++++++++++++++++++++++++++++++++++
 src/libkeymap/ksyms.c          |  3 +-
 src/libkeymap/summary.c        |  2 +-
 src/libkeymap/syms.ktyp.h      | 39 +++++++++++++++++
 tests/data/keymap0-summary.txt | 26 ++++++++++++
 5 files changed, 145 insertions(+), 2 deletions(-)

diff --git a/docs/man/man5/keymaps.5 b/docs/man/man5/keymaps.5
index 072afe3..bfa75aa 100644
--- a/docs/man/man5/keymaps.5
+++ b/docs/man/man5/keymaps.5
@@ -353,6 +353,83 @@ and describe how two bytes are combined to form a third one
 (when a dead accent or compose key is used).
 This is used to get accented letters and the like on a standard
 keyboard.
+.SH "MODIFIER-AWARE KEYS"
+Certain key types automatically encode the current modifier state into
+the escape sequence they produce. This eliminates the need to define
+separate keymap entries for each modifier combination.
+.SS "Cursor Keys"
+The cursor keys (Up, Down, Left, Right) automatically include modifier
+information when Shift, Alt, or Control are held. With no modifiers,
+they produce the standard sequences (e.g., ESC [ A for Up). With
+modifiers, they produce extended sequences in the format ESC [ 1 ; \fImod\fP X,
+where \fImod\fP encodes the modifier state and X is the direction letter.
+.LP
+The modifier value is calculated as: 1 + (Shift?1:0) + (Alt?2:0) + (Control?4:0).
+AltGr counts as Alt for this purpose.
+For example, Shift+Up produces ESC [ 1 ; 2 A, and Control+Alt+Up
+produces ESC [ 1 ; 7 A.
+.SS "CSI Keys"
+The Csi_* keysyms provide similar modifier-aware behavior for navigation
+and function keys, generating sequences in the CSI tilde format
+(ESC [ \fIn\fP ~ or ESC [ \fIn\fP ; \fImod\fP ~ with modifiers).
+.LP
+Available CSI keysyms and their unmodified sequences:
+.RS
+.TP 16
+.B Csi_Home
+ESC [ 1 ~
+.TP
+.B Csi_Insert
+ESC [ 2 ~
+.TP
+.B Csi_Delete
+ESC [ 3 ~
+.TP
+.B Csi_End
+ESC [ 4 ~
+.TP
+.B Csi_PgUp
+ESC [ 5 ~
+.TP
+.B Csi_PgDn
+ESC [ 6 ~
+.TP
+.B Csi_F1 \fR...\fB Csi_F12
+ESC [ 11 ~ through ESC [ 24 ~ (skipping 16 and 22)
+.TP
+.B Csi_F13 \fR...\fB Csi_F20
+ESC [ 25 ~ through ESC [ 34 ~ (skipping 27 and 30)
+.RE
+.LP
+Note: The Csi_F* sequences follow the xterm numbering scheme, including
+its gaps in the parameter numbering, which differs from the traditional
+Linux console F1-F5 sequences (ESC [ [ A through ESC [ [ E).
+.SS "Fallback Behavior"
+When a cursor or CSI key is pressed with modifiers, and no explicit binding
+exists for that modifier combination, the kernel automatically falls back
+to the plain (unmodified) keymap entry. The modifier state is still encoded
+in the output sequence.
+.LP
+This means you only need to define the plain keymap entry:
+.LP
+.RS
+.nf
+keycode 102 = Csi_Home
+.fi
+.RE
+.LP
+and all modifier combinations (Shift+Home, Control+Home, etc.) will
+automatically produce the correct modified sequences without additional
+keymap entries.
+.LP
+.B Note:
+Modifier-aware key behavior requires Linux kernel 7.1 or later.
+On older kernels, cursor keys produce their traditional unmodified
+sequences, and Csi_* keysyms have no effect: on a console in Unicode
+mode the corresponding keys produce no output, while on a non-Unicode
+console
+.BR loadkeys (1)
+reports an error for each Csi_* entry.
 .SH ABBREVIATIONS
 Various abbreviations can be used with kbd-0.96 and later.
 .TP
diff --git a/src/libkeymap/ksyms.c b/src/libkeymap/ksyms.c
index 219e5f2..98d1cf3 100644
--- a/src/libkeymap/ksyms.c
+++ b/src/libkeymap/ksyms.c
@@ -52,7 +52,8 @@ static const syms_entry syms[] = {
 	{ NULL, 0 },    /* KT_LETTER */
 	E(sticky_syms), /* KT_SLOCK */
 	{ NULL, 0 },    /* KT_DEAD2 */
-	E(brl_syms)     /* KT_BRL */
+	E(brl_syms),    /* KT_BRL */
+	E(csi_syms)     /* KT_CSI */
 };
 
 #undef E
diff --git a/src/libkeymap/summary.c b/src/libkeymap/summary.c
index 2003a3f..fafcc06 100644
--- a/src/libkeymap/summary.c
+++ b/src/libkeymap/summary.c
@@ -78,7 +78,7 @@ int lk_get_kmapinfo(struct lk_ctx *ctx, struct kmapinfo *res)
 	return 0;
 }
 
-#define NR_TYPES 15
+#define NR_TYPES 16
 
 void lk_dump_summary(struct lk_ctx *ctx, FILE *fd, int console)
 {
diff --git a/src/libkeymap/syms.ktyp.h b/src/libkeymap/syms.ktyp.h
index 504d67e..aca0fc6 100644
--- a/src/libkeymap/syms.ktyp.h
+++ b/src/libkeymap/syms.ktyp.h
@@ -588,3 +588,42 @@ static const char *const brl_syms[] = {
 	"Brl_dot9",
 	"Brl_dot10"
 };
+
+/*
+ * Keysyms whose KTYP is KT_CSI.
+ * Index is the CSI parameter number for ESC [ <index> ~ sequences.
+ */
+static const char *const csi_syms[] = {
+	"",           /* 0: unused */
+	"Csi_Home",   /* 1: ESC [ 1 ~ */
+	"Csi_Insert", /* 2: ESC [ 2 ~ */
+	"Csi_Delete", /* 3: ESC [ 3 ~ */
+	"Csi_End",    /* 4: ESC [ 4 ~ */
+	"Csi_PgUp",   /* 5: ESC [ 5 ~ */
+	"Csi_PgDn",   /* 6: ESC [ 6 ~ */
+	"", "", "", "",   /* 7-10: unused */
+	"Csi_F1",     /* 11: ESC [ 11 ~ */
+	"Csi_F2",     /* 12: ESC [ 12 ~ */
+	"Csi_F3",     /* 13: ESC [ 13 ~ */
+	"Csi_F4",     /* 14: ESC [ 14 ~ */
+	"Csi_F5",     /* 15: ESC [ 15 ~ */
+	"",           /* 16: unused */
+	"Csi_F6",     /* 17: ESC [ 17 ~ */
+	"Csi_F7",     /* 18: ESC [ 18 ~ */
+	"Csi_F8",     /* 19: ESC [ 19 ~ */
+	"Csi_F9",     /* 20: ESC [ 20 ~ */
+	"Csi_F10",    /* 21: ESC [ 21 ~ */
+	"",           /* 22: unused */
+	"Csi_F11",    /* 23: ESC [ 23 ~ */
+	"Csi_F12",    /* 24: ESC [ 24 ~ */
+	"Csi_F13",    /* 25: ESC [ 25 ~ */
+	"Csi_F14",    /* 26: ESC [ 26 ~ */
+	"",           /* 27: unused */
+	"Csi_F15",    /* 28: ESC [ 28 ~ */
+	"Csi_F16",    /* 29: ESC [ 29 ~ */
+	"",           /* 30: unused */
+	"Csi_F17",    /* 31: ESC [ 31 ~ */
+	"Csi_F18",    /* 32: ESC [ 32 ~ */
+	"Csi_F19",    /* 33: ESC [ 33 ~ */
+	"Csi_F20",    /* 34: ESC [ 34 ~ */
+};
diff --git a/tests/data/keymap0-summary.txt b/tests/data/keymap0-summary.txt
index 0b66c06..6f757fd 100644
--- a/tests/data/keymap0-summary.txt
+++ b/tests/data/keymap0-summary.txt
@@ -810,6 +810,32 @@ nr of compose definitions in actual use: 0
 0x0e08	Brl_dot8
 0x0e09	Brl_dot9
 0x0e0a	Brl_dot10
+0x0f01	Csi_Home
+0x0f02	Csi_Insert
+0x0f03	Csi_Delete
+0x0f04	Csi_End
+0x0f05	Csi_PgUp
+0x0f06	Csi_PgDn
+0x0f0b	Csi_F1
+0x0f0c	Csi_F2
+0x0f0d	Csi_F3
+0x0f0e	Csi_F4
+0x0f0f	Csi_F5
+0x0f11	Csi_F6
+0x0f12	Csi_F7
+0x0f13	Csi_F8
+0x0f14	Csi_F9
+0x0f15	Csi_F10
+0x0f17	Csi_F11
+0x0f18	Csi_F12
+0x0f19	Csi_F13
+0x0f1a	Csi_F14
+0x0f1c	Csi_F15
+0x0f1d	Csi_F16
+0x0f1f	Csi_F17
+0x0f20	Csi_F18
+0x0f21	Csi_F19
+0x0f22	Csi_F20
 
 The following synonyms are recognized:
 
-- 
2.54.0

