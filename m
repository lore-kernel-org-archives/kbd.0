Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.2 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Sun, 20 Jan 2013 13:39:56 -0500
Message-Id: <1358707196-30885-1-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 1.8.0.2
Subject: [kbd] [PATCH] [loadkeys branch] ignore new files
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
X-List-Received-Date: Sun, 20 Jan 2013 18:45:21 -0000

Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 .gitignore | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/.gitignore b/.gitignore
index e9fc35f..3e01fcf 100644
--- a/.gitignore
+++ b/.gitignore
@@ -2,7 +2,10 @@
 *.a
 *.o
 *.1
+*.l[ao]
 *.8
+.deps
+.libs
 autom4te.cache
 Makefile.in
 !po/Makefile.in
@@ -16,9 +19,9 @@ configure
 stamp-h1
 depcomp
 install-sh
+libtool
 missing
 Makefile
-src/.deps
 src/chvt
 src/clrunimap
 src/deallocvt
@@ -49,7 +52,7 @@ src/showconsolefont
 src/showkey
 src/spawn_console
 src/spawn_login
-src/loadkeys.analyze.c
-src/loadkeys.analyze.h
-src/loadkeys.parse.c
-src/loadkeys.parse.h
+src/libkeymap/analyze.c
+src/libkeymap/analyze.h
+src/libkeymap/parse.c
+src/libkeymap/parse.h
-- 
1.8.0.2


