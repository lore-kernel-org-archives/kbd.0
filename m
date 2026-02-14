Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7CD405F7
	for <kbd@lists.linux.dev>; Sat, 14 Feb 2026 17:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.208.175
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771090110; cv=none; b=pw5XSkrEQLSJ4czncWzxa2Xg1npGjinBgg4tS5XdL5PHHabamjhwVyq12Ys05Nkcyej1XEcQq04UJbDUKoHu81udZ7CPpcj3qTgzL5owd3hN5k7XweCOD/E2ULsK+RxDmZ/iVg8Yd6uJEalR+Q8s27nBzVSF5zzDwIB+RhzS99Q=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771090110; c=relaxed/simple;
	bh=xk3IGBmQmrvemWNi+OhUE6oqMxOs5a9S9MseNxBl6Kc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=qcN9jqGgfiMKAxkGWdW3jT5Goxdt0UV8hbCTcpAeH0vIRuiKFiuRgruFlq5Pv8AdO/IP5GwmkNnDmGDW9hhDquMbP2XV2+TkK39mdCC8iNMXmLewKnssE365JjY6dZdHk0uxNjG9XT+mOuy7aos3YNuFcUq/oTLVNTuLTiLy58o=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=cPKEu24W; arc=none smtp.client-ip=209.85.208.175
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="cPKEu24W"
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-38708180241so14035781fa.1
        for <kbd@lists.linux.dev>; Sat, 14 Feb 2026 09:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771090107; x=1771694907; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=rNv1NOiy9svfZ8rP5P3NQu+jAF3HQv+2AE9LEi3b+t4=;
        b=cPKEu24WUhEqnm3o1f6NW1yi6xE5Rt+fK7IFI4tGPxAX0hbNEhS+x5YVKfTgb0y9ty
         ap+J8XJlrWEpwvDjOjBJI0WgnPA8HcN7GISug8ah2KdcnpgcvBJ/Nhld1Sa1cE34UUEB
         m7m3YJGR7hsvlE2BXPDfbw88m98BIzF/dycIffGM/6hwozWU4bhljIqMhnyHxa9wtOck
         D7/SO/2W8WRYFdjBiztwVsX3+S62I6jKZOIpLulA9VmWHZwAaSGGGHVw0ma1z2jXsNQk
         cxDvE4EP9xen7FRbefI+wkCJJPIhQRzqH9rzD1W9ViPbY307Wk8vPbs+cDFf/5Fg89KG
         ZX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771090107; x=1771694907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=rNv1NOiy9svfZ8rP5P3NQu+jAF3HQv+2AE9LEi3b+t4=;
        b=WvoU9hvDPcRq5L61nqj/nCMcNmqfi1wgPy44cpNFPRty+s9QhHHVcBM3mTtAKxaosn
         c4naNiSIoxuoYGoTRoO5g48F8z/m2LujoIU4mqWzkANynvMdMaom+QsBADCUETv0s5PO
         5gGI5ctYrr61u0fUNgaZ6K2bDsksriCwGBlE9o8Krprao1lmfdrsLqOAxgPc/PYfvXao
         sLIv700oMEtCfG8wUsdyMtm8ZtvLgcvtrF6Kzwap7Ps1+zEjPMPjzVny39tuN3nf32lG
         Gn95xYpSHOfNkXdkro42tpGPyRlnwruRDOZIJKuLHalUa9MDMK6vgBa1FO8bZkSZAlp6
         LI+w==
X-Gm-Message-State: AOJu0YyUeebwnbNcDJf2Y0f2/RuspaSARUToTJxMWFRtm/x/fUyZxNsW
	Q1g7hfGl5XLZSCtZK7nyrZoFC7rufEjSNaTbKZSc9Js0PJyhHELC9skFWyzV+dQR
X-Gm-Gg: AZuq6aK9VDvriM8dRvUjiMnzzZUmbCSdbixIa+fgf1VhpWTehLz948rw4YCrrBec7my
	pbap8OuFJOSc1aGbh9RvjOpmg2QWj4dvUivjwZkq+i+5SZS02kLrw7izgT7xft2J87LRezFyW5p
	51xVyJV6b1v+GmfTEfmkogTwmZwx/amqztvu/OsPgH1XuEX1R58q+OCIMk55TVixohR+1PX4c1P
	kYiMziv5NeyqZMIzg+GpTpLzcE1DDtB+hC5UrwkB/DMJZwyUzbc9Mx1EtmG6J/AlVRamjafI2lK
	n0FkdfMotKdJaVckpdECijUB1Vw1jKK2W+jPx9UZhUCf/JxhL4aBNBpNy8RAaaqo7VazzX4uivn
	iHyr29mGacfGL1J/0QPkZRZM3h1PMKgSkdalJ2TnOoy1T2ggq81pgCl7E7lVM4jbDK79oQq5vrL
	039TvaA/vbnZ7CtYXGcLTLdHnFwq13YOB7UZbArD4f2dwQ2KEVGFqy7A==
X-Received: by 2002:a05:6512:24c1:b0:59f:6c3b:6d35 with SMTP id 2adb3069b0e04-59f6c3b6f0cmr991116e87.45.1771090106886;
        Sat, 14 Feb 2026 09:28:26 -0800 (PST)
Received: from archlinux ([37.77.111.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-59e5f568737sm2254522e87.21.2026.02.14.09.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 14 Feb 2026 09:28:25 -0800 (PST)
From: Krdyan Areg <areg.krdian@gmail.com>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Krdyan Areg <areg.krdian@gmail.com>
Subject: [PATCH 2/4] kbdfile: remove redundant NULL check in findfile_by_fullname
Date: Sat, 14 Feb 2026 20:27:31 +0300
Message-ID: <20260214172813.1075064-2-areg.krdian@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260214172813.1075064-1-areg.krdian@gmail.com>
References: <20260214172813.1075064-1-areg.krdian@gmail.com>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The loop condition suffixes[i] already ensures that suffixes[i] is non-NULL at each iteration.
The inner NULL check is dead code and can never be executed.

Signed-off-by: Krdyan Areg <areg.krdian@gmail.com>
---
 src/libkbdfile/kbdfile.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/src/libkbdfile/kbdfile.c b/src/libkbdfile/kbdfile.c
index 5b1ee6d..2e6347f 100644
--- a/src/libkbdfile/kbdfile.c
+++ b/src/libkbdfile/kbdfile.c
@@ -280,9 +280,6 @@ findfile_by_fullname(const char *fnam, const char *const *suffixes, struct kbdfi
 	fp->flags &= ~KBDFILE_COMPRESSED;
 
 	for (i = 0; suffixes[i]; i++) {
-		if (suffixes[i] == NULL)
-			continue; /* we tried it already */
-
 		if (kbdfile_pathname_sprintf(fp, "%s%s", fnam, suffixes[i]) < 0)
 			continue;
 
-- 
2.52.0

