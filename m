Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.4 (2008-01-01) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.4
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Date: Thu, 14 Aug 2008 10:47:25 +0200
Message-Id: <1218703645-4123-1-git-send-email-michi@uiae.at>
X-Mailer: git-send-email 1.5.6.3
Subject: [kbd] [PATCH] Print an error message when calls to exec* functions
	fail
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
X-List-Received-Date: Thu, 14 Aug 2008 08:47:35 -0000

Patch proposed by Ian Jackson <ian@chiark.greenend.co.uk> on
<http://bugs.debian.org/190387>.

Signed-off-by: Michael Schutte <michi@uiae.at>
---
 src/openvt.c |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/src/openvt.c b/src/openvt.c
index 0ae4d54..666b6e9 100644
--- a/src/openvt.c
+++ b/src/openvt.c
@@ -294,6 +294,7 @@ got_vtno:
          execlp(cmd, def_cmd, NULL);
       else
 	 execvp(cmd, &argv[optind]);
+      perror("openvt: exec failed");
       _exit(127);		/* exec failed */
    }
 
-- 
1.5.6.3


