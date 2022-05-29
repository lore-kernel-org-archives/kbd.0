Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to;
 bh=t5UeIclF1lI5x905kKWQohV3aKwvsmxyqW6tkFpa9eY=;
 b=dT2ZEcB/+qZfuBxOWuiFk05T95Urt/oTzTjbTCzQxZjbXkZSVzc8tVc795CBrhlyv0
 oqfrR17rNPEg6XB9DrBkRomKMSCN9Yt0g3LghJlpgZHMoYxxc4teCRkmH0DHv1zj3NPU
 XI92oKLz5BXEt89QAhcdhRh15pfGwMWv67UMvbXqE6k/Dv4+/bApbIyGiVl015rFYy4b
 xcI21zJkmg6c+pL53R0/3fT4SmNh1tlMoaFPQXqSqDNrQ+2RngYOsRx/sisme+oX+2CY
 KV8wXVJMs1XAY0mabisciakVmCzJPKtLr47Unjqvug2/VlBlNj9NXWCtJOC+IlrM+S7s
 Yh3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=t5UeIclF1lI5x905kKWQohV3aKwvsmxyqW6tkFpa9eY=;
 b=o7hxnYR0bvTSgSx1dKgNe2qVZI5cimK9ICMROZKxDxB4FkSLIkrwHDjdrlHCQ+/YPS
 OJjzgfR+cvHppbCrsIxJfSbNgqCTACORjr5GuBrm/nqBB9gxLfBUPIHnxQUZ1weKBXU4
 lJrSpramtBgOUhqutkdVH10kwt93/+9oxgQWFTMK2KLgf5P3ogY4hEeI3KllcFL6wLk2
 i9HFTU7zyKF06xm4nTSmERyn8/m1f+o9CVScLNldt6wgPgFnRYuuW+2J6wUP9z5i+FBi
 sOmJ1PCcVWVxMrHtsN/ZhRxZVIIHv/SUb/GiirtpiIDshe8SR0tsQNb7sX5tQbdOGKir
 b+vg==
X-Gm-Message-State: AOAM530YhBQwuZwzH+gxxWNMEeFhsSOh/mYxeb5Ur2v9k3x0CD2SSpg5
 WDV8KjOcywFDpwx0rnCXfNE=
X-Google-Smtp-Source: ABdhPJycTl0gQNt1txQzqtyEpXSvT5L6xqEW5CUnLINEDEwNQ982b3olDFoLGUv/vYyfko2Vfcgshg==
X-Received: by 2002:a05:622a:15c6:b0:2f9:5a7:cbb8 with SMTP id
 d6-20020a05622a15c600b002f905a7cbb8mr40582336qty.369.1653821207035; 
 Sun, 29 May 2022 03:46:47 -0700 (PDT)
Date: Sun, 29 May 2022 12:46:41 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Peter Thomason <pthom44@live.com.au>
Message-ID: <20220529104641.rjx5hxlwulzefuh7@example.org>
References: <SYBP282MB23822FF4083EA4671C275EBEF7D49@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
 <20220528154057.2zva3pnrusnlcgdz@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220528154057.2zva3pnrusnlcgdz@example.org>
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] PPKB map file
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
X-List-Received-Date: Sun, 29 May 2022 10:46:50 -0000

On Sat, May 28, 2022 at 05:41:04PM +0200, Alexey Gladkov wrote:
> On Mon, May 23, 2022 at 11:26:30AM +1000, Peter Thomason wrote:
> > Hi KBD,
> > 
> > I made keymap for the PinePhone Keyboard (Linux based smartphone) and
> > was wondering if I could get it included into the package. I have
> > included the links to my repo for the keymap file:
> > https://codeberg.org/HazardChem/PinePhone_Keyboard/src/branch/main/tty
> > 
> > And the phone:
> > https://wiki.pine64.org/wiki/PinePhone_(Pro)_Keyboard
> > 
> > The whole keyboard can be moved apart from the meta key, space bar, and
> > the enter key, so I used that basis to write a map that can be adjusted
> > so the user can move the keys around and still get the configuration
> > options that they should expect from using the internal firmware on the
> > keyboard to change what the OS sees from the keyboard.
> > 
> > Pleaase let me know if you have any other questions and have a good
> > day!
> 
> I don't mind to add this keymap but the keymap name should match the
> language i.e. in your case kbd/keymap/pine/en.map .
> 
> If you have no objections, then I will add a keymap.

Sorry that I didn't think about it and didn't say it earlier.

-- 
Rgrds, legion


