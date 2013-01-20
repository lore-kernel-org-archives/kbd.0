Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.2 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Sun, 20 Jan 2013 13:32:13 -0500
Message-Id: <1358706733-30611-2-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 1.8.0.2
In-Reply-To: <1358706733-30611-1-git-send-email-vapier@gentoo.org>
References: <1358706733-30611-1-git-send-email-vapier@gentoo.org>
Subject: [kbd] [PATCH 2/2] [loadkeys branch] delete unused var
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
X-List-Received-Date: Sun, 20 Jan 2013 18:45:22 -0000

Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 src/getkeycodes.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/src/getkeycodes.c b/src/getkeycodes.c
index 9bee144..9d6fad6 100644
--- a/src/getkeycodes.c
+++ b/src/getkeycodes.c
@@ -24,7 +24,6 @@ main(int argc, char **argv) {
 	int fd;
 	unsigned int sc, sc0;
 	struct kbkeycode a;
-	int old_kernel = 0;
 
 	set_progname(argv[0]);
 
@@ -43,7 +42,6 @@ main(int argc, char **argv) {
 	a.scancode = 0;
 	a.keycode = 0;
 	if (ioctl(fd, KDGETKEYCODE, &a)) {
-		old_kernel = 1;
 		sc0 = 89;
 	} else
 	for (sc0 = 1; sc0 <= 88; sc0++) {
-- 
1.8.0.2


