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
 bh=SW3FUNc3Vj+iiri93oh/T2/SPE2Sccvb7z7s2QNd6Nk=;
 b=BscKISRmwEnfJJt80BWCRJIyzKEm/wBrqjwOY7dY8YIY01vu6FEEw5utLA2mmFsvsQ
 v856NV8E7P/70NY95HrFa8ib+McU1LAnJkQm08dLtMzyhGnk9iMFvvxfNVKXHK0bNaGO
 hQzT5/9X/K5G2rH86ZWbQvJNJtdSdBcPTl53sYS6zQ4GQIXfY7qAqI5YdZCV50F/KU2s
 vaN4AAC1J2GEKY53aYFqHD72USyVand+omHUMEHA1mDEY/Cdi3Hy1PHqFTb/Wj30g/u6
 Oyg034uWkN6H3XVvNr0exWJkpGCxP86RLHUCyEV8u0nt+B8/oQTM5G65N3Zadf+2ghgt
 WBFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=SW3FUNc3Vj+iiri93oh/T2/SPE2Sccvb7z7s2QNd6Nk=;
 b=ilcJ+4p+pvTWGlKnXL4pCBzKR5sf5nn5dXZpOHOVmhrymDXPq4eL5lwlZsVChSBcly
 bXeJrV1q7bLyCc0GHc57FrrgVPW6L6EmnDugmOaoI5pE8YmkF8IdgfklhtR2TXOkHtp+
 v3M1PJ7fh+wtiofdV+5MRbl0AveqF7vAzNq00f26GL+GGWMY/RcpcY5FwLFhXFu+0MZm
 1fcWjjEMh8TnyL6EwesEYTenCab6XnjbxZ2rNeOK9XQUA9RXaLOu/+PJ1SKNNqqH3zp6
 1/a7mu3xg4gN5pI9wlif+q05A1PbN+0lg9F0WS7ML80v2MzV9e3/adOXK4Nzqisymj+a
 kJYA==
X-Gm-Message-State: AOAM531gbrRmPSHZxSQoi0sMRkbMwvbzAFdsigNHaLx46iDPyh0BJDb1
 1+2lBDPYbN/VVGDBHhBRFfU=
X-Google-Smtp-Source: ABdhPJxDXUDgRUEjslPhgwpixPit2xwX99b66R6ILTQTnfBKTbH1FtY4iJcuYqnW+VCNscSMCwHhlQ==
X-Received: by 2002:a05:6214:29c3:b0:461:cec5:1ee with SMTP id
 gh3-20020a05621429c300b00461cec501eemr41325002qvb.108.1653828568458; 
 Sun, 29 May 2022 05:49:28 -0700 (PDT)
Date: Sun, 29 May 2022 14:49:23 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: pthom44@live.com.au
Message-ID: <20220529124923.5al46ecuco6257wa@example.org>
References: <SYBP282MB23822FF4083EA4671C275EBEF7D49@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
 <20220528154057.2zva3pnrusnlcgdz@example.org>
 <20220529104641.rjx5hxlwulzefuh7@example.org>
 <SYBP282MB2382374AC883668F6B9B5672F7DA9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SYBP282MB2382374AC883668F6B9B5672F7DA9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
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
X-List-Received-Date: Sun, 29 May 2022 12:49:32 -0000

On Sun, May 29, 2022 at 09:43:02PM +1000, pthom44@live.com.au wrote:
> I think the original suggestion will be better, in kbd/keymap/pine/en.map
> There is only one variant that gets manufactured by pine64. I have updated
> the codeberg repo to reflect that name change to just en.map.
> 
> If you agree with that thinking then I'm happy to proceed with you adding
> the keymap.

Applied. Thanks!

https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git/commit/?id=1589e9e1019756b5287b41dddcd7285271c5990e

> On Sun, May 29 2022 at 12:46:41 PM +0200, Alexey Gladkov
> <gladkov.alexey@gmail.com> wrote:
> > On Sat, May 28, 2022 at 05:41:04PM +0200, Alexey Gladkov wrote:
> > >  On Mon, May 23, 2022 at 11:26:30AM +1000, Peter Thomason wrote:
> > >  > Hi KBD,
> > >  >
> > >  > I made keymap for the PinePhone Keyboard (Linux based smartphone)
> > > and
> > >  > was wondering if I could get it included into the package. I have
> > >  > included the links to my repo for the keymap file:
> > >  > <https://nam12.safelinks.protection.outlook.com/?url=https%3A%2F%2Fcodeberg.org%2FHazardChem%2FPinePhone_Keyboard%2Fsrc%2Fbranch%2Fmain%2Ftty&data=05%7C01%7C%7C190f3a73cdda45818d7708da41608808%7C84df9e7fe9f640afb435aaaaaaaaaaaa%7C1%7C0%7C637894180126748563%7CUnknown%7CTWFpbGZsb3d8eyJWIjoiMC4wLjAwMDAiLCJQIjoiV2luMzIiLCJBTiI6Ik1haWwiLCJXVCI6Mn0%3D%7C3000%7C%7C%7C&sdata=0F9GqoFQKcSsdMO7Zzfj6ygHeR2VUjAGbp5MhEUUYSA%3D&reserved=0>
> > >  >
> > >  > And the phone:
> > >  > <https://nam12.safelinks.protection.outlook.com/?url=https%3A%2F%2Fwiki.pine64.org%2Fwiki%2FPinePhone_&data=05%7C01%7C%7C190f3a73cdda45818d7708da41608808%7C84df9e7fe9f640afb435aaaaaaaaaaaa%7C1%7C0%7C637894180126748563%7CUnknown%7CTWFpbGZsb3d8eyJWIjoiMC4wLjAwMDAiLCJQIjoiV2luMzIiLCJBTiI6Ik1haWwiLCJXVCI6Mn0%3D%7C3000%7C%7C%7C&sdata=gnSLW0JhRGVki9XPSSVnyhzahPGQjG4vRKQ8amtEGkU%3D&reserved=0(Pro)_Keyboard>
> > >  >
> > >  > The whole keyboard can be moved apart from the meta key, space
> > > bar, and
> > >  > the enter key, so I used that basis to write a map that can be
> > > adjusted
> > >  > so the user can move the keys around and still get the
> > > configuration
> > >  > options that they should expect from using the internal firmware
> > > on the
> > >  > keyboard to change what the OS sees from the keyboard.
> > >  >
> > >  > Pleaase let me know if you have any other questions and have a
> > > good
> > >  > day!
> > > 
> > >  I don't mind to add this keymap but the keymap name should match the
> > >  language i.e. in your case kbd/keymap/pine/en.map .
> > > 
> > >  If you have no objections, then I will add a keymap.
> > 
> > Sorry that I didn't think about it and didn't say it earlier.
> > 
> > --
> > Rgrds, legion
> > 
> 

-- 
Rgrds, legion


