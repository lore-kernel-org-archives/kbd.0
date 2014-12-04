Return-Path: <felix.janda@posteo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.2 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	RP_MATCHES_RCVD, SPF_PASS autolearn=ham autolearn_force=no version=3.4.0
Date: Thu, 4 Dec 2014 20:57:25 +0100
From: Felix Janda <felix.janda@posteo.de>
To: kbd@lists.altlinux.org
Message-ID: <20141204195725.GD5691@euler>
References: <cover.1417719742.git.felix.janda@posteo.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1417719742.git.felix.janda@posteo.de>
User-Agent: Mutt/1.5.22 (2013-10-16)
X-Mailman-Approved-At: Thu, 04 Dec 2014 23:34:37 +0400
Subject: [kbd] [PATCH 3/4] kbdrate.c, openvt.c: include <fcntl.h> for open()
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
X-List-Received-Date: Thu, 04 Dec 2014 19:58:05 -0000

---
 src/kbdrate.c | 1 +
 src/openvt.c  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/src/kbdrate.c b/src/kbdrate.c
index 712a1a7..ec7ec4b 100644
--- a/src/kbdrate.c
+++ b/src/kbdrate.c
@@ -68,6 +68,7 @@ beats rebuilding the kernel!
 
 */
 
+#include <fcntl.h>
 #include <stdio.h>
 #include <unistd.h>
 #include <stdlib.h>
diff --git a/src/openvt.c b/src/openvt.c
index 075136f..24d2709 100644
--- a/src/openvt.c
+++ b/src/openvt.c
@@ -1,3 +1,4 @@
+#include <fcntl.h>
 #include <stdio.h>
 #include <stdarg.h>
 #include <unistd.h>
-- 
2.0.4


