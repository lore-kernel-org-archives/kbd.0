Return-Path: <mikulas@twibright.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.1 required=5.0 tests=BAYES_00,RDNS_NONE
 autolearn=no autolearn_force=no version=3.4.1
Date: Thu, 3 Nov 2016 23:16:59 +0100 (CET)
From: Mikulas Patocka <mikulas@twibright.com>
X-X-Sender: mikulas@leontynka
To: Alexey Gladkov <gladkov.alexey@gmail.com>
In-Reply-To: <20161101144705.GG2194@comp-core-i7-2640m-0182e6.fortress>
Message-ID: <alpine.DEB.2.02.1611032316350.21565@leontynka>
References: <20161101144705.GG2194@comp-core-i7-2640m-0182e6.fortress>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-Mailman-Approved-At: Fri, 04 Nov 2016 15:38:02 +0300
Cc: Oleg Bulatov <oleg@bulatov.me>, pkg-kbd-devel@lists.alioth.debian.org,
 kbd@lists.altlinux.org
Subject: Re: [kbd] Fix charsets handling in the loadkeys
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
X-List-Received-Date: Thu, 03 Nov 2016 22:17:05 -0000



On Tue, 1 Nov 2016, Alexey Gladkov wrote:

> Hello!
> 
> Oleg Bulatov has fixed charsets handling. There must be a better fix for
> bug which is found Michal Soltys. Also it should fix the problem with
> deadkeys.
> 
> Can you test it and confirm the fix ?
> 
> http://git.altlinux.org/people/legion/packages/kbd.git?a=log;h=refs/heads/from-dmage
> https://github.com/legionus/kbd/commits/from-dmage
> 
> -- 
> Rgrds, legion

Czech keyboard works with the from-dmage branch. Thanks.

Mikulas

