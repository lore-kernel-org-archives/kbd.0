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
 bh=32MPNn19AzYmwXzDFqW2ZJ4QVTIF6cl5FyzbdT0fBVU=;
 b=c5bPEneeSU4uBhZcpIwXCiPfTmw3m6UQHQEwwobDl0wK0ab1dbgCtxeGwn77R+V9RM
 jHxmxa49GdXB/lIEcYuuzh9Ie8mVfSXaHYHSiSqnMz/bOEqPPptUDlF98wcWSh3HrH0k
 i8KvNv1r5kspB1BC/ZeP3ksIKCZMzoY7DM+nY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20130820;
 h=x-gm-message-state:mime-version:in-reply-to:references:from:date
 :message-id:subject:to:cc:content-type;
 bh=32MPNn19AzYmwXzDFqW2ZJ4QVTIF6cl5FyzbdT0fBVU=;
 b=cGRGdElTIzgtvEFx+waik8yjqLTqAZKP7iCY4QPMrpBkn94Qtsej+u7sZs77WxdT7P
 6O5zFLnVJrzHxX393jOHiENZH+56p6eQkboaqmUQUdhm+BvRB7gIaCauOjDLG57pJpZn
 SgPCiHA/ffo2GrPz2tfgkEhtFW8Tby9SqXA94RWMvWURV/tZ893FTK5GoC4Su6LsKtp1
 5vjVOFyE6DsuEyVZ7hQ4lapQkfSIvv6vQNU9ZJHB5D8iNkMNYxGjOucwRsENHf4NiL/6
 pwGeVpE281mdM0sUjdaEEbYBGEjODPGx/qxnYjwtKRuWytAKB2QiVZTEsGDu9/3Vc/ff
 KUHA==
X-Gm-Message-State: ALoCoQmvRNy1nRSPYBD1tNY2OS/1+VBPDUdPVbxWbrMJh9fUBlWpmw2GkkGV16hy/M8CmBC7NL+l
X-Received: by 10.43.65.210 with SMTP id xn18mr76326236icb.79.1427921637223;
 Wed, 01 Apr 2015 13:53:57 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <CALCETrUOFKkYydqeT-wcHPFRrWpmaP6pfHMiaGVNPP6z6YPRLA@mail.gmail.com>
References: <CALCETrUGg9=3wxCY+5PM3r2PJ0ozNAC_9nKyDuDF9tdp6DWbuQ@mail.gmail.com>
 <20150123021329.GF2702@gardel-login>
 <CALCETrXw3THgwcGUJxp8UFAAFshSDxvD22jWoBQs9gmRkJkp_Q@mail.gmail.com>
 <CALCETrU_rpAK2N13qobcpkB_9X406-i6ccgfSYAOv6gWLVXmWg@mail.gmail.com>
 <CAPXgP12M5bhwoxDRz__257xPnRkNWSnAfb1oHb8wh2A56BovGQ@mail.gmail.com>
 <CALCETrV9+mH7NqBrqjR2R2brj4WX-N+xhYoTsb4OHiJODrxpnQ@mail.gmail.com>
 <CAPXgP10KxNufT8zodh_rMxnnFe7uD40PhXjC1COGw6n=4=314w@mail.gmail.com>
 <CALCETrUOFKkYydqeT-wcHPFRrWpmaP6pfHMiaGVNPP6z6YPRLA@mail.gmail.com>
From: Kay Sievers <kay@vrfy.org>
Date: Wed, 1 Apr 2015 22:53:36 +0200
Message-ID: <CAPXgP12L7U2yVtXXyy-2vVniQBsdAGczKCs6xD3MB__su8_tkg@mail.gmail.com>
To: Andy Lutomirski <luto@amacapital.net>
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 01 Apr 2015 23:56:25 +0300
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
X-List-Received-Date: Wed, 01 Apr 2015 20:54:00 -0000

On Wed, Apr 1, 2015 at 10:45 PM, Andy Lutomirski <luto@amacapital.net> wrote:
> On Apr 1, 2015 12:56 PM, "Kay Sievers" <kay@vrfy.org> wrote:

>> Do you have an idea why the VM does not accept the custom font? If
>> that is something obvious, and we can detect it, we could make
>> vconsole-setup check for it. But then again, fixing setfont seems like
>> the obvious fix here.
>
> I assume it's because the VM has no graphical console at all.

We check the existence of the corresponding /dev/vcs%i, to check if
the tty is allocated where we want to apply the font to. Do these
devices exist on the running machine?

And what does this say?
  grep . /sys/class/tty/tty0/active /sys/class/tty/console/active

Kay

