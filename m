Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2980C3E1D12
	for <kbd@lists.linux.dev>; Tue, 25 Aug 2026 12:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.167.49
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1787661847; cv=none; b=JpMv0zm2eKPrhY8rrhN8SfuSJHj/bvzTwYH9/TfDfPSjs41FYv6Pkz5j9p0m67EOB32Vh9d2soE1/ImFxz3U6GtviYCkNPe7Wy7xgTDLlVO1ZYDqvjFSONkSdQ1wfanp5BjM+a+uyu8eJokqZnGlNin83lFG4bfRHCvI/JXGvjE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1787661847; c=relaxed/simple;
	bh=rMiJ+kpGvAU0cXHQ3BUVCJ5U/Y+4GgLfWLqfB9i4I/k=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=oyODg5vwtloDfC6MA6IhJwKwXDiEPENA9Cv+i7KyKPt5QXEzJuDrzBLnYLPe5p9SL2kA73arVE9nzb+DT2vuJea87O8OgIRLj6CjNvGYIxhFyhaLrxJnn8MLgwnE8agL6WJ5NXEt/9hEDCCMRS/1UIKrb0hAhr3r+k60JT0fd6M=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=KxeK5Jn1; arc=none smtp.client-ip=209.85.167.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="KxeK5Jn1"
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5b0115b9e17so4541047e87.0
        for <kbd@lists.linux.dev>; Tue, 25 Aug 2026 05:44:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1787661844; x=1788266644; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddkO9xLfJKfK7Dj8ZAwzkyUS9KrtwNTnG5x+idqxzHQ=;
        b=KxeK5Jn1zled8GyOm/CdA99PxM0zb2i9ep8+7O6ZOGOpNkm5ynSg0KzQhkTrw6Fjrs
         +t82yhnS59Mr214ceBaJqFiFjUFHr562OzTritbg+ySZo0634WeA5BHmlj91hHAjk2h3
         q8SUksz/qVWYDsFF4Q+SeW0Yq2muRPE6uKEVGQUPFYurf+uhzH9IN5Exry13JVQAc7tx
         4HRzQ3RPMoYM2WZN1+edd6CEk1txXK8g9t6AS38bCah4Mm7Hnm0c26OHQ36hroD1DyJX
         dHygKfb8s72W53oz/nwvTRy8GaShelkix8JsGoMzsaYgnsSF56yGYSx0RCw+qvj6E4pa
         J3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1787661844; x=1788266644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddkO9xLfJKfK7Dj8ZAwzkyUS9KrtwNTnG5x+idqxzHQ=;
        b=ac4Q/AEJpQDAWqh9ZMquT+fwy6AYYWLORPrHHPxWGZ6DVeZM1RhNcJ2QxYlLpXyBNJ
         PpCCkCWdyclYrfj0czur4SHpJ5RkuDQkbeyapBShTwudwksNg6PYDsbT4ak3u3RX2Pw4
         HRD1xnNUPKb9vwSKU2+YvX/BC2jhy1pSdWOt/Jbd5SR52N1/cJh0YjxqhmodAZoNFSoz
         OX0+6L1thURtEBhOEGhz+wHIjF8mVxupIiNQZxoVvtGpMk8Ok3Q7G4Kv4hV7XZCXXYOa
         NNaVt23LSbBxS+Wm9+iKrdnE+flF7Fq5I5KCG4bf20ZxK1PhCjlUTJASLdGNEVwGgEp/
         UJPw==
X-Gm-Message-State: AFuF++lrUOWjTpvT1oewa74nIKcje7hMdgjpP3DBwn6RZRu2SP4O7lOV
	nike2W85T+75xleEtuwq+5nEECBrlSARzerQixfrmP7nq2ZJAIHJhU7/hAnHXCVs
X-Gm-Gg: AR+sD132E4I5phb2PM27pYDrgPqA1TbwoOd9kK+54gWXM/Y6N7VRAiRrSidJLbWLF4d
	ZL7AFWyZpYiKUV0sw3cVOVPgpymWmMV1z7PIYRGM3c1Z9M0Z/Ha+98DX3KLHUhbIUhCtP/5kwYC
	f6urDco3Yk6flmRc2YWasjzS4+n4xVdBytsQI9Yrl5CDe/CQrju4w/dGBORZbjSA2YHfaRHsufY
	O8J7jlFEhca7x/9wkHyn01oywK7uP6lxVT4F0lihwbzks4hl7vCCP+cHWiP4/oRSIzvKtqh+D8a
	9+lxVyhEd8GMzl1LxZenPNHdUE+1Tgi9Z8fsW9l38w2GVrtro9T+5yas7e0hYP0H+p/4CQ4SHJ5
	969KznWQY3+UWxGnWNt75M87T8MyFL+lsRYamONNLMxt7CYYFLa0Pb+9mFfrZfFdu6J6TXQJfCQ
	BU64Mo/4St6T4C9Wafu4M1F5//tqk5cJI7apn7i5swq8okp8WCapwlWFMvNFj6Gonm5fYG146vF
	W52NH0Tp21XsV+s0Js=
X-Received: by 2002:a05:6512:131a:b0:5b0:11b4:fd7f with SMTP id 2adb3069b0e04-5b49cd88b3emr1502880e87.10.1787661842871;
        Tue, 25 Aug 2026 05:44:02 -0700 (PDT)
Received: from T490-arch.uio.no ([2001:700:184:1:4f46:7a72:dca2:d1f6])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5b48ce0d6c0sm2346055e87.73.2026.08.25.05.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 25 Aug 2026 05:44:02 -0700 (PDT)
From: Simon Lederhilger <simon.lederhilger@gmail.com>
To: kbd@lists.linux.dev
Cc: Simon Lederhilger <simon.lederhilger@gmail.com>
Subject: [PATCH] Enabling Alt+Shift as Meta for no.map.
Date: Tue, 25 Aug 2026 14:42:46 +0200
Message-ID: <20260825124335.24390-1-simon.lederhilger@gmail.com>
X-Mailer: git-send-email 2.55.0
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The majority Norwegian keyboards use the left Alt button as Meta.
Add map 9 and enable alt_is_meta.

Signed-off-by: Simon Lederhilger <simon.lederhilger@gmail.com>

GitHub Pull Request: https://github.com/legionus/kbd/pull/158
---
 data/keymaps/i386/qwerty/no.map | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/data/keymaps/i386/qwerty/no.map b/data/keymaps/i386/qwerty/no.map
index 40d83ad..ab35e03 100644
--- a/data/keymaps/i386/qwerty/no.map
+++ b/data/keymaps/i386/qwerty/no.map
@@ -1,4 +1,5 @@
-keymaps 0-2,4,6,8,12
+keymaps 0-2,4,6,8-9,12
+alt_is_meta
 include "qwerty-layout"
 include "linux-with-alt-and-altgr"
 	plain keycode  83 = KP_Comma
-- 
2.55.0

