Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.2 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Sun,  2 Dec 2012 16:16:46 -0500
Message-Id: <1354483006-17453-3-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 1.7.12.4
In-Reply-To: <1354483006-17453-1-git-send-email-vapier@gentoo.org>
References: <1354483006-17453-1-git-send-email-vapier@gentoo.org>
Subject: [kbd] [PATCH 3/3] ignore config.cache files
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
X-List-Received-Date: Sun, 02 Dec 2012 21:16:58 -0000

These show up when doing `./configure -C`.

Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index ba624ac..2f86825 100644
--- a/.gitignore
+++ b/.gitignore
@@ -6,6 +6,7 @@ autom4te.cache
 Makefile.in
 !po/Makefile.in
 aclocal.m4
+config.cache
 config.h
 config.guess
 config.status
-- 
1.7.12.4


