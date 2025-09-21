Received: from mail.cs.ucla.edu (mail.cs.ucla.edu [131.179.128.66])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B51257452
	for <kbd@lists.linux.dev>; Sun, 21 Sep 2025 16:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=131.179.128.66
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1758473851; cv=none; b=dIdiHJavvJWYgmXKrD+2NUkfr/Rwa+v59Y1RwYxjN1BQWTZFfNOQzbnQd91GF60wLZKP0S98ljPO56zaY3OF1mushyRedCotGS2pbw4WURRfTWQkom2J4uxdssbQyFpvdlZBOugxMcve72gGYZSbOfvXFbRFgzvf8BukqlTixZM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1758473851; c=relaxed/simple;
	bh=P1+XV+7jjZYAOiGHcHpv4uHhgcu6t8/MFDR8jZn4Nnc=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:Cc:
	 In-Reply-To:Content-Type; b=Cr/va/jMJXc8zEba4bAoLchfthLDpEoyohVOAGg8D2ieyy8s9ES963Pz933I/zJEo0hLk6Tt2ZqVAfn6nsKhQbUezLNqxkDwtv9Id6U1UdgFsuCyZW6sLKTfpRUQd0K/Xu9UMSVWAU6kJ+aJlTTCflFkDEY3IbCFkggk829n+1Q=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.ucla.edu; spf=pass smtp.mailfrom=cs.ucla.edu; dkim=pass (2048-bit key) header.d=cs.ucla.edu header.i=@cs.ucla.edu header.b=SaMAGJhN; arc=none smtp.client-ip=131.179.128.66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.ucla.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.ucla.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.ucla.edu header.i=@cs.ucla.edu header.b="SaMAGJhN"
Received: from localhost (localhost [127.0.0.1])
	by mail.cs.ucla.edu (Postfix) with ESMTP id 20D193C2BEB9D;
	Sun, 21 Sep 2025 09:57:23 -0700 (PDT)
Received: from mail.cs.ucla.edu ([127.0.0.1])
 by localhost (mail.cs.ucla.edu [127.0.0.1]) (amavis, port 10032) with ESMTP
 id ZxfZwJ3hTrxa; Sun, 21 Sep 2025 09:57:23 -0700 (PDT)
Received: from localhost (localhost [127.0.0.1])
	by mail.cs.ucla.edu (Postfix) with ESMTP id EC8853C2E8B67;
	Sun, 21 Sep 2025 09:57:22 -0700 (PDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.cs.ucla.edu EC8853C2E8B67
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.ucla.edu;
	s=9D0B346E-2AEB-11ED-9476-E14B719DCE6C; t=1758473843;
	bh=576R2yzNRVwkBTWtN0Nx60YesgQ93CN3isBE2s3LgBw=;
	h=Message-ID:Date:MIME-Version:To:From;
	b=SaMAGJhN1SRGTXxFMxbvYkLQOkextroDIabDOngLzgbEAe8zRxxVVBAxKJb+M94sQ
	 70y2aP+D+xSRp+9HaJtwYjx0PuGTt1q4Gm8+Q7sOWlBHLDHA+/YTr55CojyXXSUGLM
	 26XPnWsodol68dLEhyVX+7JF1duEKFnoW9819kbMCgbhW7W0iwElihH0L7zxIbCxTC
	 KrGysjqPkNoZ07azzMnudQBwW8tZLaFDzs+w388macioU46Wv9HSOU5GoFqB2SLnSK
	 JJjTf36tuP+AgyWhuBk2hbsUr2/sz2omqLJZVouZyfecINP5lYpju9H8leFw6hu7My
	 BBWe7DygORXMQ==
X-Virus-Scanned: amavis at mail.cs.ucla.edu
Received: from mail.cs.ucla.edu ([127.0.0.1])
 by localhost (mail.cs.ucla.edu [127.0.0.1]) (amavis, port 10026) with ESMTP
 id xBDMnWW41o-v; Sun, 21 Sep 2025 09:57:22 -0700 (PDT)
Received: from penguin.cs.ucla.edu (47-154-17-226.fdr01.snmn.ca.ip.frontiernet.net [47.154.17.226])
	by mail.cs.ucla.edu (Postfix) with ESMTPSA id CA0F93C2BEB9D;
	Sun, 21 Sep 2025 09:57:22 -0700 (PDT)
Message-ID: <0a091808-7434-4f87-b387-36ae93d1244c@cs.ucla.edu>
Date: Sun, 21 Sep 2025 09:57:22 -0700
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: bug#79433: kbd 2.9.0: build error (under fakeroot(1) environment)
To: Steffen Nurpmeso <steffen@sdaoden.eu>
References: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
 <aMBGmTfQO-ukr9GP@example.org> <20250909211818.pSB8ayld@steffen%sdaoden.eu>
 <aMFMHp57qTVOKSUv@example.org> <20250910123724.s2uU6eVo@steffen%sdaoden.eu>
 <aM1z1wErMKbNTAZP@example.org> <20250920155713.HWrxAHSs@steffen%sdaoden.eu>
 <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>
 <20250920204331.CK4daIut@steffen%sdaoden.eu>
Content-Language: en-US
From: Paul Eggert <eggert@cs.ucla.edu>
Organization: UCLA Computer Science Department
Cc: 79433-done@debbugs.gnu.org, kbd@lists.linux.dev,
 Alexey Gladkov <legion@kernel.org>
In-Reply-To: <20250920204331.CK4daIut@steffen%sdaoden.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2025-09-20 13:43, Steffen Nurpmeso wrote:
>   |Anyway, I'm looking into a Gnulib workaround for the fakeroot bug - and
>   |it is a bug, in that fakeroot chown does not conform to POSIX here. That
>   |should fix coreutils as well. It's not a bug in coreutils itself.
> 
> Thank you!

I pushed what I hope is a workaround for the fakeroot bug into Gnulib, here:

https://cgit.git.savannah.gnu.org/cgit/gnulib.git/commit/?id=162ce0b783ba837e5e690a5bde812341853e109b
https://cgit.git.savannah.gnu.org/cgit/gnulib.git/commit/?id=12171837a9f94971bb0c91de193543145ef68e65

These patches also fix unlikely security races in OpenBSD.

Fixes along these lines should appear in a future coreutils release. 
It's not clear whether this will be the next release (which is due 
shortly), but at least by the release after that.

You should be able to test the fix now by doing something along these 
lines (but it may take a while):

git clone https://git.savannah.gnu.org/git/coreutils.git
cd coreutils
./bootstrap
git checkout -b testbranch
git submodule foreach git pull origin master
git commit -m 'build: update gnulib submodule to latest' gnulib
./bootstrap --skip-po
./configure
make check

Closing the coreutils bug report.

PS. Any word on fixes for the actual bug here? The bug that's in 
fakeroot *ch(mod|own)* emulation?
