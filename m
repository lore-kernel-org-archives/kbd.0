Return-Path: <elavid@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	SPF_PASS autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ngI+5MfQTpjo3vE0ApxFbjovi7MngsW49akpza2xrcI=;
	b=UgL/AHSk+xVJw0mY/jCOOK4ESnuShTC6DpRRJlqUUE0mTVuPqYY0fAlkmGPPXLN/YC
	/kbThP8pR2xEEbgTbZ+a0HXYkZN/mePMjpRecAgvvAXGAJzKOaNLJJQK4SdaIdFzf+7A
	3RcTQo3pvTRirq4XzZZXk8R2XrXNc5gLFfPParnU3i9vjNkv4/ZJW3sVtMuFqrOyusR1
	bUQqK75TQZFF5mmp5DZClSCWCUu2C9Yn9vnMCO/tRe6mfrtcWrcLjp5Fe8aa5L6L3hF3
	HfxP4q90TqH55Vv/16ZDEHDnqAKemLGSy7fWH4xdEs6IisaqK4sENmJuCFtF0o/nGPaE
	Ci3A==
MIME-Version: 1.0
Sender: elavid@gmail.com
In-Reply-To: <20121231161602.GA2690@milliways>
References: <CAJ127VxuSYgTr_zy7ei-a8SSw4O5NEopzZsXN76QxnQdMqiNWQ@mail.gmail.com>
	<50E02BD5.7050000@gmail.com>
	<CAJ127Vx5ZYA=FUPyzSuckYoub+81w9p7UptQAcnHqrm_Bm2G7Q@mail.gmail.com>
	<20121231161602.GA2690@milliways>
Date: Tue, 1 Jan 2013 16:28:04 -0800
X-Google-Sender-Auth: VBR_cMyj77j5hsWyh1JD9MLOfZQ
Message-ID: <CAJ127Vz9ZsXi+sX_eCv6x8YOE-bwfYm2-kk9A-fLEzKHe8o69A@mail.gmail.com>
From: David Grayson <davidegrayson@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Wed, 02 Jan 2013 00:28:11 -0000

Hello, Ken.  I just checked and the "man" utility uses the U+2010
dash, so I don't actually have a use case for any of the other dashes.
 I just noticed the soft hyphen in the unicode map of another font so
that's why I put it on that list.

--David


On Mon, Dec 31, 2012 at 8:16 AM, Ken Moffat <zarniwhoop@ntlworld.com> wrote=
:
> On Sun, Dec 30, 2012 at 09:14:31PM -0800, David Grayson wrote:
>>
>> >>   I would
>> >> like to submit the following additions to the unimap for the sun12x22=
,
>> >> iso01-12x22, and iso02-12x22 fonts in the kbd package:
>> >
>> > Why only these specific fonts, but not other fonts?
>> >
>> >> # Different kinds of dashes and hyphens.
>> >> 0x2d  U+00ad U+2010 U+2012 U+2013
>> >>
>> >> # left/right single quotation mark
>> >> 0x60  U+2018
>> >> 0x27  U+2019
>> >>
>
>  Just out of interest, what use-case did you find for the soft
> hyphen, U+00AD ?  I discovered a week or two ago that it was not in
> LatGrkCyr-12x22 : someone who posted to lkml had one in his name (it
> appeared to be spurious), but apart from that I've never needed it.
> It's now on my ToDo list, but so are a lot of other things.
>
>  The others are already in that font.
>
> =C4=B8en
> --
> das eine Mal als Trag=C3=B6die, das andere Mal als Farce
> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd

