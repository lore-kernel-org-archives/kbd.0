Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 2 Oct 2018 22:55:13 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20181002205513.GI3219@comp-core-i7-2640m-0182e6>
References: <CADoWrG8jjyqU0K9bXWxgjyggxUov5S0Rt=Cbh+8NFObCG9ZfrA@mail.gmail.com>
 <CADoWrG_Py66T7AuVS9P+HYZbjNEov1PjrETz2QC-duc6RAnQVg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADoWrG_Py66T7AuVS9P+HYZbjNEov1PjrETz2QC-duc6RAnQVg@mail.gmail.com>
Subject: Re: [kbd] Please accept this patch to make Norwegian kb-layout
 actually match the markings on most Norwegian keyboards.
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
X-List-Received-Date: Tue, 02 Oct 2018 20:55:17 -0000

On Sat, Sep 29, 2018 at 06:43:22AM +0200, Hagbard Celine wrote:
> I sent this about two weeks ago, but it did not seem to get
> trough(according to the list archive page). So I'm trying again after
> subscribing to the list.
> 
> Hi. this has bothered me since my firs Linux install in the kernel 2.x
> days. None of the Norwegian KB-layouts for console has matched any
> keyboard I've ever seen.
> 
> A few years ago I got fed up, and made my own layout. This layout has
> been used on about 10 different keyboard for more than 3 years, and
> Ive yet to find any key not matching the actual markings on the keys.
> 
> Following is a patch against kbd-2.0.4, thanks:

Looks good. Applied. Thanks!

> diff -uNr a/data/keymaps/i386/qwerty/no.map b/data/keymaps/i386/qwerty/no.map
> --- a/data/keymaps/i386/qwerty/no.map	2012-02-27 11:27:11.000000000 +0100
> +++ b/data/keymaps/i386/qwerty/no.map	2018-09-17 09:27:14.064598049 +0100
> @@ -43,20 +43,21 @@
>  keycode  15 = Tab
>  	shift	keycode  15 = Meta_Tab
>  	alt     keycode  15 = Meta_Tab
> -keycode  26 = braceright       bracketright
> -	control keycode  26 = Escape
> -	alt     keycode  26 = Meta_bracketleft
> +keycode  26 = aring    Aring          braceright      bracketright
> +	control keycode  26 = Control_bracketright
> +	alt keycode      26 = Meta_bracketright
>  keycode  27 = asciitilde       asciicircum      asciitilde
>  	control keycode  27 = Control_bracketright
>  	alt     keycode  27 = Meta_bracketright
>  keycode  28 = Return
>  	alt     keycode  28 = Meta_Control_m
>  keycode  29 = Control
> -keycode  39 = bar              backslash
> -	alt     keycode  39 = Meta_semicolon
> -keycode  40 = braceleft        bracketleft
> -	control keycode  40 = Control_g
> -	alt     keycode  40 = Meta_apostrophe
> +keycode  39 = oslash   Ooblique       bar     backslash
> +	control keycode  39 = Control_backslash
> +	alt keycode  39 = Meta_backslash
> +keycode  40 = ae       AE             braceleft       bracketleft
> +	control keycode  40 = Escape
> +	alt keycode      40 = Meta_bracketleft
>  keycode  41 = bar
>  	control keycode  41 = nul
>  	alt     keycode  41 = Meta_grave
> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd
> 

-- 
Rgrds, legion


