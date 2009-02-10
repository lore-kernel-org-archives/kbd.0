Return-Path: <herton@mandriva.com.br>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.4 required=5.0 tests=AWL,BAYES_00,SPF_HELO_PASS
	autolearn=ham version=3.2.5
X-Virus-Scanned: amavisd-new at conectiva.com.br
From: Herton Ronaldo Krzesinski <herton@mandriva.com.br>
Organization: Mandriva
To: kbd@lists.altlinux.org
Date: Tue, 10 Feb 2009 11:31:55 -0200
User-Agent: KMail/1.11.0 (Linux/2.6.28.3-desktop-1mnb; KDE/4.2.0; i686; ; )
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200902101131.56180.herton@mandriva.com.br>
Subject: [kbd] [PATCH] Fix errors when building with -Werror=format-security
	gcc option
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
X-List-Received-Date: Tue, 10 Feb 2009 13:49:19 -0000

Signed-off-by: Herton Ronaldo Krzesinski <herton@mandriva.com.br>
---
 src/ksyms.c           |    2 +-
 src/setfont.c         |    2 +-
 src/setmetamode.c     |    2 +-
 src/showconsolefont.c |    4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/src/ksyms.c b/src/ksyms.c
index a322f70..35fed29 100644
--- a/src/ksyms.c
+++ b/src/ksyms.c
@@ -1662,7 +1662,7 @@ list_charsets(FILE *f) {
 			if(!strncmp(charsets[i].charset, mm[j], lth)) {
 				if(ct++)
 					fprintf(f, ",");
-				fprintf(f, charsets[i].charset+lth);
+				fprintf(f, "%s", charsets[i].charset+lth);
 			}
 		}
 		fprintf(f, "}");
diff --git a/src/setfont.c b/src/setfont.c
index af3805a..b979cb7 100644
--- a/src/setfont.c
+++ b/src/setfont.c
@@ -725,7 +725,7 @@ saveoldfontplusunicodemap(int fd, char *Ofil) {
 static void
 send_escseq(int fd, char *seq, int n) {
 	if (write(fd, seq, n) != n)  /* maybe fd is read-only */
-		printf(seq);
+		printf("%s", seq);
 }
 
 void
diff --git a/src/setmetamode.c b/src/setmetamode.c
index 4b4aab2..ecbaaa3 100644
--- a/src/setmetamode.c
+++ b/src/setmetamode.c
@@ -41,7 +41,7 @@ report(int meta) {
       default:
 	s = _("Strange mode for Meta key?\n");
     }
-    printf(s);
+    printf("%s", s);
 }
 
 struct meta {
diff --git a/src/showconsolefont.c b/src/showconsolefont.c
index 091bc3b..1ccb81b 100644
--- a/src/showconsolefont.c
+++ b/src/showconsolefont.c
@@ -188,9 +188,9 @@ main (int argc, char **argv) {
 		printf("    ");
 		for(j=0; j < cols && i+j*rows < n; j++) {
 			putchar(BASE + (i%nr)*cols+j);
-			printf(sep);
+			printf("%s", sep);
 			if (j%8 == 7)
-				printf(sep);
+				printf("%s", sep);
 		}
 		putchar('\n');
 		if (i%8 == 7)
-- 
1.6.1.3


