Return-Path: <kay@vrfy.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,DNS_FROM_AHBL_RHSBL,RCVD_IN_DNSWL_LOW,
 RCVD_IN_MSPIKE_H3,RCVD_IN_MSPIKE_WL,SPF_PASS autolearn=no autolearn_force=no
 version=3.4.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vrfy.org; s=google;
 h=mime-version:in-reply-to:references:from:date:message-id:subject:to
 :cc:content-type;
 bh=7xFSnnuSntb7CqH95+DkSPK+bHkEFlWqrJEuiSWpqDY=;
 b=bk7KD9kQ3JVZ0x/KtXUozg1DLqSP6X/iCQD/KqYelmL7hkixIyWLjrppoLxYEbpTPs
 OVFwYr5xQl+0F+s5CfJOEoNMPFnb+M0UTUz9BrtY8vbRx7McsfITiAE5MejxdDCmCvU1
 gtLidlZgLmnMYw0uwejxQTKNMUB/Mk7r2C/gU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20130820;
 h=x-gm-message-state:mime-version:in-reply-to:references:from:date
 :message-id:subject:to:cc:content-type;
 bh=7xFSnnuSntb7CqH95+DkSPK+bHkEFlWqrJEuiSWpqDY=;
 b=MkfjX2NpvFdV+GWImfrDhby7w+5xzz13D5TK+1l8vN7suDALUdzX5GTWOxUXpv/uMj
 5xLnZc9C4BloEc+Zt0pUb2Fbamnxka0KMZ67Tm0tgwW/fncAC7NckA+KktNxhPFVHnbe
 95jn1FmOPfX4sT5qsy74yUSBIqoTZaVeTIlY8iXwRdcgjgGIFfP3A8ZJVO7j1R7vWofU
 6+PqSbYhbpnWqssOL5GymbtWPDHraxEGuuv2x+3dX9WSFn/Oz7RpLjYyymyh/T8SgGDx
 TLJdJGNtEF5AidNZn6+L3T8YWMSTLcNAz5xhODHQ2uho0KJWxGlvW21uv2/OlZIxSKfp
 CGyg==
X-Gm-Message-State: ALoCoQkANNGXdUcM5d31QvQ5PAynrg/mQK8z8yn8CPejJxYUKxmC89bshB+1NHvqbDm00w2zuEQK
X-Received: by 10.50.78.232 with SMTP id e8mr15473902igx.5.1427927324724; Wed,
 01 Apr 2015 15:28:44 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <CALCETrU8ng_uFk7gQOxXnxys4kvnwEV1Mu4xq9usTpqtBbFvtA@mail.gmail.com>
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
 <CAPXgP12nLEijL31vNgzGxzf0SjwnOA2pP+p7_+QpopHfxHoRDw@mail.gmail.com>
 <CALCETrVZUS8OCfmAH_ZiZXZm7rMPY7ve7E2t_n__mE5MCiv0+g@mail.gmail.com>
 <CAPXgP126ArYuCF6QZ+mMSOAhAhiMeG4vXup1+qBg48qD1ZMtGQ@mail.gmail.com>
 <CALCETrU8ng_uFk7gQOxXnxys4kvnwEV1Mu4xq9usTpqtBbFvtA@mail.gmail.com>
From: Kay Sievers <kay@vrfy.org>
Date: Thu, 2 Apr 2015 00:28:24 +0200
Message-ID: <CAPXgP12P9UsXw_5K-nq8nK_LrVDk9OCa38d67upAC0yzOdD=Eg@mail.gmail.com>
To: Andy Lutomirski <luto@amacapital.net>
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Thu, 02 Apr 2015 01:34:46 +0300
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
X-List-Received-Date: Wed, 01 Apr 2015 22:28:48 -0000

On Thu, Apr 2, 2015 at 12:00 AM, Andy Lutomirski <luto@amacapital.net> wrote:
> On Wed, Apr 1, 2015 at 2:47 PM, Kay Sievers <kay@vrfy.org> wrote:
>> On Wed, Apr 1, 2015 at 11:38 PM, Andy Lutomirski <luto@amacapital.net> wrote:
>>> On Wed, Apr 1, 2015 at 2:36 PM, Kay Sievers <kay@vrfy.org> wrote:
>>
>>>> They should only get created when something accesses the corresponding
>>>> tty. deallocvt(1) can kill unused ones and the device nodes should
>>>> disappear.
>>>>
>>>
>>> deallocvt doesn't seem to kill those device nodes for me.
>>
>> Seems to work here:
>>
>> # ls -l /dev/vcs[6789]
>> crw-rw---- 1 root tty 7, 6 Apr  1 22:21 /dev/vcs6
>> # cat /dev/tty7
>> ^C
>> # cat /dev/tty9
>> ^C
>> # ls -l /dev/vcs[6789]
>> crw-rw---- 1 root tty 7, 6 Apr  1 22:21 /dev/vcs6
>> crw-rw---- 1 root tty 7, 7 Apr  1 23:42 /dev/vcs7
>> crw-rw---- 1 root tty 7, 9 Apr  1 23:42 /dev/vcs9
>> # deallocvt 7
>> # ls -l /dev/vcs[6789]
>> crw-rw---- 1 root tty 7, 6 Apr  1 22:21 /dev/vcs6
>> crw-rw---- 1 root tty 7, 9 Apr  1 23:42 /dev/vcs9
>> # deallocvt 9
>> # ls -l /dev/vcs[6789]
>> crw-rw---- 1 root tty 7, 6 Apr  1 22:21 /dev/vcs6
>
> Aha.  It seems that I have something holding tty1-tty4 open.  I'll fix
> that on my end.  Will that make vconsole-setup stop calling setfont?

Oh, no. That was just in reply to the "vc_screen.c code seems to create those
devices unconditionally". These devices should all be fully dynamic,
handled inside the kernel. It will not influence the setfont behavior
of vconsole-setup.

To fix your issue, setfont should be changed, or we find and add some
dummy font-related ioctl to vconsole-setup, to check if setfont would
fail anyway on the current VT and we skip it.

Kay

