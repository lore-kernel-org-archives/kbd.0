Return-Path: <ah@fatal.se>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.9 required=5.0 tests=BAYES_00,RDNS_DYNAMIC
 autolearn=no autolearn_force=no version=3.4.1
Date: Sun, 30 Oct 2016 14:14:37 +0100
From: Andreas Henriksson <andreas@fatal.se>
To: Mikulas Patocka <mikulas@twibright.com>
Message-ID: <20161030131437.GA31118@fatal.se>
References: <alpine.DEB.2.02.1610301228350.372@leontynka>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.DEB.2.02.1610301228350.372@leontynka>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-Mailman-Approved-At: Sun, 30 Oct 2016 16:33:03 +0300
Cc: Alexey Gladkov <gladkov.alexey@gmail.com>,
 Console utilities maintainers <pkg-kbd-devel@lists.alioth.debian.org>,
 kbd@lists.altlinux.org
Subject: Re: [kbd] [Pkg-kbd-devel] loadkeys can't load Czech keyboard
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
X-List-Received-Date: Sun, 30 Oct 2016 13:14:44 -0000

Hello Mikulas Patocka.

On Sun, Oct 30, 2016 at 12:51:09PM +0100, Mikulas Patocka wrote:
> Hi
> 
> The loadkeys program on debian sid loads the Czech keyboard incorrectly.

Thanks for notifying us in the Debian camp. Please consider filing
a proper bug report using the reportbug utility.

We'll be freezing Debian for the next stable release soon, so if
you'd like to see some fixes cherry-picked before that I'd be happy
to have bug reports where we can discuss what to cherry-pick.

> 
> The bug is in the upstream package "kbd", I bisected it and it is caused 
> by the commit 3fdbff332a6ef88a2447584c47a8616dceb19548 ("ksyms: Global 
> syms[] and charsets[] shouldn't be modified"). Prior to this commit, the 
> keyboard is loaded correctly.

Have you tried the latest commit[0] to see if it fixes the problem as
discussed recently on this mailing list post[1]?

(Maybe your issue is unrelated to the discussed one, but you're both using
unicode and both references the same commit causing the issue.....)

Regards,
Andreas Henriksson

[0]: http://git.altlinux.org/people/legion/packages/kbd.git?p=kbd.git;a=commitdiff;h=64dfc1442011b3d9d892fd20476efa46fcaa992f
[1]: https://lists.altlinux.org/pipermail/kbd/2016-October/000602.html


