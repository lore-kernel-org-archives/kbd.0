Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.2 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Sun, 20 Jan 2013 13:32:12 -0500
Message-Id: <1358706733-30611-1-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 1.8.0.2
Subject: [kbd] [PATCH 1/2] [loadkeys branch] fix up libtool warnings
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

Use AM_PROG_AR with newer automake, and drop old libtool prog.

Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 configure.ac | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index c89b042..15fa07d 100644
--- a/configure.ac
+++ b/configure.ac
@@ -23,9 +23,10 @@ AC_PROG_SED
 AC_PROG_INSTALL
 AC_PROG_LN_S
 AC_PROG_MAKE_SET
-AC_PROG_LIBTOOL
 AC_CANONICAL_HOST
 
+dnl older versions of automake didn't include this macro
+m4_ifdef([AM_PROG_AR], [AM_PROG_AR])
 LT_INIT
 
 AM_GNU_GETTEXT_VERSION([0.14.1])
-- 
1.8.0.2


