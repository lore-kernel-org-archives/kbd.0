Return-Path: <mforney@mforney.org>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID autolearn=ham autolearn_force=no version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mforney-org.20150623.gappssmtp.com; s=20150623;
 h=from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=nE8t9a1/AG6QKluZ+XwecEiunbXvu3wNCRvFH3ZiaCE=;
 b=dUO6hTGxMrFnk+IVE3BlZcMVt3QlgnnwmblUWmJNX80LmqqdRaWSlFVNkzY/h1Eyvu
 j0hyZePTad+1DgPYQAiIN+g8LhgpQPK8l52s/aC1K48s1jr7tq9jBBabT49tfvrsaOPA
 ommTFp4v+SW3UMK5OgrOnQK6bFfEiGVKIRDRS69kh1PrOjQpe2cf4+XC6mFC0UG9CWIE
 tS/gNAT9S3jeFoDp/R5Zo0V/O2phx19hbJOM6Bq1/RdAK9yzl84do3Jva/mMXbzJgyER
 Wuii5VX8IhgynFdsobxTSo7dvwUhFAo/VSNiML1LS9WbDHLjeV064w62umph3Fnh7lp+
 wE2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=nE8t9a1/AG6QKluZ+XwecEiunbXvu3wNCRvFH3ZiaCE=;
 b=tPXqpMHECbsGmF8qrtyuOLtqmGilqyli67lKfxFPThKJH/0HzmyOL0TWdTsOknQ5Dq
 nWORYFXITb21TRK7yz0eg0ybdMeQbCQR4fP1xFwzgSXAnA313okdPRqWbqhTrdjQAJMx
 R4+rMtWbiQ4XMBog6G0i5RqpYanuGm4XDANR7UVfitErFrI8aZOCkKbdg8rx5JjmiFjW
 Dq5BwPWdEwYGr6NN3tE6o9QDYlHx6zYEW9THi9HBX7ryJpikBaelHzaL1dlvHOE9FyVF
 3HX4An0uxytPbqVuUxLGiFoU1U5kGc35E5oHEMxhWxbxEYkFLisrglyVSqneJ0VsBZ0+
 zu1A==
X-Gm-Message-State: APjAAAW2wRY6DySIc+7xizkziU/2GSzNesZu0SSctrPmDEFb6ZQlRfOC
 z2trbnEtFdXk2w/qsMJZp1eXr3Uo9zn58A==
X-Google-Smtp-Source: APXvYqw6yqPIcAYN4ZMUqfGhovMGOVwe7ItStpn9syfoqwwcaWZC0zj0jLrS+5pbCcr2WYzfatHzpw==
X-Received: by 2002:a63:f953:: with SMTP id q19mr1268527pgk.367.1561603296420; 
 Wed, 26 Jun 2019 19:41:36 -0700 (PDT)
From: Michael Forney <mforney@mforney.org>
To: kbd@lists.altlinux.org
Date: Wed, 26 Jun 2019 19:41:35 -0700
Message-Id: <20190627024135.11424-1-mforney@mforney.org>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: [kbd] [PATCH] libkeymap: Include sys/types.h in array.h for ssize_t
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.12
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/options/kbd>,
 <mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
 <mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Thu, 27 Jun 2019 02:41:44 -0000

This fixes the build with musl libc.

Signed-off-by: Michael Forney <mforney@mforney.org>
---
 src/libkeymap/keymap/array.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/libkeymap/keymap/array.h b/src/libkeymap/keymap/array.h
index 43a5198..3ff0af0 100644
--- a/src/libkeymap/keymap/array.h
+++ b/src/libkeymap/keymap/array.h
@@ -2,6 +2,7 @@
 #define LK_ARRAY_H
 
 #include <sys/param.h>
+#include <sys/types.h>
 
 /**
  * @brief Basic structure for array implementation.
-- 
2.20.1


