Return-Path: <roman.kyrylych@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.6 required=5.0 tests=BAYES_00,FH_DATE_PAST_20XX,
	SPF_PASS autolearn=no version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=F5SafHdYNTZivY9nfmv6XJn0X+znJiMV2noefCtNGbY=;
	b=QQ9d0oJuMGyNK8qae19nXt6gllABI67LOitJcSHIGEdxNwU2XsTIJnbIGITlem2sLW
	bTP3YPqM/jG9V8NyM2yuSSfHfinapFKyV1q+1t9d2o8gS0sCR8SfvQpt6Ff6Yz8uBzCS
	HCZKMDQTYyXXHsJ8eABq/ngQZIMn+fwUe/KA8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=JcyxSi76aCxIr5OS9t63vfdryiZ2udVv0OGRjw156OCR3TUglCI0rvD9KHst+qSpsO
	T3Pd9SyIdBGXT57EOIvw+WovWHkQZHVloNlMrgbEZOI208OtLkbKG+eBWbhSE3gdEI9f
	Wr5PzubaOdlC8fcDW+zZD49qN6oNOXPtKlBzU=
MIME-Version: 1.0
In-Reply-To: <20100101180054.GB2878@graeme>
References: <577f15290912050408w2b277fe3l4bb30170fa0a188b@mail.gmail.com> 
	<20100101135824.GA3258@graeme> <20100101180054.GB2878@graeme>
From: Roman Kyrylych <roman.kyrylych@gmail.com>
Date: Sun, 3 Jan 2010 13:05:09 +0200
Message-ID: <577f15291001030305o549890beo3c0ac27a4ec44997@mail.gmail.com>
To: Roman Kyrylych <roman.kyrylych@gmail.com>, 
	Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [kbd] Error on 32-bit system with 64-bit kernel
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
X-List-Received-Date: Sun, 03 Jan 2010 11:05:47 -0000

On Fri, Jan 1, 2010 at 20:00, Michael Schutte <michi@uiae.at> wrote:
> On Fri, Jan 01, 2010 at 02:58:24PM +0100, Michael Schutte wrote:
>> On Sat, Dec 05, 2009 at 02:08:38PM +0200, Roman Kyrylych wrote:
>> > Users who use 32-bit system on 64-bit kernel get this error when
>> > loading a keymap:
>> > sudo /bin/loadkeys -q -u us
>> > KDSKBDIACRUC: Invalid argument
>> >
>> > While only very few users use 32-bit system on 64-bit kernel (mostly d=
evelopers)
>> > it is valid setup and it would be nice to be able to use kbd.
>>
>> This is a kernel issue (KDSKBDIACRUC is not in ioctl32()=E2=80=99s compa=
tibility
>> list). =C2=A0I=E2=80=99m seeing about it.
>
> Try upgrading to 2.6.32; the problem is already fixed there.

Will try.
Thank you.

--=20
Roman Kyrylych (=D0=A0=D0=BE=D0=BC=D0=B0=D0=BD =D0=9A=D0=B8=D1=80=D0=B8=D0=
=BB=D0=B8=D1=87)

