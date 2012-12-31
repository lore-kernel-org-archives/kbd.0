Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
Date: Mon, 31 Dec 2012 16:16:02 +0000
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20121231161602.GA2690@milliways>
References: <CAJ127VxuSYgTr_zy7ei-a8SSw4O5NEopzZsXN76QxnQdMqiNWQ@mail.gmail.com>
	<50E02BD5.7050000@gmail.com>
	<CAJ127Vx5ZYA=FUPyzSuckYoub+81w9p7UptQAcnHqrm_Bm2G7Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJ127Vx5ZYA=FUPyzSuckYoub+81w9p7UptQAcnHqrm_Bm2G7Q@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Cloudmark-Analysis: v=1.1 cv=AUhbpHVS+xhHrj9wLCYAQoYnFLYUZdbP8UM0GmH2jwk=
	c=1 sm=0 a=wom5GMh1gUkA:10 a=ss7jS6gF-IIA:10 a=uObrxnre4hsA:10
	a=IkcTkHD0fZMA:10 a=yS_ILQAIIILDIXZvhywA:9 a=QEXdDO2ut3YA:10
	a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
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
X-List-Received-Date: Mon, 31 Dec 2012 16:16:11 -0000

On Sun, Dec 30, 2012 at 09:14:31PM -0800, David Grayson wrote:
> 
> >>   I would
> >> like to submit the following additions to the unimap for the sun12x22,
> >> iso01-12x22, and iso02-12x22 fonts in the kbd package:
> >
> > Why only these specific fonts, but not other fonts?
> >
> >> # Different kinds of dashes and hyphens.
> >> 0x2d  U+00ad U+2010 U+2012 U+2013
> >>
> >> # left/right single quotation mark
> >> 0x60  U+2018
> >> 0x27  U+2019
> >>

 Just out of interest, what use-case did you find for the soft
hyphen, U+00AD ?  I discovered a week or two ago that it was not in
LatGrkCyr-12x22 : someone who posted to lkml had one in his name (it
appeared to be spurious), but apart from that I've never needed it.
It's now on my ToDo list, but so are a lot of other things.

 The others are already in that font.

ĸen
-- 
das eine Mal als Tragödie, das andere Mal als Farce

