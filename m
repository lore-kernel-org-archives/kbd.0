Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <50B1F3A6.2090102@gmail.com>
Date: Sun, 25 Nov 2012 14:32:06 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/17.0 Thunderbird/17.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <CAE8zHmRJ574XPEngF_gbprDiVFwDVYRR9A5Me6iCPr6Pk050JA@mail.gmail.com>
In-Reply-To: <CAE8zHmRJ574XPEngF_gbprDiVFwDVYRR9A5Me6iCPr6Pk050JA@mail.gmail.com>
X-Enigmail-Version: 1.5a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Sun, 25 Nov 2012 10:32:11 -0000

25.11.2012 04:53, Raphael Yoshimura wrote:
> Hello all,
> I'm having an annoying issue with kbd that I can't seem to resolve:
> When I boot, during the boot screen after GRUB I see an error saying:
> "mapscrn: cannot open map file _8859-15_"
> 
> I'm using Mageia 2 Linux and my secondary language is Bulgarian.
> 
> This is how my /etc/sysconfig/i18n looked like;
> 
> SYSFONTACM=8859-15
>> LANGUAGE=en_US:en
>> LC_ADDRESS=bg_BG
>> LC_COLLATE=en_US
>> LC_NAME=bg_BG
>> LC_NUMERIC=bg_BG
>> LC_MEASUREMENT=bg_BG
>> LC_TIME=en_US
>> LANG=en_US
>> LC_IDENTIFICATION=bg_BG
>> LC_MESSAGES=en_US
>> LC_CTYPE=en_US
>> LC_TELEPHONE=bg_BG
> 
> 
> I was having unicode issues aside, so when I enabled UTF-8 from Mageia
> Control Center, the first line disappeared. Now it looks like this.
> 
> LANGUAGE=en_US:en
>> LC_ADDRESS=bg_BG
>> LC_COLLATE=en_US
>> LC_NAME=bg_BG
>> LC_NUMERIC=bg_BG
>> LC_MEASUREMENT=bg_BG
>> LC_TIME=en_US
>> LANG=en_US
>> LC_IDENTIFICATION=bg_BG
>> LC_MESSAGES=en_US
>> LC_CTYPE=en_US
>> LC_TELEPHONE=bg_BG
> 
> 
> However the error still exists.
> 
> One person running Archlinux on initramfs solved his issue this way:
> 
> removed the keymap HOOK in the configuration file / etc / mkinitcpio.conf
>> and regenerated the initramfs
> 
> 
> However I'm not running Archlinux, I don't have a /etc/mkinitcpio.conf and
> I'm on a ext4 not an initramfs.
> 
> Any ideas will be greatly appreciated.

https://wiki.mageia.org/en/Mageia_2_beta2#initrd

"Mageia 2 will default to dracut as tool for creating initrds (initial
ramdisk, used during boot). We still provide mkinitrd for those that
need that, but will only support it when used with initscripts. Users
of systemd must use dracut."

So for initrd you can use either the mkinitrd or dracut. It depends on
the configuration. So, do you have a systemd ?

You are using dracut if you have a systemd. Here's how to set up the
console in dracut:

http://www.kernel.org/pub/linux/utils/boot/dracut/dracut.html#_i18n

Check out your /etc/vconsole.conf.

-- 
Rgrds, legion


