Return-Path: <felix.janda@posteo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.2 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	RP_MATCHES_RCVD, SPF_PASS autolearn=ham autolearn_force=no version=3.4.0
Date: Thu, 4 Dec 2014 20:56:59 +0100
From: Felix Janda <felix.janda@posteo.de>
To: kbd@lists.altlinux.org
Message-ID: <20141204195659.GB5691@euler>
References: <cover.1417719742.git.felix.janda@posteo.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1417719742.git.felix.janda@posteo.de>
User-Agent: Mutt/1.5.22 (2013-10-16)
X-Mailman-Approved-At: Thu, 04 Dec 2014 23:34:37 +0400
Subject: [kbd] [PATCH 1/4] src/kbdrate: iconv from iso-8859-2 to utf8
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
X-List-Received-Date: Thu, 04 Dec 2014 19:57:41 -0000

---
 src/kbdrate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/kbdrate.c b/src/kbdrate.c
index 2ab8388..712a1a7 100644
--- a/src/kbdrate.c
+++ b/src/kbdrate.c
@@ -57,7 +57,7 @@ beats rebuilding the kernel!
   kbdrate now first tries if the KDKBDREP ioctl is available. If it
   is, it is used, else the old method is applied.
 
-  1999-02-22 Arkadiusz Mi∂kiewicz <misiek@misiek.eu.org>
+  1999-02-22 Arkadiusz Mi≈õkiewicz <misiek@misiek.eu.org>
   - added Native Language Support
 
   1999-03-17
-- 
2.0.4


