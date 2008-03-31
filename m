Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47F0D8D0.909@gmail.com>
Date: Mon, 31 Mar 2008 16:28:00 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.12) Gecko/20080304 Thunderbird/2.0.0.12 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <200803301314.25946.vapier@gentoo.org>
In-Reply-To: <200803301314.25946.vapier@gentoo.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] [patch] do not use -s with `install`
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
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
X-List-Received-Date: Mon, 31 Mar 2008 12:28:49 -0000

Mike Frysinger wrote:
> stripping is for the admin to do, not the package.  it also breaks things as 
> `install -s` will always execute `strip` which may not be the strip you want 
> when cross-compiling.
> 
> i just run: sed -i 's:install -s:install:' src/Makefile.in

I prefer to add configure option for the given action: --enable-strip.

-- 
Rgrds, legion

