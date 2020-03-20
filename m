Return-Path: <bjarniig@hi.is>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,RP_MATCHES_RCVD
 autolearn=ham autolearn_force=no version=3.4.1
DKIM-Filter: OpenDKIM Filter v2.11.0 inpost.hi.is 02K2COt9023128
Date: Fri, 20 Mar 2020 02:12:24 +0000
From: Bjarni Ingi Gislason <bjarniig@rhi.hi.is>
To: kbd@lists.altlinux.org
Message-ID: <20200320021223.GA32604@rhi.hi.is>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Sender: bjarniig@hi.is
User-Agent: Mutt/1.5.20 (2009-12-10)
X-Mailman-Approved-At: Fri, 20 Mar 2020 12:30:57 +0300
Subject: [kbd] [PATCH] docs/man/man1misc: Fix a warning from "groff" and
	spaces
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
X-List-Received-Date: Fri, 20 Mar 2020 02:12:28 -0000

1) Remove space at end of lines:

splitfont.1:9:.I fontfile
splitfont.1:18:This works for Linux console fonts, without PSF headers,

2) Fix a warning from "groff".

Output is from: test-groff -b -e -mandoc -T utf8 -rF0 -t -w w -z

  [ "test-groff" is a developmental version of "groff" ]

Input file is ./docs/man/man1misc/splitfont.1

troff: <docs/man/man1misc/splitfont.1>:14: warning: macro 'splitfont' not defined (possibly missing space after 'sp')

Signed-off-by: Bjarni Ingi Gislason <bjarniig@rhi.hi.is>
---
 docs/man/man1misc/splitfont.1 | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/docs/man/man1misc/splitfont.1 b/docs/man/man1misc/splitfont.1
index 573bc3b..60e1b1d 100644
--- a/docs/man/man1misc/splitfont.1
+++ b/docs/man/man1misc/splitfont.1
@@ -6,16 +6,16 @@ splitfont \- extract characters from an ISO-type font.
 .SH SYNOPSIS
 .B
 splitfont
-.I fontfile 
+.I fontfile
 .I <character range>...
 
 .SH DESCRIPTION
 The command
-.splitfont
+.B splitfont
 removes characters from a given font file; it removes all the
 specified characters from the named font file.
 .P
-This works for Linux console fonts, without PSF headers, 
+This works for Linux console fonts, without PSF headers,
 and containing just 256 characters.
 .P
 The character range is of the form
-- 
2.25.1

