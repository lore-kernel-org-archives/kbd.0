Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
Date: Fri, 30 Nov 2012 23:02:35 +0000
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20121130230235.GA8655@milliways>
References: <CAE8zHmRJ574XPEngF_gbprDiVFwDVYRR9A5Me6iCPr6Pk050JA@mail.gmail.com>
	<50B1F3A6.2090102@gmail.com>
	<CAE8zHmTxoKBHZOA26nmAo2W12qedJGNM_W+4N+_GQu84+Wu7OQ@mail.gmail.com>
	<CAE8zHmQQJu90VyLXv905AU=mLODsQiaXddEJa7sBmFXoDj9vcQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE8zHmQQJu90VyLXv905AU=mLODsQiaXddEJa7sBmFXoDj9vcQ@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Cloudmark-Analysis: v=1.1 cv=GaEGOwq9FwezmTggA+b6yC6zDZF2HYaK6RN/tSqdnVA=
	c=1 sm=0 a=wom5GMh1gUkA:10 a=exiV6CNsBNIA:10 a=uObrxnre4hsA:10
	a=IkcTkHD0fZMA:10 a=V1M8Njz4AAAA:8 a=VwQbUJbxAAAA:8
	a=bH78PYQqAAAA:8 a=XRBX3q3SR6elO1Bi_JcA:9 a=QEXdDO2ut3YA:10
	a=S4ZCkhqx_qMA:10 a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
Subject: Re: [kbd] mapscrn: cannot open map file _8859-15_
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
X-List-Received-Date: Fri, 30 Nov 2012 23:02:49 -0000

On Fri, Nov 30, 2012 at 10:27:08PM +0200, Raphael Yoshimura wrote:
> No idea ? Anyone ?
> 
 It appears to be something specific to Mageia.  Try grepping for
SYSFONTACM in your bootscripts (/etc/rc.d/init.d/*, probably) to see
how it gets used.  Not every distro uses /etc/sysconfig/i18n - it
seems to be used in distros derived from Red Hat, but it's possible
that Mageia has changed things over the years.

> >> 25.11.2012 04:53, Raphael Yoshimura wrote:
> >> > Hello all,
> >> > I'm having an annoying issue with kbd that I can't seem to resolve:
> >> > When I boot, during the boot screen after GRUB I see an error saying:
> >> > "mapscrn: cannot open map file _8859-15_"
> >> >
> >> > I'm using Mageia 2 Linux and my secondary language is Bulgarian.
> >> >
> >> > This is how my /etc/sysconfig/i18n looked like;
> >> >
> >> > SYSFONTACM=8859-15
> >> >> LANGUAGE=en_US:en
[...]
> >> >
> >> > I was having unicode issues aside, so when I enabled UTF-8 from Mageia
> >> > Control Center, the first line disappeared. Now it looks like this.
> >> >
 I still can't parse this comment - you say the first line
disappeared - presumably you mean the mapscrn error message ?
> >> > LANGUAGE=en_US:en
[...]
> >> >
> >> >
> >> > However the error still exists.

 but I don't understand *what* the error is.  Does your keyboard
work correctly in the console, or is it trashed ?
> >> >
> >> > One person running Archlinux on initramfs solved his issue this way:
> >> >
> >> > removed the keymap HOOK in the configuration file / etc /
> >> mkinitcpio.conf
> >> >> and regenerated the initramfs
> >> >
> >> >
> >> > However I'm not running Archlinux, I don't have a /etc/mkinitcpio.conf
> >> and
> >> > I'm on a ext4 not an initramfs.

 Most distros use a variant of initramfs or initrd - it lets them
build almost everything as a module, including filesystems and disk
controllers.  That part has nothing to do with the filesystem type,
it is bundled in with the kernel.  I think that you probably need to
regenerate whichever you are using whenever you change the setup.

> >> >
> >> > Any ideas will be greatly appreciated.
> >>
> >> https://wiki.mageia.org/en/Mageia_2_beta2#initrd
> >>
> >> "Mageia 2 will default to dracut as tool for creating initrds (initial
> >> ramdisk, used during boot). We still provide mkinitrd for those that
> >> need that, but will only support it when used with initscripts. Users
> >> of systemd must use dracut."
> >>
> >> So for initrd you can use either the mkinitrd or dracut. It depends on
> >> the configuration. So, do you have a systemd ?
> >>
> >> You are using dracut if you have a systemd. Here's how to set up the
> >> console in dracut:
> >>
> >> http://www.kernel.org/pub/linux/utils/boot/dracut/dracut.html#_i18n
> >>
> >> Check out your /etc/vconsole.conf.
> >>
> >> --
> >> Rgrds, legion
> >>
> >> _______________________________________________
> >> kbd mailing list
> >> kbd@lists.altlinux.org
> >> https://lists.altlinux.org/mailman/listinfo/kbd
> >>
> >
> >
> > Hello,
> > Thanks for the fast reply.
> > I do have a "systemd" directory, however I don't have a "vconsole.conf" in
> > /etc/
> >
> > :(
> >
> >
 Legion's comment above appears to address the problem (although I've
no idea whether you should be using mkinitrd or dracut).  Are there
any mageia lists where you can ask for help on this ?  The big
questions are whether you are running systemd (probably, but now
that udev is part of systemd, the presence of a systemd directory
isn't necessarily conclusive!), and how to correctly reconfigure the
initrd on Mageia.  All of that is distro-specific.

ĸen
-- 
das eine Mal als Tragödie, das andere Mal als Farce

