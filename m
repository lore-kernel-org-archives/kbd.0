Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94C6405F7
	for <kbd@lists.linux.dev>; Sat, 14 Feb 2026 17:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.44
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771090113; cv=none; b=U9CzB5MTh/k+qyFDAlz2ZaNSYVVT9+l62vsw5a/GTG0daNX2Pgsy1s0XfMFmX6Qxk2DdVRSPNnOObVCety1puszWmSMTsw2Twc3J+x5Yfjucb48ujxQgsMtyGiFuqGuYgpHeo5Ro5OAKaQt1vPQEyzhJb1yee9//FFgMl9MqTm0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771090113; c=relaxed/simple;
	bh=s2HY3lbYz5+IdBewoj/F3qBE1GfNkW0ly+rGh86ACnk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NFO9Ij3rxcyH6kCMY+KQyHCdo8d02TW1Y3LorlDZcTUPxkBZvfjG8K7qQ2dgO2OuUsI3mmFH4r5xHr9/pBNs2O5ZiuAQvqUTZteHEpGRglWwxMKLM0v8Vm/0KczFkhUArYLOnP43gEl8GsUlGg2zJ+MCfc0N73evUm7h5PlSzqA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=MbXsywXp; arc=none smtp.client-ip=209.85.167.44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="MbXsywXp"
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-59e65b8e268so1770085e87.2
        for <kbd@lists.linux.dev>; Sat, 14 Feb 2026 09:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771090110; x=1771694910; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=DO3IX/HWRdtPtRAhZdvSW0AKlu3Af+sm5O8Dg4Mw8Q4=;
        b=MbXsywXpwkVcTRW1xTrXzYdoDTH/a/3Nqp8jvyyAkNzr4sTOIzoY0HG+MjPZNBh4KM
         by6NZ5qzI4X0iiUUcvGIeYmPetJsEc1Ezbg6P/KEq5HVBQ9zZHQdtDY2iNfuLyCfDevV
         mjpGcpn/NW6sDJDIopfH3DdBU3VFNmxcLGIsM5/Cz7RcHMwXP7ql0axQ4pBhjBLOW4BJ
         e/o8cOeyxq8jyxJi8rmPp6wKpQ5YE9fg64v+TTUXmfvCFystODE/J/HIR8R0Lm1CTKlD
         5OaMLJ0ZmV01R9Wv4OEvuN0HtIHmTxszioP6Iz+oQ9G2OMsWQGZJ/bGqh0zZKRP97vyt
         r1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771090110; x=1771694910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=DO3IX/HWRdtPtRAhZdvSW0AKlu3Af+sm5O8Dg4Mw8Q4=;
        b=IyJDmdI7edUMNtKQp+vR4qS702tnItvzw7S5/y8K72nfgzGhf6EiCrTSFCRna2sEdA
         AObFgumz8Qp8FwsaLb++RiMDEaqvjm5n/ZEEk2WOuWsQSH6YSBH3l8qQWH2iHNkaYnKv
         fT4ctPgndilDgbY3syLpPKJH8rZr+7M3l1fSOYicf38EyhnT6X8osTK1ZzDJauFGejkp
         PdyI0T6Hz7MrjTv8BHDqcGjfT3GKaVpTQN/Cqpc9DVbtgAgSp7Fj0/+9H+CDCMyJrGpw
         laKwaL+3dJGJcngPWyB5rVMJOonBi0KhNISQRsteh50MT9CpsLu8+29b8bBc0mpV8z6n
         A4Rw==
X-Gm-Message-State: AOJu0YzUKMflpw6dA/LzugJrlXgSxHNfC0Lgc2yBL7jMYbRh/N5wtNCH
	x44DBmgM4KaAanuEq83MrBZkHOUk0wUhNmPcYMSpF4eS4R6/ecWpsyDI1p0dJJZc
X-Gm-Gg: AZuq6aLE4M/68dAPGHkEQSwE0Bvp8D865w3oMKg4zrEa/jguhC+h3wVaCh6W/e7r5yb
	WrLg0Jpk9lC+KxABxeQJjL5Ooeph7+CTE/oN24/JOpXiqrR4j+AiVyWvu+Q3u30yRXbzlhZYysv
	9dr8yOBfFMn+UneV64rDkcslvecTZM7wtA/iAJgzspXddari1S16HI5VW6eAidNARfl1zGBrnd9
	Fc8caZuzdywzJkFM/DRu5LQjSDbEufPNgOTiITjpbXPSZE6vwIsxi07WDDM5kvlQ1fwSXsjJkj0
	k7i5zJnZdf1VpOEZ5GT/5VUoJPRJbaAhFv5Q5xgOML79/xi02oHZnlVPtc7ygDjO3Wip40wzGx1
	jPlgMCFtGcjbYgfBYVXRRl+PB26LN0c2yjYHYJDcd8JSjjPdPEubm6DbP+ReilvfkaNuYWtIx1k
	hjXrwDL4EIITyWI1W/fpJMCK+2cQ85lnQOIXIVZ/0NshT5a5/E2nWlKA==
X-Received: by 2002:a05:6512:31c1:b0:59e:478:6423 with SMTP id 2adb3069b0e04-59ef97ff31emr1869934e87.21.1771090109738;
        Sat, 14 Feb 2026 09:28:29 -0800 (PST)
Received: from archlinux ([37.77.111.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-59e5f568737sm2254522e87.21.2026.02.14.09.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 14 Feb 2026 09:28:29 -0800 (PST)
From: Krdyan Areg <areg.krdian@gmail.com>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com,
	Krdyan Areg <areg.krdian@gmail.com>
Subject: [PATCH 3/4] libkeymap: add NULL check in kt_latin symbol lookup
Date: Sat, 14 Feb 2026 20:27:32 +0300
Message-ID: <20260214172813.1075064-3-areg.krdian@gmail.com>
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

The get_sym() function can return NULL for invalid or unassigned
symbol indices. Passing NULL to strcmp() would cause a crash.

Add a NULL check before comparing symbol names.

Signed-off-by: Krdyan Areg <areg.krdian@gmail.com>
---
 src/libkeymap/ksyms.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/src/libkeymap/ksyms.c b/src/libkeymap/ksyms.c
index 680653b..caf41e2 100644
--- a/src/libkeymap/ksyms.c
+++ b/src/libkeymap/ksyms.c
@@ -293,7 +293,8 @@ kt_latin(struct lk_ctx *ctx, const char *s, int direction)
 			: syms[KT_LATIN].size);
 
 	for (i = 0; i < max; i++) {
-		if (!strcmp(s, get_sym(ctx, KT_LATIN, i)))
+		const char *ksym = get_sym(ctx, KT_LATIN, i);
+		if (ksym && !strcmp(s, ksym))
 			return K(KT_LATIN, i);
 	}
 
-- 
2.52.0

