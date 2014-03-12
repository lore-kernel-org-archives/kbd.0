Return-Path: <myllynen@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_HI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham version=3.2.5
Message-ID: <53200B3D.80702@redhat.com>
Date: Wed, 12 Mar 2014 09:22:37 +0200
From: Marko Myllynen <myllynen@redhat.com>
Organization: Red Hat
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131028 Thunderbird/17.0.10
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <52F0FF2E.4080409@redhat.com> <530314AB.4060700@gmail.com>
	<5319A2FF.4070907@redhat.com> <5319A879.4070301@gmail.com>
In-Reply-To: <5319A879.4070301@gmail.com>
Content-Type: multipart/mixed; boundary="------------020102030909000305080600"
X-Scanned-By: MIMEDefang 2.67 on 10.5.11.11
Subject: Re: [kbd] eurlatgr - new Linux console font
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.12
Precedence: list
Reply-To: myllynen@redhat.com,
	Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/options/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Wed, 12 Mar 2014 07:22:56 -0000

This is a multi-part message in MIME format.
--------------020102030909000305080600
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

On 2014-03-07 13:07, Alexey Gladkov wrote:
> 07.03.2014 14:44, Marko Myllynen wrote:
>> On 2014-02-18 10:07, Alexey Gladkov wrote:
>>> On 04.02.2014 18:54, Marko Myllynen wrote:
>>>> Please include eurlatgr.psfu in a future release of kbd.
>>>
>>> Applied, thanks!
>>
>> I noticed Google doesn't find these emails from the archives so I think
>> we could add a README file for the font for future reference, patch
>> attached. While creating it, I noticed U+2191 and U+2192 were swapped so
>> let's fix that also.

sigh, I accidentally used an old unicode map file which lacked a couple
of remappings so the attached patch adds them back. While at it, we can
use the opportunity to add two more currency remappings which might be
relevant in the European context, also included in the patch.

I've double checked the patch and it should finally complete this saga.

Thanks,

-- 
Marko Myllynen

--------------020102030909000305080600
Content-Type: text/plain; charset=UTF-8;
 name="0001-eurlatgr-readd-accidentally-dropped-remappings.patch"
Content-Transfer-Encoding: 8bit
Content-Disposition: attachment;
 filename*0="0001-eurlatgr-readd-accidentally-dropped-remappings.patch"

>From 071776b62674280532c10f36fcb6169746fa290c Mon Sep 17 00:00:00 2001
From: Marko Myllynen <myllynen@redhat.com>
Date: Mon, 10 Mar 2014 16:37:49 +0200
Subject: [PATCH] eurlatgr: readd accidentally dropped remappings

651b8c accidentally dropped 4 remappings, add them back.

Add two recent currency symbols U+20BA and U+20BD while at it.
---
 data/consolefonts/README.eurlatgr |    4 +++-
 data/consolefonts/eurlatgr.psfu   |  Bin 10516 -> 10528 bytes
 2 files changed, 3 insertions(+), 1 deletions(-)

diff --git a/data/consolefonts/README.eurlatgr b/data/consolefonts/README.eurlatgr
index 8c6f155..50bc10d 100644
--- a/data/consolefonts/README.eurlatgr
+++ b/data/consolefonts/README.eurlatgr
@@ -75,7 +75,7 @@ NEXTSTEP
 
 Attached is also the complete list of glyphs supported by the font. By 
 remapping identical or similar characters to same positions the number 
-of glyphs (652) is way over the 512 limit. In the character list the 
+of glyphs (654) is way over the 512 limit. In the character list the 
 order shows remappings so when you see for example the following, it is 
 possible to figure out what is being remapped to what (you can of course 
 use psfgettable(1) to extract the exact mappings from the font file 
@@ -332,6 +332,8 @@ U+20A7 PESETA SIGN                                                   ₧
 U+20AF DRACHMA SIGN                                                  ₯
 U+20A9 WON SIGN                                                      ₩
 U+20B4 HRYVNIA SIGN                                                  ₴
+U+20BA TURKISH LIRA SIGN                                             ₺
+U+20BD RUBLE SIGN                                                    ₽
 U+2638 WHEEL OF DHARMA                                               ☸
 U+0128 LATIN CAPITAL LETTER I WITH TILDE                             Ĩ
 U+013B LATIN CAPITAL LETTER L WITH CEDILLA                           Ļ
diff --git a/data/consolefonts/eurlatgr.psfu b/data/consolefonts/eurlatgr.psfu
index 12311e1965281473a002fec9f30b5731bf938ed5..e7fce2f4eeae59d4279aef0e1bb887fb1c81d2f5 100644
GIT binary patch
delta 38
ucmbOdv><512?fT|$;TB!nd+D~%P9U~WZj~$OJVP1apiEvlFhlw%UJ;<YYrX&

delta 25
hcmZ1wG$m-m35Ch06hbyDDE?ubtfU;axk`B%D*%%Q3S0mH

-- 
1.7.1


--------------020102030909000305080600--

