Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780092C3256
	for <kbd@lists.linux.dev>; Thu, 12 Feb 2026 14:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.47
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770905637; cv=none; b=Y1/pv3nlSNwNhamzEllqG1GTlgZ9qV4vP8UwUWN/Cvv5pVkxoxDNQC8zlAeGj7rEYG5OK/PJelXuaEbK2hSjHD3uhHkbnWn8HkRgg6t7e569qPhfjz+OuFGe1OAPLDAeMbb+AUecb6hdRHp9aMWEp3jXDnLMAIO/UWF3h+VIn24=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770905637; c=relaxed/simple;
	bh=GY739KKJsBdvNmCBEpKqrMo+UF59X8eIoaMFoXd/0gc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=F/N6jhHXjJoOuKhtXnNBGhMddUEUNDW7tENYMpKCqVniAF6nBx04g2dhitWoElsylRW/TTjiNxju/DGnzqgoKABOR8RE6TtSyBb/iJFa21BjKrAzViRyJXuIti3suHH0h+vRSkQkXc+Pyqaemmf4n4MPb1U3mDJaoWkcUd3cm6c=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=NU81W2Bf; arc=none smtp.client-ip=209.85.167.47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="NU81W2Bf"
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-59e61e94e1bso1576876e87.0
        for <kbd@lists.linux.dev>; Thu, 12 Feb 2026 06:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770905634; x=1771510434; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=JwUm6HQcp0q8ADkY3YsIgkq0CI3lIWeLLFqnaNtFcyU=;
        b=NU81W2Bfds0B5xcNp2qmmnSedLcnP5giLwCBzVS6PLq/Z0HTxp16u2VPmxH0/QmBDQ
         VUt5UyNzE0oi88hyrPnNg/ABbjUlknJH1AtgePXagM1V6GRTnfGt/N1hQmdiUcFhjYsT
         18Ifo81lmYKAAWAkfBLTT+Sspw+z80StJRhhHqATNWYwFb4syKxWKzClkOfpVotkmn6+
         tO6c/Hf9QDwnHESLjRa14/TzrmMFXPk9bSeY/MwXDwg8p9aqPoCujOAQZ0CdKxjgbODt
         NsLkKkF2Y5O2127tQnyjvHRKPSwaOnOzlG0je8lFHWXDPvnDbHWVY2foJi3p8oJgcxnO
         qIaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770905634; x=1771510434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JwUm6HQcp0q8ADkY3YsIgkq0CI3lIWeLLFqnaNtFcyU=;
        b=ass5JmpDvjg3mJe15vAkyyVNzjTUNqGmjmikK8Avg+WXscskrMKzswJI8x1QpAlUVQ
         ajCmgyVL9TutvDwFRrsRB91UmLGqSVIol5oohIyBkqc5Q8EEnOXz3KULzjM6kq4HNdgU
         fS84DX1EJPYpvtSK6q4wPZUXTlzWW0qMI+YlbNVw0h1piztl5r2tWyP1IW6YUjTc+277
         UgXaArzKxQu+LLeHHvbw01xH7+4txUkXAo3nd9x6wEd8YXGZ1y8cLVWTBhnAE2DsKcln
         yQuDSQtwsrb2Uza4iU3F/L57miDOEiwFlAOJtLOW0C5wTaiGZ5mKuzt1GOg7MQqU0bnI
         OKJg==
X-Gm-Message-State: AOJu0YwmrCK71rKWIlrtyX5VAAjAGl3zd6NuYpm8oqamoWrvpOYlkM2p
	WNYZFCbrzJzZ8Fc/GG4+EE/9vcoLZ2E7odOm246wS5AoZZrtTRqONyTuBrx/Bi3Kb9XL2w==
X-Gm-Gg: AZuq6aJMkVgNOjNMcdGrXUWjXc0JQR+tL0oVfWQDDwlz+6yPfxLb6U7XmMQbZoUSDgF
	Y/8gjbSmubMcqNIDUF84H/BaLJA9N2rGHfx5L9z1vA03Zbmn4jR5lHE/dSBO/4BSjjh0ORkPDND
	ncqAl5fPb7jKtYCeNZ+TMohUPRUU3+p3mKtOtl+fIB5HvUeeSeejCo+BFjrzlJ1wHVh0J8C0Syb
	bJEUlf5MeYHIJYwdi+ASHXkkXIuxP2BTfz/RkovHuhV59PrB0gXqFaIiV2xi7qZ96oV+lEi4gTp
	38jk8aJ4mKchEZp+qSi/HsT+6eQRiavNyB8cWylFny+yWrV2NrNKW/v+5sCNwP0StPAbSJ/gEwK
	VVe0HtXxmjcupO0jfVDV8P0lF5h87+96T7bVh6d7WsGFX6WVMjHbC56aQ4mf//3DdKg2Isa+yu4
	avn2HMJPJX1wyR4iTVJymLIeI8DMIhmXEh9Knmegdchw==
X-Received: by 2002:a05:6512:4601:b0:59e:64d4:12f6 with SMTP id 2adb3069b0e04-59e64d415d1mr940410e87.16.1770905634171;
        Thu, 12 Feb 2026 06:13:54 -0800 (PST)
Received: from archlinux ([5.139.224.95])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-59e5f5706fesm987087e87.40.2026.02.12.06.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 12 Feb 2026 06:13:53 -0800 (PST)
From: Krdyan Areg <areg.krdian@gmail.com>
To: kbd@lists.linux.dev
Cc: Krdyan Areg <areg.krdian@gmail.com>
Subject: [PATCH] setfont: explicitly initialize ptr to NULL
Date: Thu, 12 Feb 2026 17:13:39 +0300
Message-ID: <20260212141339.1187595-1-areg.krdian@gmail.com>
X-Mailer: git-send-email 2.52.0
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Variable 'ptr' is declared but not initialized. If an error occurs before
the first loop iteration, the error path at 'end' label calls free(ptr)
on an uninitialized pointer.

Signed-off-by: Krdyan Areg <areg.krdian@gmail.com>
---
 src/libkfont/setfont.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/libkfont/setfont.c b/src/libkfont/setfont.c
index 45652c0..06dc425 100644
--- a/src/libkfont/setfont.c
+++ b/src/libkfont/setfont.c
@@ -281,7 +281,7 @@ kfont_load_fonts(struct kfont_context *ctx,
 	unsigned char *inbuf, *fontbuf, *bigfontbuf;
 	unsigned int inputlth, fontbuflth, fontsize, height, width;
 	unsigned int bigfontbuflth, bigfontsize, bigheight, bigwidth;
-	unsigned char *ptr;
+	unsigned char *ptr = NULL;
 	struct unicode_list *uclistheads;
 	struct kbdfile *fp = NULL;
 	int i;
-- 
2.52.0

