Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-6.5 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL,
 RCVD_IN_DNSWL_HI,RP_MATCHES_RCVD,SPF_PASS autolearn=ham autolearn_force=no
 version=3.4.0
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Wed, 16 Dec 2015 15:18:52 -0500
Message-Id: <1450297132-17226-2-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 2.6.2
In-Reply-To: <1450297132-17226-1-git-send-email-vapier@gentoo.org>
References: <1450297132-17226-1-git-send-email-vapier@gentoo.org>
Subject: [kbd] [PATCH 2/2] ignore generated files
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
X-List-Received-Date: Wed, 16 Dec 2015 20:19:05 -0000

---
 .gitignore | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/.gitignore b/.gitignore
index cc0a953..5da7949 100644
--- a/.gitignore
+++ b/.gitignore
@@ -12,6 +12,7 @@ Makefile.in
 aclocal.m4
 config.cache
 config.h
+config.h.in
 config.guess
 config.status
 config.sub
@@ -19,12 +20,24 @@ config.log
 configure
 stamp-h1
 depcomp
+INSTALL
 install-sh
 libtool
 missing
 Makefile
+config/ar-lib
+config/compile
+config/ltmain.sh
+config/mkinstalldirs
+config/test-driver
+config/ylwrap
 docs/reference/libkeymap/Doxyfile
 docs/reference/libkeymap/html
+m4/libtool.m4
+m4/ltoptions.m4
+m4/ltsugar.m4
+m4/ltversion.m4
+m4/lt~obsolete.m4
 src/chvt
 src/clrunimap
 src/deallocvt
@@ -59,7 +72,12 @@ src/libkeymap/analyze.c
 src/libkeymap/analyze.h
 src/libkeymap/parser.c
 src/libkeymap/parser.h
+tests/libkeymap-bkeymap
+tests/libkeymap-charset
+tests/libkeymap-dumpkeys
 tests/libkeymap-init
 tests/libkeymap-keys
 tests/libkeymap-kmap
+tests/libkeymap-mktable
 tests/libkeymap-parse
+tests/libkeymap-showmaps
-- 
2.6.2


