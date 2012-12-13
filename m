Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <50C9DAC0.6010608@gmail.com>
Date: Thu, 13 Dec 2012 17:40:16 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/17.0 Thunderbird/17.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <50C70BE2.7050508@gmail.com>
	<56c902e731b99df3bbbe0990ed6de9b1@quantum.linuxfromscratch.org>
	<50C7A51E.8050606@gmail.com>
	<1355340664.1612.5.camel@kyoto.localdomain>
In-Reply-To: <1355340664.1612.5.camel@kyoto.localdomain>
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
X-List-Received-Date: Thu, 13 Dec 2012 13:40:05 -0000

12.12.2012 23:31, Matt Burgess wrote:
> On Wed, 2012-12-12 at 01:26 +0400, Alexey Gladkov wrote:
> 
>> This is really strange. I think you're doing something wrong.
>> In an attachment the generated files.
> 
> Thanks for taking the trouble to generate those for me.  Unfortunately,
> I still see the same errors.  For completeness, here's the instructions
> I'm using:
> 
> tar -xf kbd-1.15.5.tar.gz
> cd kbd-1.15.5
> cp ../loadkeys.analyze.{c,h} src/
> ./configure --prefix=/usr --datadir=/lib/kbd --disable-vlock
> make
> make install
> mv -v /usr/bin/{kbd_mode,loadkeys,openvt,setfont} /bin

Are you sure that you do not regenerated loadkeys.analyze.{c,h} ?

> If you or anyone else has the time, then I can try to debug this using
> gdb (or any other method) if given pretty much step-by-step
> instructions.

I using following test:

./loadkeys -u /lib/kbd/keymaps/i386/qwerty/bg_bds-utf8.map.gz
dumpkeys > keymap-old.map
dumpkeys | ../loadkeys -u
dumpkeys > keymap-new.map
cmp keymap-old.map keymap-new.map &&
   echo 'FILES ARE SAME' || echo "DIFF"

I have the following result:

Loading /lib/kbd/keymaps/i386/qwerty/bg_bds-utf8.map.gz
Loading <stdin>
FILES ARE SAME

-- 
Rgrds, legion


