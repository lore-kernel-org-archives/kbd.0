Return-Path: <ajv-mberaterrity@vsta.org>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,RP_MATCHES_RCVD
 autolearn=ham autolearn_force=no version=3.4.1
Message-ID: <41945c929b9cb3612b962988d4a3df23.squirrel@vsta.org>
Date: Mon, 29 Aug 2016 08:17:29 -0700
From: Andy Valencia <ajv-mberaterrity@vsta.org>
To: kbd@lists.altlinux.org
User-Agent: SquirrelMail/1.4.23 [SVN]
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Priority: 3 (Normal)
Importance: Normal
Subject: [kbd] [Fwd: Re: [Pkg-kbd-devel] kbd -b needlessly requires VT
	access]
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
X-List-Received-Date: Mon, 29 Aug 2016 15:17:37 -0000

At the request of Andreas, I am forwarding this bug I reported on Debian.
Briefly, loadkeys in -b mode is just a file utility, converting text
format to binary.  And yet the code is structured so that a console
FD must be opened, needlessly requiring the file conversion to be run
in a console environment.

Thanks,
Andy Valencia


---------------------------- Original Message ----------------------------
Subject: Re: [Pkg-kbd-devel] kbd -b needlessly requires VT access
From:    "Andreas Henriksson" <andreas@fatal.se>
Date:    Sun, August 28, 2016 4:59 am
--------------------------------------------------------------------------

Hello Andy Valencia.

On Fri, Aug 26, 2016 at 08:54:53AM -0700, Andy Valencia wrote:
> When generating a binary map using "loadkeys -b" to target a smaller
> device, the command fails unless run in an environment where it can
> access a console device for itself.  This is due to its unconditional
> use of getfd(), even when all the command is going to do is write
> out a binary version of its input file.

I see that the fd returned from getfd is only conditionally used, but
the call to getfd will result in exit(1) being called if getfd is
about to fail. This indeed sounds suboptimal.
Not sure if moving the getfd call to where fd is used, or if guarding
the early call to getfd with the same guards that will make use
of getfd, is the best option.

Could you please try to contact the upstream development list about
this issue?

https://lists.altlinux.org/mailman/listinfo/kbd

Regards,
Andreas Henriksson



