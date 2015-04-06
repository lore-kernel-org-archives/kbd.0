Return-Path: <luto@amacapital.net>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.1 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL, 
 RCVD_IN_DNSWL_LOW, RCVD_IN_MSPIKE_H3, RCVD_IN_MSPIKE_WL,
 SPF_PASS autolearn=no autolearn_force=no version=3.4.0
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20130820;
 h=x-gm-message-state:mime-version:in-reply-to:references:from:date
 :message-id:subject:to:cc:content-type:content-transfer-encoding;
 bh=OtJ5lpo2+sxMf4pukjQZDZxGQwaVBTi08SNDXEZaraA=;
 b=kVtfiP7WD/IaHR2XPzOxo+RzV36LJ7nuLKPQc4yfQdK8ipwDNjiekN1KF2aArKQdAf
 Es/H2b2MP1PMiWoa4k+9MWGLFJ0BZZGykojqRQk8sykMcn1BbQ9axMRfRnao+FMetHca
 6fnRsgyAl1sUy5QmOg7cHY0N0QF6Y4riwKVUznOozlAMF2T6S9uhkCPW4l8F6U1A6UFp
 grz083kmJGka//b0wf3Dwivqr2ug+0Urnm6+MNShr5Wg7ZBEqFIlslhWoAhJG1bCWBMo
 3nx0ecJhVv7qhXR9QFpMRPbLtqF3+cbJnkGeeAue39YW2rEa7u9TZ8VicmkKkuB3KAeY
 xMOw==
X-Gm-Message-State: ALoCoQk30C0+WfZkhzbzqlJc9Y/3i/nR9xsFTmId4heihjg6gmZi0GloOVZTcKDR7tZ+GzvHfLoC
X-Received: by 10.152.37.40 with SMTP id v8mr15601684laj.123.1428360954629;
 Mon, 06 Apr 2015 15:55:54 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <5522FF32.5010209@gmail.com>
References: <CALCETrUGg9=3wxCY+5PM3r2PJ0ozNAC_9nKyDuDF9tdp6DWbuQ@mail.gmail.com>
 <20150123021329.GF2702@gardel-login>
 <CALCETrXw3THgwcGUJxp8UFAAFshSDxvD22jWoBQs9gmRkJkp_Q@mail.gmail.com>
 <5522FF32.5010209@gmail.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 6 Apr 2015 15:55:34 -0700
Message-ID: <CALCETrVt5bKJgHSkocpApsRXWKmBdHVpupP05hA+kcf=dexp_A@mail.gmail.com>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 07 Apr 2015 10:43:37 +0300
Cc: Kay Sievers <kay@vrfy.org>,
 Linux console tools development discussion <kbd@lists.altlinux.org>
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
X-List-Received-Date: Mon, 06 Apr 2015 22:55:56 -0000

On Mon, Apr 6, 2015 at 2:48 PM, Alexey Gladkov <gladkov.alexey@gmail.com> w=
rote:
> 23.01.2015 05:29, Andy Lutomirski =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> setfont does this:
>>
>>         /* we allow ourselves to hang here for ca 5 seconds, xdm may
>> be playing tricks on us. */
>>         while ((loop++ < 20) && (i =3D ioctl(fd, PIO_FONT, buf)))
>>           {
>>             if (loop <=3D 1)
>>               fprintf(stderr, "putfont: PIO_FONT trying ...\n");
>>             else
>>               fprintf(stderr, ".");
>>             usleep(250000);
>>           }
>>         fprintf(stderr, "\n");
>>
>> Alexey, would it make sense to remove this loop or to add a way to turn =
it off?
>
> Andy, can you check master branch ?
>
> http://git.altlinux.org/people/legion/packages/kbd.git

Seems to work for me (i.e. it fails immediately in my setup).  Thanks!

--Andy

>
> --
> Rgrds, legion
>



--=20
Andy Lutomirski
AMA Capital Management, LLC

