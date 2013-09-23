Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
X-Originating-IP: [81.106.150.188]
X-Spam: 0
X-Authority: v=2.0 cv=UoM7rJMB c=1 sm=1 a=DGj713NdaxKrsjjgQne7PA==:17
	a=wom5GMh1gUkA:10 a=nAOOgVqSecoA:10 a=uObrxnre4hsA:10 a=IkcTkHD0fZMA:10
	a=NLZqzBF-AAAA:8 a=o2Iduc12flQA:10 a=pGLkceISAAAA:8
	a=RW8N6JkKrpaLUWZr8fkA:9
	a=QEXdDO2ut3YA:10 a=MSl-tDqOz04A:10 a=B-3fI2oQD7mnC1MZ:21
	a=X3hgb1jUeW-eDej-:21 a=DGj713NdaxKrsjjgQne7PA==:117
Date: Mon, 23 Sep 2013 01:31:57 +0100
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
Message-ID: <20130923003157.GA27169@milliways>
References: <20130920002712.GA18001@milliways>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20130920002712.GA18001@milliways>
User-Agent: Mutt/1.5.21 (2010-09-15)
Cc: kbd@lists.altlinux.org
Subject: Re: [kbd] Test failures in kbd-2.0.0 on ppc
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
X-List-Received-Date: Mon, 23 Sep 2013 00:32:07 -0000

On Fri, Sep 20, 2013 at 01:27:12AM +0100, Ken Moffat wrote:
> =========================================
> 2 of 8 tests failed
> Please report to gladkov.alexey@gmail.com
> =========================================

 The situation is a bit more serious than I thought.  Mac keyboards
were generally dire and weird, plus I use a KVM switch to share one
keyboard and monitor between my desktop machines, so I've got a
regular x86 British keyboard.  This has always worked ok (apart from
the 101st key being not recognized - that's a kernel problem), and I
normally use my own keymap [ uk-utf ] to add a lot of things and to
make the compose settings for accents closer to the Xorg dead keys.

 With kbd-2.0 (whether compiled with or without the separate lib),
loadkeys returns a status of 0 but doesn't change the keymap.  Same
with the shipped uk map.  I've now dropped back to 1.15.5 here and
my own keymap is working fine.

 For anyone else who wants to test this, and who has a ppc with a
regular US keyboard, "loadkeys uk" ought to load the British map
(double quotes on shifted 2, at-sign on shifted comma, pound
(sterling) on shifted 3 instead of has-sign.  And if working,
"loadkeys us" ought to restore it.

 I repeat that this is with everything else up-to-date, maybe it
still works with old toolchains, I don't know.

ĸen
-- 
das eine Mal als Tragödie, dieses Mal als Farce

