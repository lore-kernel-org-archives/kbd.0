Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Thu, 28 May 2020 23:34:29 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20200528213429.svezguekvw4x4gkh@comp-core-i7-2640m-0182e6>
References: <20200516162009.GA8332@i7>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200516162009.GA8332@i7>
Subject: Re: [kbd] Plus instead acute accent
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
X-List-Received-Date: Thu, 28 May 2020 21:34:36 -0000

On Sat, May 16, 2020 at 06:20:09PM +0200, DGSJ wrote:
> Hello:
> I'm working in a customized Linux distro for Raspberry Pi 3 B+, in 64-bit
> architecture, with a Raspbrerry kernel, version 5.6.4-v8+.
> 
> I'm using to control the terminal kbd-2.2.0, cross-compiled from source, 
> and Graft as package manager.
> 
> I'm having a problem with Spanish acute accents in vowels. If you try to
> write an acute accented vowel, for example ?, this is what yo see in the
> screen:

Can you tell the keycode of what you pressed ?
You can get it using the showkey utility.

> $> +a
> 
> It is to say, the dead key is not working, and moreover, instead of the
> acute accent, the plus symbol is displayed.
> 
> There are other symptoms of the misconfiguration:
> key    ??{    displays    +*~
> key    `^[    displays    '(circumflex s)?
> key    +*     displays    [{
> key    }?     displays    ]}
> 
> Fortunately ? and ? work fine ;-), and the rest of the keys are ok.
> 
> Here are some details about the console and the keyboard.
> 
> - Console.
> It is an interactive login shell invoked after boot with agetty, I mean
> it is not a GUI console. The framebuffer supports graphics. 
> 
> Regarding the environmental and console variables:
> LANG=es_ES.ISO-8859-15@euro
> TERM=Linux
> FONT=lat0-16
> 
> - Keyboard
> According to 'kbd_mode' the keyboard is set in Unicode mode (UTF-8), the map
> is es ('loadkeys es').

There are at least two es keymaps:

keymaps/i386/olpc/es.map
keymaps/i386/qwerty/es.map

which one are you using?

> Well, I think I've missed something to make the accents or the deadkeys work.

However, I do not see deadkeys in both es keymaps.

> Any help will be welcomed. Thank you in advance for your cooperation.
> 
> -------------------------
> Daniel Guti?rrez
> 

> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd


-- 
Rgrds, legion


