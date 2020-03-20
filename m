Return-Path: <bjarniig@hi.is>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,RP_MATCHES_RCVD,
 WEIRD_QUOTING autolearn=ham autolearn_force=no version=3.4.1
DKIM-Filter: OpenDKIM Filter v2.11.0 inpost.hi.is 02KJ7ZRb031930
Date: Fri, 20 Mar 2020 19:07:35 +0000
From: Bjarni Ingi Gislason <bjarniig@rhi.hi.is>
To: kbd@lists.altlinux.org
Message-ID: <20200320190734.GA27944@rhi.hi.is>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Sender: bjarniig@hi.is
User-Agent: Mutt/1.5.20 (2009-12-10)
X-Mailman-Approved-At: Fri, 20 Mar 2020 23:00:46 +0300
Subject: [kbd] [PATCH] docs/man/man5: Fix warnings from "groff"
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
X-List-Received-Date: Fri, 20 Mar 2020 19:07:38 -0000

Output is from: test-groff -b -e -mandoc -T utf8 -rF0 -t -w w -z

  [ "test-groff" is a developmental version of "groff" ]

Input file is ./docs/man/man5/keymaps.5

<docs/man/man5/keymaps.5>:81 (macro BI): only 1 argument, but more are expected
<docs/man/man5/keymaps.5>:94 (macro BI): only 1 argument, but more are expected
<docs/man/man5/keymaps.5>:336 (macro BI): only 0 argument, but more are expected
an-end-check:<docs/man/man5/keymaps.5>: Warning: Different number of .RS and .RE calls, an-RS-open=1 at end of file

Signed-off-by: Bjarni Ingi Gislason <bjarniig@rhi.hi.is>
---
 docs/man/man5/keymaps.5 | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/docs/man/man5/keymaps.5 b/docs/man/man5/keymaps.5
index 4d9fe52..82d5903 100644
--- a/docs/man/man5/keymaps.5
+++ b/docs/man/man5/keymaps.5
@@ -78,7 +78,7 @@ represent keyboard actions, of which up to 256 can be bound to a single
 key. The actions available include outputting character codes or
 character sequences, switching consoles or keymaps, booting the machine
 etc. (The complete list can be obtained from dumpkeys(1) by saying
-.BI " dumpkeys -l"
+.B " dumpkeys -l"
 \&.)
 .LP
 Each
@@ -91,7 +91,7 @@ If Shift+CapsLock should not produce a lower case symbol, put lines like
 .LP
 .RS
 .nf
-.BI "keycode 30 = +a  A"
+.B "keycode 30 = +a  A"
 .fi
 .RE
 .LP
@@ -333,8 +333,7 @@ key action code sends. The syntax of string definitions is:
 .B string
 .I keysym
 .B =
-.BI
-"text"
+.BI """" text """"
 .RE
 .LP
 .I text
@@ -429,6 +428,7 @@ the "spare" action code F100 not normally bound to any key.
 .nf
 altgr keycode 32 = F100
 string F100 = "du\\ndf\\n"
+.RE
 .LP
 .SH "SEE ALSO"
 .BR loadkeys (1),
-- 
2.25.1

