Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <4B170D4C.7060700@gmail.com>
Date: Thu, 03 Dec 2009 03:58:52 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.6pre) Gecko/20091129 Lightning/1.0b1pre
	Thunderbird/3.0.1pre
MIME-Version: 1.0
To: kbd@lists.altlinux.org, 558492@bugs.debian.org
References: <20091129115349.GA31174@mix.mmjgroup.com>
	<20091130190528.GA5624@graeme>
In-Reply-To: <20091130190528.GA5624@graeme>
X-Enigmail-Version: 0.97a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] Bug#558492: kbd_1.15.1-1(ia64/unstable): FTBFS: compile
 errors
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
X-List-Received-Date: Thu, 03 Dec 2009 00:59:10 -0000

On 30.11.2009 22:05, Michael Schutte wrote:
> Hi Alexey!
> 
> kbd fails to build on several architectures supported by Debian
> GNU/Linux, namely Alpha, ARM, PA-RISC, IA-64, MIPS and SPARC.  This is
> the relevant part from the original bug report:

Thanks for the report.

> (If you wish, you can find the full build logs for all architectures at
> <https://buildd.debian.org/build.cgi?pkg=kbd>.)

> I guess the most “correct” fix is a memcpy() of the input buffer to the
> correctly aligned address of psfhdr.

Yes. I think this is the most correct way.

http://git.altlinux.org/people/legion/packages/kbd.git?p=kbd.git;a=commitdiff;h=d10c22e120863a4dc2dc6fd82431bdb962327891

This should fix the problem. But I checked the only cross-compilation
for ARM.

Can you confirm fix for other archs?

-- 
Rgrds, legion


