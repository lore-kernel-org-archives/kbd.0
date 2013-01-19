Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <50FB2560.9040007@gmail.com>
Date: Sun, 20 Jan 2013 02:59:44 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130117 Thunderbird/17.0.2
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <50F556C3.7080400@gmail.com>
In-Reply-To: <50F556C3.7080400@gmail.com>
X-Enigmail-Version: 1.5a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] Binding Ctrl+Tab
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
X-List-Received-Date: Sat, 19 Jan 2013 22:59:41 -0000

15.01.2013 17:16, Kristof Ralovich wrote:
> Dear All,
> 
> I would like to assign the "Ctrl+Tab" key combination in Ubuntu 12.04 
> linux text console (not under X11). My end goal is binding commands to 
> it in emacs. "Ctrl", "Tab", and "Alt+Tab" works dy default, but not 
> "Ctrl+Tab".

What is the problem with the "Ctrl+Tab" ?

First find the key code for TAB.

 % showkey
 keycode  15 press
 keycode  15 release

OK, so tab is key 15. Now I want to assign the symbol @ to Ctrl Tab.

control keycode 15 = at

It assigned the symbol @ to the control tab combination.

-- 
Rgrds, legion


