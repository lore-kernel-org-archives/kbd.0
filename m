Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Date: Mon,  1 Jun 2009 11:21:05 +0200
Message-Id: <1243848065-6509-2-git-send-email-michi@uiae.at>
X-Mailer: git-send-email 1.6.3.1
In-Reply-To: <1243848065-6509-1-git-send-email-michi@uiae.at>
References: <1243848065-6509-1-git-send-email-michi@uiae.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [kbd] =?utf-8?b?W1BBVENIXSBkdW1wa2V5czogVXNlIFUr4oCmIGluIOKAnGNv?=
	=?utf-8?q?mpose=E2=80=9D_lines_if_KDGKBDIACRUC_is_available?=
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
X-List-Received-Date: Mon, 01 Jun 2009 09:21:27 -0000

This makes dumpkeys | loadkeys idempotent even if no “-c charset” option
is used with dumpkeys.

Signed-off-by: Michael Schutte <michi@uiae.at>
---
 src/dumpkeys.c |    4 +---
 1 files changed, 1 insertions(+), 3 deletions(-)

diff --git a/src/dumpkeys.c b/src/dumpkeys.c
index 30900a5..326ec37 100644
--- a/src/dumpkeys.c
+++ b/src/dumpkeys.c
@@ -249,9 +249,7 @@ dump_diacs(void) {
 		outchar(kd.kbdiacruc[i].diacr & 0xff);
 		printf(" ");
 		outchar(kd.kbdiacruc[i].base & 0xff);
-		printf(" to ");
-		outchar(convert_code(kd.kbdiacruc[i].result ^ 0xf000, TO_8BIT));
-		printf("\n");
+		printf(" to U+%04x\n", kd.kbdiacruc[i].result);
 	}
 #else
 	for (i = 0; i < kd.kb_cnt; i++) {
-- 
1.6.2.4


