Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <50C70BE2.7050508@gmail.com>
Date: Tue, 11 Dec 2012 14:33:06 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/17.0 Thunderbird/17.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <1355174446.1626.9.camel@kyoto.localdomain>
In-Reply-To: <1355174446.1626.9.camel@kyoto.localdomain>
X-Enigmail-Version: 1.5a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] Kbd-1.15.5 fails to loadkeys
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
X-List-Received-Date: Tue, 11 Dec 2012 10:32:43 -0000

11.12.2012 01:20, Matt Burgess wrote:
> Hi,
> 
> The Linux From Scratch bootscripts have a snippet that, on my box, does
> the following in order to convert a legacy (non-UTF-8) keymap to UTF-8:
> 
> dumpkeys -c "iso-8859-1" | loadkeys -u
> 
> This fails with the following output:
> 
> unknown keysym 'compose'
> <stdin>:693: syntax error
> syntax error in map file
> key bindings not changed
> Loading <stdin>
> 
> This appears to be a regression from 1.15.3.

Can you test the fix ?

http://git.altlinux.org/people/legion/packages/kbd.git?p=kbd.git;a=commit;h=7e06e56157e8431d02e1377cdc44230944203d88

-- 
Rgrds, legion


