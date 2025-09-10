Received: from sdaoden.eu (sdaoden.eu [217.144.132.164])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8D4306D52
	for <kbd@lists.linux.dev>; Wed, 10 Sep 2025 12:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=217.144.132.164
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1757507852; cv=none; b=lz8W5mlhc/12VLtYqKIT1VX5s+17KFr6+Onk9RNgURdNITBJHSalnuEWdepDLKkfKc6sPoeAeN1uHEmKUiUVk6RhJRJ5EywSxchQgM68hVKhtrwE26awVdrBYoBMtyHIxBWXEuKbdfN9QZvKoM9Xm3RP7RlZL/zTJtRp/u8L2PE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1757507852; c=relaxed/simple;
	bh=Q7rZ63+A7vcvNEzcQn5y7Rgp+WALXYwnxQOhuff24XI=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References; b=hoYLmhLLLi4vGnY7+o40qtFj7QlWElmQsWN6LjFj7QlU6SfGOhiVzewQipggftRPGVvIWRcW1tx2HDOPDiiGhSVQ4EJ/4uoLaySSlCBu+qvHu00h8JCFgelvX5BErlrl00tjfrVr8asYR1eBXeZiN/EamBcSS0jYnXcRPLLCknE=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu; spf=pass smtp.mailfrom=sdaoden.eu; dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b=lF2KxAbq; arc=none smtp.client-ip=217.144.132.164
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b="lF2KxAbq"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sdaoden.eu;
 s=citron; t=1757507845; x=1758174511; h=date:author:from:to:cc:subject:
  message-id:in-reply-to:references:mail-followup-to:openpgp:blahblahblah:
  author:from:subject:date:to:cc:resent-author:resent-date:resent-from:
  resent-sender:resent-to:resent-cc:resent-reply-to:resent-message-id:
  in-reply-to:references:mime-version:content-type:
  content-transfer-encoding:content-disposition:content-id:
  content-description:message-id:mail-followup-to:openpgp:blahblahblah;
 bh=5KfZZyGgYdiyX/9I2KOHLI1nOKImTxlIBsa7f4A+IHU=;
 b=lF2KxAbqe/6xLyOLOrameGfySy+1Lk2mKUn50sXt2iBYqKBwqNhkt6ioDc9AlH2WQytURdOs
  JVjBL1L2UAT7tJ9HmKLFMiF8tznBUUqo3ReLC4TQhsFStEZ1w5pwhoZq8X6zlHaxlMxffHvMCQ
  jbt75Gk9QgGX7Z278pt3KniTVysuvPCTTndUSxc15y0FnY4Ihyr+62mx7VigvsS8XMGafZTBhy
  4egle8VhSGpG+cpB6YtvH153soYw+xhGx7aWHOQX1CwYDd2nWXyocjitei1XMRvuVePIV3l1qb
  v0sY+oLVKIZdXofDrsKKmoeTvS9vWdI4AqsqlEoYBm069OcA==
Date: Wed, 10 Sep 2025 14:37:24 +0200
Author: Steffen Nurpmeso <steffen@sdaoden.eu>
From: Steffen Nurpmeso <steffen@sdaoden.eu>
To: Alexey Gladkov <legion@kernel.org>
Cc: kbd@lists.linux.dev, Steffen Nurpmeso <steffen@sdaoden.eu>
Subject: Re: kbd 2.9.0: build error (under fakeroot(1) environment)
Message-ID: <20250910123724.s2uU6eVo@steffen%sdaoden.eu>
In-Reply-To: <aMFMHp57qTVOKSUv@example.org>
References: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
 <aMBGmTfQO-ukr9GP@example.org> <20250909211818.pSB8ayld@steffen%sdaoden.eu>
 <aMFMHp57qTVOKSUv@example.org>
Mail-Followup-To: Alexey Gladkov <legion@kernel.org>,
 kbd@lists.linux.dev, Steffen Nurpmeso <steffen@sdaoden.eu>
User-Agent: s-nail v14.9.25-708-g7c5b91430c
OpenPGP: id=EE19E1C1F2F7054F8D3954D8308964B51883A0DD;
 url=https://ftp.sdaoden.eu/steffen.asc; preference=signencrypt
BlahBlahBlah: Any stupid boy can crush a beetle. But all the professors in
 the world can make no bugs.
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>

