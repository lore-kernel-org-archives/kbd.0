Return-Path: <baurthefirst@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
 h=mime-version:in-reply-to:references:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=F10nPaSGWTO66vGZFFIkvv28zXohiomqHajiRN31qbQ=;
 b=kvntTV9n02EsXX8C11VdPOIvAG7bDPypHVp/YC35oOCxP7MW7XlaelQZtaR6eFXcj3
 1pI+W4/NwgjnwEDl0qig8N3OGYWx3M493xUuJHlaa5aG7QU3ml/mWbDZwrMkDwtt+Hrw
 nE+A8wClrQsaC436CdYgOXPl+PjZ2uH06VJ+ZSTAwQGVnp0bPNVMW5MlI7pP469pKdzn
 tqTv9wLV3ZMIRuv6/xzC0pnAEasttI0TKWwzhaEZ/NDEghxH1C9E+JJCMQ2aD+HTRJfb
 aG+eBTpGjdVvVCJoy4GHEj9kfX7/o8aLjcr0PeR2UBVTcdQcFmytoc+hIALcHvnod0RQ
 XfaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20130820;
 h=x-gm-message-state:mime-version:in-reply-to:references:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=F10nPaSGWTO66vGZFFIkvv28zXohiomqHajiRN31qbQ=;
 b=MWkdlcqfmml3Gx8ecWKEhQCBcWfTDSNMMx1uI7+fkyvdtb12P7FQOmFLcJ3R2v21Jy
 Qqtsgn7/itCUpd+zrqLipBIUZLd3LwWPWe22TAx20vJZcoMXAdH4aPuHABvW9YSud+ND
 rS6EZBVt2Us1kZJzJ6ujctkTRHm5z82O+4tUbGadq6n9L9znkp+5xyDoogwTFIlfyDIH
 C6kHdvinu6qESHkaKNQKFQGcPgHiiVKGfRCVETmmvMKO1fu8FOC24+4X4f2JRhaafcz9
 y0sNycb9z0rRF2A1vtdigiPlJZ6Uipm5y3BIcEC0hQ7ihtZDlJZKva+F8LeacCqHvmzI
 WEsg==
X-Gm-Message-State: AE9vXwP+9N0eQnBXrAdrwX/mYN5fSjWAfVFsZsIw9kB1g3Sa9h5HJHhfZXNj0Ys8ppDyofpnenMj5azaJD+DTQ==
X-Received: by 10.28.9.210 with SMTP id 201mr3809522wmj.95.1474263455525; Sun,
 18 Sep 2016 22:37:35 -0700 (PDT)
MIME-Version: 1.0
In-Reply-To: <CAFp4thRRZBmNCmdp=VRmxXi7E6cfyocU=TYgHKkHtpYYdQyUAw@mail.gmail.com>
References: <CAFp4thRRZBmNCmdp=VRmxXi7E6cfyocU=TYgHKkHtpYYdQyUAw@mail.gmail.com>
From: Baurzhan Muftakhidinov <baurthefirst@gmail.com>
Date: Mon, 19 Sep 2016 10:37:15 +0500
Message-ID: <CAFp4thQ34Tvydjso2G769OJCA2PCQqR7VN7AhTMtp8kGsiDzOA@mail.gmail.com>
To: kbd@lists.altlinux.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [kbd] quote sign in Kazakh keyboard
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
X-List-Received-Date: Mon, 19 Sep 2016 05:37:38 -0000

On Sun, Sep 11, 2016 at 11:57 AM, Baurzhan Muftakhidinov
<baurthefirst@gmail.com> wrote:
> Hi,
>
> In Kazakh keyboard on Windows, quote sign is regular ".
> But in Linux, it is =E2=80=9E
>
> I wonder how to permanently fix Linux version of layout
> to match Windows version.
>
>
> Thanks,

Hello,

Sorry for confusion, I meant the layout for X server, which is actually
being managed by xkb package in freedesktop.

So I opened bug report there, you may ignore this one

Thanks,

