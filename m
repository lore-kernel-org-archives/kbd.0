Return-Path: <vapier@gentoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-6.0 required=5.0 tests=AWL, BAYES_00, OBSCURED_EMAIL,
	RCVD_IN_DNSWL_MED,SPF_PASS autolearn=ham version=3.2.5
From: Mike Frysinger <vapier@gentoo.org>
To: kbd@lists.altlinux.org
Date: Sun, 30 Oct 2011 19:36:17 -0400
Message-Id: <1320017777-16417-1-git-send-email-vapier@gentoo.org>
X-Mailer: git-send-email 1.7.6.1
Subject: [kbd] [PATCH] dvorak-ru.map: uncompress file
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
X-List-Received-Date: Sun, 30 Oct 2011 23:36:56 -0000

This shouldn't be gzipped in git.

Reported-by: Ilia Pozhilov <ilyapoz@gmail.com>
Signed-off-by: Mike Frysinger <vapier@gentoo.org>
---
 data/keymaps/i386/dvorak/dvorak-ru.map |  Bin 2612 -> 10416 bytes
 1 files changed, 0 insertions(+), 0 deletions(-)

diff --git a/data/keymaps/i386/dvorak/dvorak-ru.map b/data/keymaps/i386/dvorak/dvorak-ru.map
index d85258739c8ee10c408baf991b7895170828d346..17cdf6a4e785d1c9e06d592444d24d248e95d9d6 100644
GIT binary patch
literal 10416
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

literal 2612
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
WOr8ev!y_~W=l=r>(ZfoxC;$K!SO6;k

-- 
1.7.6.1