Alexey Gladkov wrote in
 <aMFMHp57qTVOKSUv@example.org>:
 |On Tue, Sep 09, 2025 at 11:18:18PM +0200, Steffen Nurpmeso wrote:
 |> Alexey Gladkov wrote in
 |>  <aMBGmTfQO-ukr9GP@example.org>:
 |>|On Tue, Sep 09, 2025 at 03:45:33PM +0200, Steffen Nurpmeso wrote:
 |>|> My distribution (CRUX) updated to 2.9.0, and the build failed via
 |>|> 
 |>|>   cp: failed to preserve ownership for /tmp/.pkgmk/pkg/usr/share/kbd/ke\
 |>|>   ym\
 |>|>   aps/i386/qwertz/sr-latin.map.gz: Operation not supported
 |>|> 
 |>|> Thing is that this seems to only work for real root user, but that
 |>|> is not who is doing it, really.
 |>|
 |>|cp -a is used in the makefile. The -a means no dereference and preserve
 |>|links and other attributes. This should not be a problem if you have
 |>|the same user.
 |> 
 |> GNU coreutils 9.7 cp(1) is of a different opinion:
 |> 
 |>   $ touch xa
 |>   $ ln -s xa xb
 |>   $ cp -a xb xc
 |>   cp: failed to preserve ownership for xc: Operation not supported
 |
 |No. This is security settings on your system.
 |
 |On my laptop:
 |
 |$ touch xa
 |$ ln -s xa xb
 |$ cp -a xb xc

 |$ ls -la
 |total 8
 |drwxr-xr-x  2 legion legion 4096 Sep 10 11:30 .
 |drwxr-xr-x 15 legion legion 4096 Sep 10 11:30 ..
 |-rw-r--r--  1 legion legion    0 Sep 10 11:30 xa
 |lrwxrwxrwx  1 legion legion    2 Sep 10 11:30 xb -> xa
 |lrwxrwxrwx  1 legion legion    2 Sep 10 11:30 xc -> xa

 |$ cp --version | head -1
 |cp (GNU coreutils) 9.7

This is really strange; i have no "security setting", actually,
only the fs.protected_* sysctls are set.
I get the failure in the "sticky" /tmp/ as well as as myself in my
home directory.  Looking at coreutils cp.c the error comes from

      if (x->preserve_ownership)
        {
          if (lchownat (dst_dirfd, relname, p->st.st_uid, p->st.st_gid)
              != 0)
...
                  error (0, errno, _("failed to preserve ownership for %s"),
                         quoteaf (dst_name));

Here there is no lchownat(3/2), and if i do (copied from manual
and made runnable)

             #include <sys/types.h>
             #include <unistd.h>
             #include <pwd.h>
             #include <grp.h>
  #include <errno.h>
  #include <string.h>
  #include <stdio.h>
  int main(void){
             struct passwd *pwd;
             struct group  *grp;
             int x;

             pwd = getpwnam("steffen");
             grp = getgrnam("steffen");
             x = lchown("xb", pwd->pw_uid, grp->gr_gid);
             fprintf(stderr, "x=%d errno=%s\n", x, strerror(errno));
             return 0;
  }

i get

  #?148|kent:x$ fakeroot tcc -run t.c
  x=0 errno=Success
  #?0|kent:x$ tcc -run t.c
  x=0 errno=Success

wherever i try, and so it seems to me the GNU coreutils
lib/fchownat.c fallback implementation of lchownat() is bogus
thus??

  ...
 |>|You can try to change "cp -a" by "cp -dPR". Maybe this will help with
 |>|fakeroot.
 |> 
 |> Yes, it does.
 |
 |Good. Thanks!
 |
 |https://web.git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git/commi\
 |t/?id=db82eb6f86e6c0b8ac4260e88b88d66e1cd7c077

Ah, and the kernel.org "you are not a robot check" is totally
bogus.  If i go directly to

  https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git/commit/?id=db82eb6f86e6c0b8ac4260e88b88d66e1cd7c077

i get over it, but if i follow your link i get in an endless loop
that tries and restarts and tries and restarts.  Some lwn.net
article link i followed (on git and rust, led to still running
FreeBSD bikeshed "Re: Git haas gone wild (Rust), freebsd-update"
thread on freebsd-hackers@) always ends up as "Noes!" or
something.  Just in case ..  (Luckily with lynx(1) direct access
is possible without that script mess.)

So anyway the commit message of yours is not right ;), and, do you
know people of coreutils, or is this worth a bug report?

  ...

Ciao -- and thanks for the fast fix!

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
