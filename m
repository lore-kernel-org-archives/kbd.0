Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <516E9BC8.7040601@gmail.com>
Date: Wed, 17 Apr 2013 16:55:36 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130411 Thunderbird/17.0.5
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <516DD6E5.8090404@narod.ru>
In-Reply-To: <516DD6E5.8090404@narod.ru>
X-Enigmail-Version: 1.6a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] Caps Lock doesn't affect e.g. Cyrillic letters in UTF-8
 keymaps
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
X-List-Received-Date: Wed, 17 Apr 2013 12:55:57 -0000

17.04.2013 02:55, Maxim Ganetsky wrote:
> Hello.
> 
> When using e.g. ruwin_ct_sh-UTF-8 keymap (in pure console, no X involved 
> ;) ) Caps Lock doesn't work for Cyrilic letters. Shift key does work for 
> them, though.
> 
> Looks like Cyrillic letters are not interpreted as such because they are 
> defined in the following way:
> 
> altgr		keycode  16 = 	U+0439
> altgr	shift	keycode  16 = 	U+0419
> 
> But probably (judging by keymaps man page) they should be defined like this:
> 
> altgr		keycode  16 = 	+U+0439
> altgr	shift	keycode  16 = 	+U+0419
> 
> This looks like a regression during Unicode conversion and affects all 
> Unicode keymaps.
> 
> Would be nice to have this sorted out.

I think you're right.

-- 
Rgrds, legion


