Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,SPF_SOFTFAIL
	autolearn=no version=3.2.5
Message-ID: <52D3D354.6030903@gmail.com>
Date: Mon, 13 Jan 2014 15:51:48 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.2.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <CAEpQGN996ZOkHzdnc5YVcsFQNArjuUos=SiJ-wysUKYYdsPOeg@mail.gmail.com>
In-Reply-To: <CAEpQGN996ZOkHzdnc5YVcsFQNArjuUos=SiJ-wysUKYYdsPOeg@mail.gmail.com>
X-Enigmail-Version: 1.6
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] Semi-mechanical keyboard not working properly on linux
 kernel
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
X-List-Received-Date: Mon, 13 Jan 2014 11:51:59 -0000

09.01.2014 07:33, Anh Tu Nguyen wrote:
> I have some issues on a NKRO keyboard (USB port) which is working fine on
> Windows box.
> Under Linux (tested in Arch, Debian-based distros), the Ctrl/Alt/Win keys
> invokes Shift keycode as I tested with showkey -s. So I guess it's
> conflicting with the kernel keyboard driver.
> I really want to make a patch for this keyboard but don't have enough
> resource about it.
> Is there any resource about how Linux and Windows keyboard driver is
> different?
> Also, I hope someone can give me a hint about how to debug the raw
> event/signal that the keyboard send to kernel.

I'm not big kernel hacker, but you can use /dev/input/eventXX for
this. If I was on your place, I would read linux/Documentation/input/*

But honestly, it's better to ask these questions in the corresponding
kernel maillist.

-- 
Rgrds, legion


