Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Date: Wed, 17 Jun 2009 20:05:08 +0200
Message-Id: <1245261908-9736-1-git-send-email-michi@uiae.at>
X-Mailer: git-send-email 1.6.3.1
Subject: [kbd] [PATCH] Add support for Brl_dot9 and Brl_dot10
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
X-List-Received-Date: Wed, 17 Jun 2009 18:05:31 -0000

The keysyms have been supported by Linux kernels since 2.6.23.

This patch was submitted by Samuel Thibault <sthibault@debian.org>.

Signed-off-by: Michael Schutte <michi@uiae.at>
---
 src/ksyms.c |    4 +++-
 1 files changed, 3 insertions(+), 1 deletions(-)

diff --git a/src/ksyms.c b/src/ksyms.c
index a322f70..3b9dd78 100644
--- a/src/ksyms.c
+++ b/src/ksyms.c
@@ -1511,7 +1511,9 @@ static const char *brl_syms[] = {
 	"Brl_dot5",
 	"Brl_dot6",
 	"Brl_dot7",
-	"Brl_dot8"
+	"Brl_dot8",
+	"Brl_dot9",
+	"Brl_dot10"
 };
 
 #define E(x) { x, sizeof(x) / sizeof(x[0]) }
-- 
1.6.3.1


