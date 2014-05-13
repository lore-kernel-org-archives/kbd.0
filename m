Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,SPF_SOFTFAIL
	autolearn=no version=3.2.5
Message-ID: <5372027B.7030501@gmail.com>
Date: Tue, 13 May 2014 15:31:07 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.5.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <6d7ec197.14e.145ec609367.Coremail.merlin_dou@yeah.net>
In-Reply-To: <6d7ec197.14e.145ec609367.Coremail.merlin_dou@yeah.net>
X-Enigmail-Version: 1.6
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] My keymap is finished. But I have a problem to consult
 you.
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
X-List-Received-Date: Tue, 13 May 2014 11:31:20 -0000

11.05.2014 21:42, Merlin Dou wrote:
> It is me, again. LOL :)
> This time, I write a clear keymap. 
> 
> The following is my keymap. Feel free to add it.
> I have 2  problem to consult you:
>  Q1:
>          When I read the keymap files in kbd folder (/usr/share/kbd/keymaps/i386/dvorak), I found a lot of things like:
>             Meta_one
>             Meta_exclam
>             Meta_bar
>             ... ...
>            I am wondering what is Meta_ ?

It means meta state (KT_META in linux/keyboard.h). You can get a
Meta_KEY if you use the Alt, Alt_Gr or Escape for example.

>  Q2:
>          I don't know the naming rule about keymap.
>          But It seems that the name is too long. I have to call the kemap:
>                 dvorak-codetodeath.map.gz
>                 codetodeath-dvorak.map.gz
>          or shorter:
>                 dvorak-ctd.map.gz
>                 ctd-dvorak.map.gz
>          Which name should I choose ?

I like the second option more.

> include "linux-with-two-alt-keys"
> include "windowkeys.map.gz"

You probably wanted to write: include "windowkeys" ? :)

-- 
Rgrds, legion


