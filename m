Return-Path: <matthew@linuxfromscratch.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW
	autolearn=ham version=3.2.5
Message-ID: <1355340664.1612.5.camel@kyoto.localdomain>
From: Matt Burgess <matthew@linuxfromscratch.org>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Date: Wed, 12 Dec 2012 19:31:04 +0000
In-Reply-To: <50C7A51E.8050606@gmail.com>
References: <50C70BE2.7050508@gmail.com>
	<56c902e731b99df3bbbe0990ed6de9b1@quantum.linuxfromscratch.org>
	<50C7A51E.8050606@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4 (3.4.4-2.fc17) 
Mime-Version: 1.0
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
X-List-Received-Date: Wed, 12 Dec 2012 19:31:23 -0000

On Wed, 2012-12-12 at 01:26 +0400, Alexey Gladkov wrote:

> This is really strange. I think you're doing something wrong.
> In an attachment the generated files.

Thanks for taking the trouble to generate those for me.  Unfortunately,
I still see the same errors.  For completeness, here's the instructions
I'm using:

tar -xf kbd-1.15.5.tar.gz
cd kbd-1.15.5
cp ../loadkeys.analyze.{c,h} src/
./configure --prefix=/usr --datadir=/lib/kbd --disable-vlock
make
make install
mv -v /usr/bin/{kbd_mode,loadkeys,openvt,setfont} /bin

If you or anyone else has the time, then I can try to debug this using
gdb (or any other method) if given pretty much step-by-step
instructions.

Thanks,

Matt.


