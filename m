Return-Path: <luto@amacapital.net>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.1 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL, 
 RCVD_IN_DNSWL_LOW, RCVD_IN_MSPIKE_H2,
 SPF_PASS autolearn=no autolearn_force=no version=3.4.0
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20130820;
 h=x-gm-message-state:mime-version:in-reply-to:references:from:date
 :message-id:subject:to:cc:content-type;
 bh=qMu2qOZz+fv2I8aLzEnixJ1XS2DWxjffuyA3KyB9fSg=;
 b=RRSvdON3BeJrYA9gwLLOdBU5lHmxSpraZvTR2Ih/uhKNBkeB+oj6BclLa/78GJK1bU
 H64eNm/ZTbchU5RIOuN/yvh5Fap5iC02VluiQHe2nRK8R8AOVskIjrl7cdgkqFiecc6C
 YTJLLLzRjSJVsBbprLUtXUk46OJ7YBXeqBDtUrLu4CAVyAFXTYa1lPEPw3io9Kf3Q4yb
 WRRsTugWPrN9Rh04GsSbdUph3NNZoT7eBnkrqEPdKZZxZsMX4rmsB9m51KT4LWMUjReP
 67coD74WCXmbnD1HkkzVFpPxswheKtXj9AxrpuhPMJnW1QP5EiZhyeEgqSTfuUA+Mg9H
 Uc0g==
X-Gm-Message-State: ALoCoQma2VZYjo7v2qSDfBu9dEYZKWLRXUOHqSMZQYz2PvCf/LFsXqANmffeQSEpwfEaTMJYtVJs
X-Received: by 10.112.160.165 with SMTP id xl5mr37462724lbb.109.1427916997138; 
 Wed, 01 Apr 2015 12:36:37 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <CAPXgP12M5bhwoxDRz__257xPnRkNWSnAfb1oHb8wh2A56BovGQ@mail.gmail.com>
References: <CALCETrUGg9=3wxCY+5PM3r2PJ0ozNAC_9nKyDuDF9tdp6DWbuQ@mail.gmail.com>
 <20150123021329.GF2702@gardel-login>
 <CALCETrXw3THgwcGUJxp8UFAAFshSDxvD22jWoBQs9gmRkJkp_Q@mail.gmail.com>
 <CALCETrU_rpAK2N13qobcpkB_9X406-i6ccgfSYAOv6gWLVXmWg@mail.gmail.com>
 <CAPXgP12M5bhwoxDRz__257xPnRkNWSnAfb1oHb8wh2A56BovGQ@mail.gmail.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Wed, 1 Apr 2015 12:36:16 -0700
Message-ID: <CALCETrV9+mH7NqBrqjR2R2brj4WX-N+xhYoTsb4OHiJODrxpnQ@mail.gmail.com>
To: Kay Sievers <kay@vrfy.org>
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 01 Apr 2015 23:56:35 +0300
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
X-List-Received-Date: Wed, 01 Apr 2015 19:36:39 -0000

