Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70A9405F7
	for <kbd@lists.linux.dev>; Sat, 14 Feb 2026 17:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.50
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771090103; cv=none; b=OJbgGoTP5EHLVG61a3kJFnqVjCZ4SXSCPwb1QiQxvTrfU7GZLOUXSzUbR2kZgvNWtepIrMoPWVqp82O/2yvDwTzDjjb4EKsVgMD2MQZ1Z5hwKOmSD0GYSuX555s/YFJ5WVLTvxAFCn7EQ3OdnIFjwHKHMfcJFq/L1amDLXBT0W0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771090103; c=relaxed/simple;
	bh=3qTlnclAPLmDixN7qlhtkYyz+WBVCHm4V54tzamOXTk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=LutiUYOqniIdxt3FbSEnkpF1itQyz515Eqzge623iES1ZHKrGckSdlC8WYKkWDFY4/cUMEEib6SzJRHROrT0nlDSNG/InV8TreTtkc9JJHBP9xSGchG6ptwfC3cXGJHH0q++zHjaa9lbFDhocN9FB5LgxqRdV2vSgAoYXcuqxvk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=L/iJiJfv; arc=none smtp.client-ip=209.85.167.50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="L/iJiJfv"
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-59e614b3dbcso2215044e87.2
        for <kbd@lists.linux.dev>; Sat, 14 Feb 2026 09:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771090100; x=1771694900; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=OQYSeNcMghbfG+hFmsnm7SfgmurLShHB8CDRgB4j6Es=;
        b=L/iJiJfvwpqJWC9m/kXaIxDPqEMCZ0r7vQ6vdsRY+9nAKwh/KNNzqyyMAcYpRSQbb3
         c/CvDgI8zMWEiJ9Tlg/oW4HD5JRF80o7olzYBlK3sNsT5K+0ETEz6igO5Yt7qNJrvBJD
         bMJnmKuZqODcR1WaVpCapVGhrIoNeuUJoQQl4enpSfP0jqxT2Cz9N+IHlq1H1+1P434h
         ILDywhoph2Mc9YqFz8ApbUv8iMKP1SzE8GbbNUpJPbFvqTBuXLQ5ZSD3AC88bSrq25ud
         8q/i7wZ7/spANgP9b+NQwX683s62aPGmyuMfS/LfnqQjnhU3bb5jML0oJ2vmR1WlNsCn
         WU/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771090100; x=1771694900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=OQYSeNcMghbfG+hFmsnm7SfgmurLShHB8CDRgB4j6Es=;
        b=W7HcraKRgD6azjrJWoaHmft5tLyL4WHvnHXlzTFaM9y3rngL8O2dOfHuLFSFryY2WZ
         4o45wqoMFQU6AI/i4lZCLQDpl895uEztSk0l+NpfJgAamaLN/Iy0nYRZk68asWrp5qcx
         kH0ptzlUVVoA92LhP+YlPwLW+15OF/upJpys1ml0Kh3y1SGQVti5Gu+dnbx6HHO8HrpV
         Hi/X9RK2U5oSqN9nZ1eux6+TTz8R4x67yUF7+lHGZvZYCOpxl+Ccm6tRskNxUW8ShQzU
         EMOOy2gZqhO/x16d2R2i/NKVmGI+Qb63FsV9/vzlrxKTD4FLrxUd47gToR4NljI3Tmsn
         HKyA==
X-Gm-Message-State: AOJu0Yz3QjBVBlYcEyadVUkRVby8kKsqfc6PwXjkZfPW9+Df9+zfKdlR
	xHKqryn+Nbi3sStMS460sMoMKefSoCfm32Mq9FrFh/fhUnUPDOTf4lPhN2D0IbTB
X-Gm-Gg: AZuq6aI4AQ8RSuNW7dVamIEFidPUn5G+4L1SoGOqQHDPSz1ASSY4bVBG/wVG8H71exx
	hZhKC23NGhu6daDn6BrllVOyYjUPJWVCI51qOCGB7P3XUqtvJv0Bdj+xmU+kVjwbXyTAsU6y3Oe
	C4Jk06Pt2Dz11DeSHYGnQakzLNr67761olndupzlJ+O58bYPAspDObqMGon+cgGmShj1orNw0V9
	Nvozzsi1S0QPwlgFsOL8114gBeQGMMrUPFJx6/M4d/UKTQylqkynOu+UCnHJ/vMPfX4eX5y2lBa
	lOGMIf5LaHV0oHbZ36F79NtNOJVBMsBsym07Rt6a+VUq8ijfvvtKDRF+2TQHEcsWU3hiQyLxV+x
	tqIOrX0F3NrifvcZtMZp6SK67tkwGGTzEcQ/nGCvpdx1eRgOQf6yaACZnkMKC89n//LTk/F+0oS
	PVbj5EZ4EtF0BFhBLU0ex6e11N9H/B/Mzf/7tXb/RgQH1llrbYkNrKng==
X-Received: by 2002:a05:6512:1088:b0:59e:4856:91a5 with SMTP id 2adb3069b0e04-59f69c64a36mr1549627e87.24.1771090099300;
        Sat, 14 Feb 2026 09:28:19 -0800 (PST)
Received: from archlinux ([37.77.111.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-59e5f568737sm2254522e87.21.2026.02.14.09.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 14 Feb 2026 09:28:18 -0800 (PST)
From: Krdyan Areg <areg.krdian@gmail.com>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Krdyan Areg <areg.krdian@gmail.com>
Subject: [PATCH 1/4] libkeymap: prevent NULL dereference in parser
Date: Sat, 14 Feb 2026 20:27:30 +0300
Message-ID: <20260214172813.1075064-1-areg.krdian@gmail.com>
X-Mailer: git-send-email 2.52.0
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The parser accesses ctx->key_line array elements without checking if
lk_array_get() returns NULL, which can lead to crashes.

Add NULL checks before dereferencing array values.

Signed-off-by: Krdyan Areg areg.krdian@gmail.com
---
 src/libkeymap/parser.y | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/src/libkeymap/parser.y b/src/libkeymap/parser.y
index 2cd509f..a87fb54 100644
--- a/src/libkeymap/parser.y
+++ b/src/libkeymap/parser.y
@@ -320,6 +320,9 @@ singleline	: KEYCODE NUMBER EQUALS rvalue0 EOL
 
 							if (i < ctx->key_line->count) {
 								val = lk_array_get(ctx->key_line, i);
+								if (!val)
+									YYERROR;
+
 								keycode = *val;
 							}
 
@@ -338,7 +341,7 @@ singleline	: KEYCODE NUMBER EQUALS rvalue0 EOL
 					for (i = 0; i < ctx->key_line->count; i++) {
 						val = lk_array_get(ctx->key_line, i);
 
-						if (lk_add_key(ctx, i, $2, *val) < 0)
+						if (!val || lk_add_key(ctx, i, $2, *val) < 0)
 							YYERROR;
 					}
 				}
-- 
2.52.0

