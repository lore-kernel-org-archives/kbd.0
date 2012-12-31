Return-Path: <elavid@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	SPF_PASS autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=hgrl8XNDBMdgb6ETtbQX5+SOi8hdVi07QxveEivQKfg=;
	b=hyO04JkeXjVBQN9Xk06nUQLdHmI1+kvHJUiQMgGlyks6o4LJLXp8N/D17Plxs0+i66
	T96agEv/QOHBN47qHRe/yOgm/t7IFK3w3PP4RexmcwQ+q3/Ip78yeLv78FafnMh1+9NK
	UfMEJPm1SLNJF0yFSIOGETLdd/52vl284RsmqBoRUiw0s7a6jzJ+s/taOZpGY0gCke2H
	yBagmdDidogpwmgammdQ1CGTHi623fWkvU0pfrL7NtNJ62SdzqjPNRtp6d2FQVaucTb0
	mrOXx4kqwJ+y82/Z6B27zs7zV6k6d8BBV5FHd35/64iB9m3HqA9szQ+t8Nc6Ry0BcooG
	0dtQ==
MIME-Version: 1.0
Sender: elavid@gmail.com
In-Reply-To: <50E02BD5.7050000@gmail.com>
References: <CAJ127VxuSYgTr_zy7ei-a8SSw4O5NEopzZsXN76QxnQdMqiNWQ@mail.gmail.com>
	<50E02BD5.7050000@gmail.com>
Date: Sun, 30 Dec 2012 21:14:31 -0800
X-Google-Sender-Auth: i3Y_vNLh5m9DBrTi0VdAIYnhgZU
Message-ID: <CAJ127Vx5ZYA=FUPyzSuckYoub+81w9p7UptQAcnHqrm_Bm2G7Q@mail.gmail.com>
From: David Grayson <davidegrayson@gmail.com>
To: kbd <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=ISO-8859-1
X-Mailman-Approved-At: Mon, 31 Dec 2012 17:29:58 +0400
Subject: Re: [kbd] kbd: additions to the Unicode map for 12x22 fonts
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
X-List-Received-Date: Mon, 31 Dec 2012 05:14:40 -0000

Hello, Alexey.

Thanks for the response.  I was not aware of the mailing list or the
git repositories for the kbd package.

I only chose the 12x22 fonts because they are the size that I am
interested in using on my laptop.  I just saw a hole that affected me
and I wanted to fix it; that's all.  The unicode map for lat1-16.psfu
already has the entries for those unicode characters.

If you are open to it, I would be willing to examine the unicode maps
in a more systematic way to find more entries that should be added to
the 12x22 fonts.

--David


On Sun, Dec 30, 2012 at 3:56 AM, Alexey Gladkov
<gladkov.alexey@gmail.com> wrote:
> 29.12.2012 10:36, David Grayson wrote:
>> Hello, Alexey.
>>
>> My name is David.  I found your email address in the README of the kbd
>> package at ftp://ftp.altlinux.org/pub/people/legion/kbd/ .  I would
>> like to submit the following additions to the unimap for the sun12x22,
>> iso01-12x22, and iso02-12x22 fonts in the kbd package:
>
> Why only these specific fonts, but not other fonts?
>
>> # Different kinds of dashes and hyphens.
>> 0x2d  U+00ad U+2010 U+2012 U+2013
>>
>> # left/right single quotation mark
>> 0x60  U+2018
>> 0x27  U+2019
>>
>>
>> I noticed that when using any of these fonts in unicode mode, the
>> output from certain utilities was bad.  The dashes that "man" uses to
>> wrap long lines were showing up as question marks inside a box.  Also,
>> I was getting question marks inside boxes in place of the left/right
>> single quotation mark characters that "touch" outputs when you try to
>> touch a file in a directory that doesn't exist.  Both of these issues
>> were fixed by adding the lines above to the unicode maps for these
>> fonts.
>>
>> The attached tar.gz file contains those additions in a file called
>> additions.uni, and it contains a little shell script you might want to
>> use to apply the patch to the existing fonts.
>>
>> With 1080p laptop displays being common these days, I think more and
>> more people are going to be using these 12x22 fonts and hoping that
>> they work properly.  I am hoping that this fix can be pushed upstream
>> so that the next time I install Linux I don't have to regenerate the
>> console fonts myself, and so that others can benefit from the fix.
>> Are you the right person to email for that?
>
> Yes. There is also a mailing list:
>
> https://lists.altlinux.org/mailman/listinfo/kbd
>
> --
> Rgrds, legion
>

