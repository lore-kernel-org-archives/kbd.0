Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc;
 bh=RhhcwXHmhXkfuahq8xoQPI3pXWeZJE6v0a/isFZWy6I=;
 b=Nhs0Y/gnPufPb+x2bSVgTbatZHeNlxvjUwEOtHtJHocD+VEY29UcYJbh3HObr9HRIi
 LLIR00HAewVZcU4ViCzdYqizz/1sDZF37Iz8S//weHZ1fmsvjHvvR8IIqvzeh4+YCttG
 ZGH71FsX1n4fjfxJTJ4wcWSWZYqQyu783i9wpifcHQlSrjZceO0IcQZjcXFYFvAEeiBU
 x8Fn5gcQCXHlnlkNT4DBs7qtA++r6W80/o9RQe8rhOPt/w7ROxdis/jiEtIw4VJnikLs
 J5DIvjn2a6mS6U7YJZ0hYShUjSX11OGp1oSfE/7PC2bC8t0A9BMOW5ddWXTjRgfrIQY9
 +jXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc;
 bh=RhhcwXHmhXkfuahq8xoQPI3pXWeZJE6v0a/isFZWy6I=;
 b=SX8hKdM462KTmVnzE73y5rXMTKUeEKUZOYky1lOBlZZkCy2vG4fxGbEmz1ig0+4h8a
 MyScQUK938fMy6klzbWNtWJdRdKrb7trxPo28rq1qmqicTH1hd3vEe0Cy/EvHvPCJBAA
 i5gKrXBxzg1oHOYkOJf5NnmmpwjfUIjRrzqEZaABVTMYG61wg3wuiDmVG20/rDLQNTiC
 QsnVZznFEcWU18amx+wMGR/CqRL97IqaBNVyMVU5deub3nPRoKJZmEQ2UvjiK/ssKTpO
 yAhCVttP7ObKaMGmcUuhKUudanaB06QYToRCLc2UdzRfjOxU+OmFtDJkYShDZ7BSq9wA
 ExVA==
X-Gm-Message-State: ACgBeo0jrW+cLArdLeclATpJkM4+0Dea02taGfiXzaGAE759ZHOj0B0o
 w9ik4n5nojq8SDj/5fAz+yU=
X-Google-Smtp-Source: AA6agR5vQ3IAecFgpXcTzQST5a5BDwcnOSXIBIyauitUShdOJOvII+7lnvjJw+nteslSTbOvBSd9Mw==
X-Received: by 2002:a17:907:2d0b:b0:730:63dd:748e with SMTP id
 gs11-20020a1709072d0b00b0073063dd748emr23933402ejc.307.1660214484892; 
 Thu, 11 Aug 2022 03:41:24 -0700 (PDT)
Date: Thu, 11 Aug 2022 12:41:19 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Peter Thomason <pthom44@live.com.au>
Message-ID: <YvTczxJ9vxAko6o1@example.org>
References: <SYBP282MB2382065B7012C71570E79B6EF79E9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SYBP282MB2382065B7012C71570E79B6EF79E9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] PPKB map file v2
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
X-List-Received-Date: Thu, 11 Aug 2022 10:41:31 -0000

On Sat, Aug 06, 2022 at 08:05:53AM +1000, Peter Thomason wrote:
> Hi Alexey,
> 
> I have made some changes to the pinephone keyboard map file after a
> user found some issues and I haven't heard anything back for a while so
> I'm happy to get the improved file upstreamed.
> 
> Here is the link to the file:
> https://codeberg.org/HazardChem/PinePhone_Keyboard/src/branch/main/tty/en.map
> 

Updated. Thanks!

-- 
Rgrds, legion