On Wed, Apr 1, 2015 at 12:32 PM, Kay Sievers <kay@vrfy.org> wrote:
> On Wed, Apr 1, 2015 at 8:56 PM, Andy Lutomirski <luto@amacapital.net> wrote:
>> On Thu, Jan 22, 2015 at 6:29 PM, Andy Lutomirski <luto@amacapital.net> wrote:
>>> On Thu, Jan 22, 2015 at 6:13 PM, Lennart Poettering
>>> <lennart@poettering.net> wrote:
>>>> On Wed, 21.01.15 19:15, Andy Lutomirski (luto@amacapital.net) wrote:
>>>>
>>>>> Hi all-
>>>>>
>>>>> When running virtme (a simple vm gadget) on Fedora 21, the slowest
>>>>> part of bootup by far appears to be systemd-vconsole-setup:
>>>>>
>>>>> # time /usr/lib/systemd/systemd-vconsole-setup
>>>>> putfont: PIO_FONT trying ...
>>>>> ...................
>>>>> setfont: putfont: 512,8x16:  failed: -1
>>>>> putfont: PIO_FONT: Invalid argument
>>>>> /usr/bin/setfont failed with error code 71.
>>>>
>>>> setfont is not part of systemd, we just invoke it. If that fails, this
>>>> is a problem somewhere between the VM, the kernel and console-tools.
>>>>
>>>
>>> Aha -- I missed that systemd-vconsole-setup calls setfont.  I can
>>> trigger the same problem by just typing setfont.  For whatever reason,
>>> my other Fedora 21 computer only has this problem if I type setfont
>>> and not if I run systemd-vconcole-setup.
>>>
>>>> My uneducated guess is that your virtual machine boots up with a
>>>> non-graphical console, and the tool thus tries to upload the fonts
>>>> into the good old VGA hw text mode glyph tables, and qemu is very slow
>>>> at that... Or something like that.
>>>
>>> setfont is doing this:
>>>
>>> nanosleep({0, 250000000}, NULL)         = 0
>>> ioctl(3, PIO_FONT, 0xfbc010)            = -1 EINVAL (Invalid argument)
>>> write(2, ".", 1.)                        = 1
>>> nanosleep({0, 250000000}, NULL)         = 0
>>> ioctl(3, PIO_FONT, 0xfbc010)            = -1 EINVAL (Invalid argument)
>>> write(2, ".", 1.)                        = 1
>>> nanosleep({0, 250000000}, NULL)         = 0
>>> ioctl(3, PIO_FONT, 0xfbc010)            = -1 EINVAL (Invalid argument)
>>> write(2, ".", 1.)                        = 1
>>> nanosleep({0, 250000000}, NULL)         = 0
>>> ioctl(3, PIO_FONT, 0xfbc010)            = -1 EINVAL (Invalid argument)
>>> write(2, ".", 1.)                        = 1
>>> nanosleep({0, 250000000}, NULL)         = 0
>>> ioctl(3, PIO_FONT, 0xfbc010)            = -1 EINVAL (Invalid argument)
>>> write(2, ".", 1.)                        = 1
>>>
>>> This thing has only a serial console:
>>>
>>> # cat /proc/consoles
>>> ttyS0                -W- (EC   a)    4:64
>>>
>>> setfont does this:
>>>
>>>         /* we allow ourselves to hang here for ca 5 seconds, xdm may
>>> be playing tricks on us. */
>>>         while ((loop++ < 20) && (i = ioctl(fd, PIO_FONT, buf)))
>>>           {
>>>             if (loop <= 1)
>>>               fprintf(stderr, "putfont: PIO_FONT trying ...\n");
>>>             else
>>>               fprintf(stderr, ".");
>>>             usleep(250000);
>>>           }
>>>         fprintf(stderr, "\n");
>>>
>>> Alexey, would it make sense to remove this loop or to add a way to turn it off?
>>
>> Ping, everyone?
>>
>> This issue still exists.  AFAICT systemd is relying on a really old
>> tool, that that really old tool (setfont) is sometimes delaying boot
>> by a very large amount.  Can we either fix the tool (Alexey) or stop
>> using it (systemd people)?
>
> Hmm, why is the "vm gadget" you run configuring a custom console font
> at all? If there is no custom font specified in t he config, systemd
> will not run setfont.

It's not intentionally configuring a custom font, but it might be
inheriting Fedora's settings.

>
> Or did you mean to have vconsole-setup detect that it should not even
> try to run setfont? Not sure how to find that out.
>
> I don't really see how vconsole-setup could get rid of calling setfont
> from systemd, it is needed in many setups.

vconsole-setup could set the font itself instead of using setfont if
setfont can't be configured or fixed not to keep retrying for five
seconds (!).

Ideally, I think that setfont would just stop retrying on failure.  Or
perhaps all of this could go through udev or some other mechanism that
doesn't try to set the font until the device actually exists.  But the
console system is weird and may be that's hard.

--Andy

