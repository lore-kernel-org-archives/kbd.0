Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47B551EB.7000200@gmail.com>
Date: Fri, 15 Feb 2008 11:48:43 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
Organization: ALT Linux
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.6) Gecko/20070803 Thunderbird/2.0.0.6 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <47B323E8.10604@gmail.com>
	<20080214235715.GN25954@genesis.frugalware.org>
In-Reply-To: <20080214235715.GN25954@genesis.frugalware.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] I: kbd-1.14.1wip
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Feb 2008 08:48:52 -0000

Miklos Vajna wrote:
> probably you remember git bisect found that the commit that introduced
> autoconf broke the loading of the hu keymap here.
> 
> now i did a git pull and the problem is still there. however if i
> compile kbd from the above tarball, it works properly.

Cool.

> maybe the autoconf version used matters? i have 2.61 here.

Nop.

> hmm..

I has made diff between kbd-1.14 and your tarball... difference only
in kbd/src/analyze.c file. I generated analyze.c and loadkeys.c in
the kbd-1.14.1wip.

-- 
Rgrds, legion

