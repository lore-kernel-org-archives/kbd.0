Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.1 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Wed,  9 Apr 2008 23:32:40 -0400
Message-Id: <1207798360-7912-1-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 1.5.4.4
Subject: [kbd] [PATCH] setleds/sparc: drop asm/kbio.h include
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Apr 2008 03:32:46 -0000

Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 src/setleds.c |    4 ----
 1 files changed, 0 insertions(+), 4 deletions(-)

diff --git a/src/setleds.c b/src/setleds.c
index 6863741..6f1a6db 100644
--- a/src/setleds.c
+++ b/src/setleds.c
@@ -14,10 +14,6 @@
 #include "nls.h"
 #include "version.h"
 
-#ifdef __sparc__
-#include <asm/kbio.h>
-#endif
-
 static void
 usage(void)
 {
-- 
1.5.4.4


