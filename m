Return-Path: <kay@vrfy.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,DNS_FROM_AHBL_RHSBL,RCVD_IN_DNSWL_LOW,
 RCVD_IN_MSPIKE_H2,SPF_PASS autolearn=no autolearn_force=no version=3.4.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vrfy.org; s=google;
 h=mime-version:in-reply-to:references:from:date:message-id:subject:to
 :cc:content-type;
 bh=gMzSmMm+CvW0PPOb+Jh0ySTDpQkyWsmTWocLjYCkc/I=;
 b=Y/kiw/+8280oTvizxKawJDSyLUwKrvrnGT+s/ZSID2aKJ2q0FewZAQNgtXMaIylmlI
 jvEy5rdWhDAOfovP6RbdQkZeUd2xH2Vw4zwLDioRRzWdL2a/QKSyE0+LBSgAODqRO7Fn
 m491j8KoavXq6U47Y79h8QYpsjv23FWgGetEo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20130820;
 h=x-gm-message-state:mime-version:in-reply-to:references:from:date
 :message-id:subject:to:cc:content-type;
 bh=gMzSmMm+CvW0PPOb+Jh0ySTDpQkyWsmTWocLjYCkc/I=;
 b=ahDFBSXnj1d8DCNv2irj5fE8Qwrv7iPdAkct2TMYlQTg7OAVAupWWQawfpE+2FmhL4
 s0TpLokCKtz976Byxi2eJIHhNTnAkiQmtm2jP2lddq3woma/Dqt4EbVsHYfchaYZGnfj
 L/AqJAsXjVoihbmJDA7pCmJjezNBtWtc16iCBy7SpRV1SXUD/9PqBwKD0yhjZ6RydXZp
 R5lMokS49DqYS2VfmaYGllQpLWgzsnip+yCpn6IE14PuRwcmLToOrwySbHkZcb26P6mc
 5m89xM9/ffeTbPRp7VgF3SRwacjWFY9Yu8P2zxmYImSjQbK+RSrJc/DMl2i+Sa70HF2q
 gYcA==
X-Gm-Message-State: ALoCoQkzSqjqa/w9pM2u4F7FF/eAM7EFeM9CNzR/T9k12XQtCDQn243A55JQbZ0DPMnU3Dc9enJi
X-Received: by 10.43.163.71 with SMTP id mn7mr75277118icc.72.1427924206921;
 Wed, 01 Apr 2015 14:36:46 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <CALCETrU5Cz_1ucQuERwWSQyF-nFnM65Sk80G+LTRbWzO04tSZg@mail.gmail.com>
References: <CALCETrUGg9=3wxCY+5PM3r2PJ0ozNAC_9nKyDuDF9tdp6DWbuQ@mail.gmail.com>
 <20150123021329.GF2702@gardel-login>
 <CALCETrXw3THgwcGUJxp8UFAAFshSDxvD22jWoBQs9gmRkJkp_Q@mail.gmail.com>
 <CALCETrU_rpAK2N13qobcpkB_9X406-i6ccgfSYAOv6gWLVXmWg@mail.gmail.com>
 <CAPXgP12M5bhwoxDRz__257xPnRkNWSnAfb1oHb8wh2A56BovGQ@mail.gmail.com>
 <CALCETrV9+mH7NqBrqjR2R2brj4WX-N+xhYoTsb4OHiJODrxpnQ@mail.gmail.com>
 <CAPXgP10KxNufT8zodh_rMxnnFe7uD40PhXjC1COGw6n=4=314w@mail.gmail.com>
 <CALCETrUOFKkYydqeT-wcHPFRrWpmaP6pfHMiaGVNPP6z6YPRLA@mail.gmail.com>
 <CAPXgP12L7U2yVtXXyy-2vVniQBsdAGczKCs6xD3MB__su8_tkg@mail.gmail.com>
 <CALCETrU5Cz_1ucQuERwWSQyF-nFnM65Sk80G+LTRbWzO04tSZg@mail.gmail.com>
From: Kay Sievers <kay@vrfy.org>
Date: Wed, 1 Apr 2015 23:36:26 +0200
Message-ID: <CAPXgP12nLEijL31vNgzGxzf0SjwnOA2pP+p7_+QpopHfxHoRDw@mail.gmail.com>
To: Andy Lutomirski <luto@amacapital.net>
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Thu, 02 Apr 2015 00:38:04 +0300
Cc: systemd Mailing List <systemd-devel@lists.freedesktop.org>,
 Lennart Poettering <lennart@poettering.net>, kbd@lists.altlinux.org
Subject: Re: [kbd] [systemd-devel] systemd-vconsole-setup fails very slowly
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
X-List-Received-Date: Wed, 01 Apr 2015 21:36:49 -0000

On Wed, Apr 1, 2015 at 11:19 PM, Andy Lutomirski <luto@amacapital.net> wrote:
> On Wed, Apr 1, 2015 at 1:53 PM, Kay Sievers <kay@vrfy.org> wrote:
>> On Wed, Apr 1, 2015 at 10:45 PM, Andy Lutomirski <luto@amacapital.net> wrote:
>>> On Apr 1, 2015 12:56 PM, "Kay Sievers" <kay@vrfy.org> wrote:
>>
>>>> Do you have an idea why the VM does not accept the custom font? If
>>>> that is something obvious, and we can detect it, we could make
>>>> vconsole-setup check for it. But then again, fixing setfont seems like
>>>> the obvious fix here.
>>>
>>> I assume it's because the VM has no graphical console at all.
>>
>> We check the existence of the corresponding /dev/vcs%i, to check if
>> the tty is allocated where we want to apply the font to. Do these
>> devices exist on the running machine?
>
> Yes:
>
> # ls /dev/vcs*
> /dev/vcs   /dev/vcs2  /dev/vcs4  /dev/vcsa1  /dev/vcsa3
> /dev/vcs1  /dev/vcs3  /dev/vcsa  /dev/vcsa2  /dev/vcsa4
>
> Looking at the code, the vc_screen.c code seems to create those
> devices unconditionally.

They should only get created when something accesses the corresponding
tty. deallocvt(1) can kill unused ones and the device nodes should
disappear.

>> And what does this say?
>>   grep . /sys/class/tty/tty0/active /sys/class/tty/console/active
>
> # grep . /sys/class/tty/tty0/active /sys/class/tty/console/active
> /sys/class/tty/tty0/active:tty1
> /sys/class/tty/console/active:ttyS0
>
> vcs1 has, roughly:
>
> early console in decompress_kernel
> Decompressing Linux... Parsing ELF... done.
> Booting the kernel.
>
> Now I'm wondering how that buffer came to be.
>
> In any event, some tracing of the code suggests that I have
> vga_video_type == VIDEO_TYPE_CGA, and that fails "if (vga_video_type <
> VIDEO_TYPE_EGAM)" in vgacon_font_set.
>
> Indeed, /proc/ioports has:
>
>   03d4-03d5 : cga
>
> and dmesg says:
>
> [    0.000000] Console: colour *CGA 80x25
>
> I don't see this information in sysfs anywhere.  Perhaps checking for
> an active console and detecting -EINVAL from vgacon_font_get would
> work.

Hmm, yeah, maybe we could try one of the font-related ioctls to find
out if the driver supports that before we spawn setfont.

> /proc/fb is empty on this VM, so maybe that would help.  Grr, this
> stuff is really old and crufty.
>
> The offending qemu command line args appear to be -vga none -display
> none.  I assume I have "CGA" because it's the fallback case in
> vgacon.c if nothing matches.

Hehe, blast from the past. :) If you give kvm a VGA device, it all works fine?

Kay

