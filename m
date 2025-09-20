Received: from mail.cs.ucla.edu (mail.cs.ucla.edu [131.179.128.66])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50C62FF151
	for <kbd@lists.linux.dev>; Sat, 20 Sep 2025 16:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=131.179.128.66
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1758385703; cv=none; b=EwCV2JbSdk0587ouLWWGWmEb/TY4LxHYMNmn9KT73rRipZ0UWkNzCdwoKzM+rbpMOaCa6TcTLf987bmUYsT43DdaLgoZSi6DMTy651u8YrtBUKMKr6g/hEzlL8a2V5+KiL7GefupV1dKyEJai+VNEXbk1Lbu9L11kUCbPUyNAIA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1758385703; c=relaxed/simple;
	bh=b2nw7Z23wZ5a0KZNJbYykPQYnD2Uxk4Vmx2MJ0Qzz8Q=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=jmvYmKK/uouBsdCJsxcUPuYoKM0Tvqh5fHZmXgsL0KHScHXj4iZAAxJX4shYMjzI54DKof+AwoTn07TqDDCR+kpJ04Fw8o8Tc9jOM1XTvdne7P1ALbFxG0U4mGAL3krEmMU9R4X+Rhz3saCRCXbYaUOhCWIVX0oSFDGgRN8QKaU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.ucla.edu; spf=pass smtp.mailfrom=cs.ucla.edu; dkim=pass (2048-bit key) header.d=cs.ucla.edu header.i=@cs.ucla.edu header.b=Zfw/NLrv; arc=none smtp.client-ip=131.179.128.66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.ucla.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.ucla.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.ucla.edu header.i=@cs.ucla.edu header.b="Zfw/NLrv"
Received: from localhost (localhost [127.0.0.1])
	by mail.cs.ucla.edu (Postfix) with ESMTP id 3526E3C3068C2;
	Sat, 20 Sep 2025 09:23:00 -0700 (PDT)
Received: from mail.cs.ucla.edu ([127.0.0.1])
 by localhost (mail.cs.ucla.edu [127.0.0.1]) (amavis, port 10032) with ESMTP
 id DtS2s3Szmoak; Sat, 20 Sep 2025 09:23:00 -0700 (PDT)
Received: from localhost (localhost [127.0.0.1])
	by mail.cs.ucla.edu (Postfix) with ESMTP id 07D7F3C30693D;
	Sat, 20 Sep 2025 09:23:00 -0700 (PDT)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.cs.ucla.edu 07D7F3C30693D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.ucla.edu;
	s=9D0B346E-2AEB-11ED-9476-E14B719DCE6C; t=1758385380;
	bh=I8gixP+yFpnz7yE4xUfHirn3gEeC7zOOC7L6Oeyj4ig=;
	h=Message-ID:Date:MIME-Version:To:From;
	b=Zfw/NLrvMjA1QD23SsIcK9qkb1jrvE9I6/797tKr3sNpwomzyhQhDZWfM1fMsZUFl
	 mGDR4uEHdX33S5poO3eT5CtPmF1XqGN5T8FR5EGId8So9qqpp7XCVN6Q6MOXaVfwKb
	 FxD6Db5jIg2ip7vwvYhjZrVZaa2bZrlyAa1ZplTX3DB8kyPJnUPGpi0mxQyXUGlNmb
	 S0jAr//9dN++xDp+sDl9CRZjJMaZlVe7tn0BDfYPGJpHfadWiAG7bNS1HW79HrmE2u
	 I53OOqxK0afTYHFUzIA0aV2AKrEzaRetviZ9Q+SnrETuO0fxgiFgv2HHKy8L2dl1VK
	 iVQh/Tfzb+fZg==
X-Virus-Scanned: amavis at mail.cs.ucla.edu
Received: from mail.cs.ucla.edu ([127.0.0.1])
 by localhost (mail.cs.ucla.edu [127.0.0.1]) (amavis, port 10026) with ESMTP
 id B3SWAvXfn1_7; Sat, 20 Sep 2025 09:22:59 -0700 (PDT)
Received: from penguin.cs.ucla.edu (47-154-17-226.fdr01.snmn.ca.ip.frontiernet.net [47.154.17.226])
	by mail.cs.ucla.edu (Postfix) with ESMTPSA id D4B3E3C3068C2;
	Sat, 20 Sep 2025 09:22:59 -0700 (PDT)
Message-ID: <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>
Date: Sat, 20 Sep 2025 09:22:58 -0700
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: bug#79433: kbd 2.9.0: build error (under fakeroot(1) environment)
To: Alexey Gladkov <legion@kernel.org>, kbd@lists.linux.dev,
 79433@debbugs.gnu.org, Steffen Nurpmeso <steffen@sdaoden.eu>
References: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
 <aMBGmTfQO-ukr9GP@example.org> <20250909211818.pSB8ayld@steffen%sdaoden.eu>
 <aMFMHp57qTVOKSUv@example.org> <20250910123724.s2uU6eVo@steffen%sdaoden.eu>
 <aM1z1wErMKbNTAZP@example.org> <20250920155713.HWrxAHSs@steffen%sdaoden.eu>
Content-Language: en-US
From: Paul Eggert <eggert@cs.ucla.edu>
Organization: UCLA Computer Science Department
In-Reply-To: <20250920155713.HWrxAHSs@steffen%sdaoden.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2025-09-20 08:57, Steffen Nurpmeso wrote:
> - Given it seems i have problems with Paul Eggert, for example

That wording could be interpreted differently from what you intended. :-)

Anyway, I'm looking into a Gnulib workaround for the fakeroot bug - and 
it is a bug, in that fakeroot chown does not conform to POSIX here. That 
should fix coreutils as well. It's not a bug in coreutils itself.
