Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
X-Originating-IP: [81.106.150.188]
X-Spam: 0
X-Authority: v=2.0 cv=UoM7rJMB c=1 sm=1 a=DGj713NdaxKrsjjgQne7PA==:17
	a=wom5GMh1gUkA:10 a=XhHe2Mr63SoA:10 a=uObrxnre4hsA:10 a=IkcTkHD0fZMA:10
	a=NLZqzBF-AAAA:8 a=t3JdMln6FlIA:10 a=bH78PYQqAAAA:8
	a=t_e_IqRfFCGX5JqVZd0A:9
	a=QEXdDO2ut3YA:10 a=DGj713NdaxKrsjjgQne7PA==:117
Date: Sat, 3 Aug 2013 02:48:31 +0100
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20130803014830.GA10394@milliways>
References: <51F7A478.5070509@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <51F7A478.5070509@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Subject: Re: [kbd] kbd-2.0.0wip (development)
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
X-List-Received-Date: Sat, 03 Aug 2013 01:48:42 -0000

On Tue, Jul 30, 2013 at 03:33:12PM +0400, Alexey Gladkov wrote:
> Greetings!
> 
> This is another snapshot. Some changes:
> 
> * Migration on dynamic arrays. Now the library can handle
>   keycodes > NR_KEYS, but kernel can't;
> * Same for keymaps, function keys and compose definitions;
> * Simple API documentation added.
> 
> As always, I'd be very grateful if you can help in testing this version.
> 
> ftp://devel.altlinux.org/legion/kbd/kbd-2.0.0wip-20130730.tar.gz
> 
 Tested on linuxfromscratch from late April, I don't have a newer
system.

This is with gcc-4.8.0 and bison-2.7, I don't have bison-3.0
installed (there are notes of breakage in a few packages).

 All the new tests pass.  All my own weird and wonderful compose
sequences in my own keymap seem to work, to the extent that my font
supports them (e.g. menu comma s for s with comma, menu - d for d
stroke, and accents on the keys used as dead keys in the uk xorg
map).

 Seems fine.

 I'll note that in lfs we don't rate resizecons (it needs svgalib to
provide the video mode files, we think that is defunct but no doubt
someone who has existing video mode files can test tresizecons), our
existing seds need a minor modification (the man8 Makefile.in is now
in docs/man instead of man/ ) but that's no problem.

ĸen
-- 
das eine Mal als Tragödie, das andere Mal als Farce

