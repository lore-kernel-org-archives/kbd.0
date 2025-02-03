Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD92425A65C
	for <kbd@lists.linux.dev>; Mon,  3 Feb 2025 17:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=80.241.56.151
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1738605113; cv=none; b=upGb43n6bL3MNZCKIf8Vv5NbHakVOAHbNkRmIfwa7L5Q4uWqDltrJ3FDOCYBSRAQWL5qvIcvn3LIFzmS9HmB1GgQq/PB9PZaVhecPOs8mUenYs4jqKdcveNjXAACtn4EAfMUkSPXl8cuQfLhCsidsobMcUsIq4RparNsEdy/g8c=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1738605113; c=relaxed/simple;
	bh=Kky6te6MFCYjo6Q4DAdALgczMDCZLEAXRU0CzbuIhH0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=GuyJeIOGJPGxw+2SRhc8gA2Q5uPipZlzcAOMPJYUZw6OnSTxIsRNv/GZZXlc8CkHp8PS1eP/rhy3t9ikW75AXhrYh/s9Mva3jqZwL9mjPgkF7/vASmElaCb8knO+gX/yISid7JESWXpOp2RHVM8pWciNCUJ56tgUc+JYZZbo7VQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org; spf=pass smtp.mailfrom=mailbox.org; dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.b=XQ9deCI4; dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.b=vLVMvGY4; arc=none smtp.client-ip=80.241.56.151
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.b="XQ9deCI4";
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.b="vLVMvGY4"
Received: from smtp202.mailbox.org (smtp202.mailbox.org [10.196.197.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4YmvFV2kjFz9sq4
	for <kbd@lists.linux.dev>; Mon,  3 Feb 2025 18:51:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1738605102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bFHETExw4GR8CbEZKDp8kV3lJXYoYg4oWGTPUmH3yyc=;
	b=XQ9deCI4fx8OS4zN1xxwQoXTSJ3bTSygPfaMwvxvn+QJ8VXM1kBOXu7idLo73C01mznW6F
	6+YrdSiijJc9A2wPgxW5byvvOcXtrnbQyWKWTNsrSEEOF+zX25oypV6efQ80X3bB8IxZqG
	ri1imTaDTuZKm71AbfJQi2b/ZMhCcqWpPftG5I5PK7vFezL4ErKDUM4BU7ubEMdAj1UeDg
	KKrAsugS0zefg3FPojQeDXJ9R47mWGuYjw0xKFLeg+G7GQZ4zyOzNOBO70zbcW4S2paWny
	NhOfiN9bjkMhNNFRFJRJ/7Lq2KLa097dZt3shsu7DklacSkQ9ws1HU6jvlnTzg==
From: shrik3@mailbox.org
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1738605099;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bFHETExw4GR8CbEZKDp8kV3lJXYoYg4oWGTPUmH3yyc=;
	b=vLVMvGY47l3W4QmA+2rzVayqQ4EEsFK2NKXV/MtyOmJQnCx+uYqGsYr6xyXPxGUDx5GT3u
	Oa2O7N00fbIYPWjRLb1IjvuAvZij2lM1xsyYUbnbR+Z+1QaBReSufV/4qrCCDWMQnAIp0/
	MPO0X9UWC+8mM7G/WGg1h+HttPxX5aDbN/h7sfgiAd3zYmXl7GiuATbFDC6RHLTGUxc8Yk
	n+h5bjjQjS7nU2GT2QdMLkFRnKy7n1AkG5bwXzFUsWcQq1ryI4sBOWzbqcIFEiQ8p6hzAJ
	X8Z4Cj8/YPumjKtRKN5SV43oaGlCgMBRaPdTwCNkluQapdLaBQcpk/DzjyKxAA==
To: kbd@lists.linux.dev
Cc: Tianhao Wang <shrik3@mailbox.org>
Subject: [PATCH] kbd_mode: support Disabled mode (K_OFF)
Date: Mon,  3 Feb 2025 18:47:31 +0100
Message-ID: <20250203175118.30479-1-shrik3@mailbox.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: e2c2f407b4094d098f2
X-MBO-RS-META: y3rbp9bg4ggioenn6kns5ggansupubfn

From: Tianhao Wang <shrik3@mailbox.org>

Since linux 2.6.39 KDGKBMODE could have K_OFF (0x04), the Disabled mode.
This may be set by e.g. Xorg that doesn't read /dev/tty

Reference: https://lore.kernel.org/all/AANLkTikZe1EuvNQHceNUdKFpmmeAbQG8H+34AG9fw43u@mail.gmail.com/

Signed-off-by: Tianhao Wang <shrik3@mailbox.org>
---
 src/kbd_mode.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/src/kbd_mode.c b/src/kbd_mode.c
index 9a4aff3..f37c321 100644
--- a/src/kbd_mode.c
+++ b/src/kbd_mode.c
@@ -16,9 +16,14 @@
 #include <sysexits.h>
 #include <sys/ioctl.h>
 #include <linux/kd.h>
+#include <linux/version.h>
 
 #include "libcommon.h"
 
+#if LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 39)
+#define HAS_K_OFF
+#endif
+
 static void KBD_ATTR_NORETURN
 usage(int rc, const struct kbd_help *options)
 {
@@ -48,6 +53,11 @@ fprint_mode(FILE *stream, int  mode)
 		case K_UNICODE:
 			fprintf(stream, _("The keyboard is in Unicode (UTF-8) mode"));
 			break;
+#ifdef HAS_K_OFF
+		case K_OFF:
+			fprintf(stream, _("The keyboard is in Disabled mode, perhaps you are using a graphical environment?"));
+			break;
+#endif
 		default:
 			fprintf(stream, _("The keyboard is in some unknown mode"));
 	}
-- 
2.48.1

