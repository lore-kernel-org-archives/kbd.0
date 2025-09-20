Received: from sdaoden.eu (sdaoden.eu [217.144.132.164])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D864D2C2343
	for <kbd@lists.linux.dev>; Sat, 20 Sep 2025 20:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=217.144.132.164
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1758401019; cv=none; b=ryBnIT2CGvPjO8GWHJX/84ePl5hLeFn2rRHZKfy0u/FaU/sdesluJRW6Eh6fsBAkuquBb0BlQIdvcPbYa7L+motN+FyD8m8jE2jlm0nUoSiDnZ5d4Fviy9Kj6F5wo1ocZ+9yPfNnVBgb8KuggOT/89TQ1TrjFOINHhf6T1I7xnE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1758401019; c=relaxed/simple;
	bh=9G8q9svLHQ3wFlbOul+oer9wnxOmvuaxdF4A0ukrrDU=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References; b=PERHOekbiT7T83I167RsEwWTq18D3X9EuKUEwaXhwcv/B+oZJAxHOkRh4cUHpWo6Nd9ea5JsZDONAePyCEox42Iv5WblmMkABhpg4Vhzk2rqFDLJ4VG4/+vQOIWJJJpfFd03N6WI4+EO+vnvHX2mo+NAhL4fW65iVjIoPTEw9LQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu; spf=pass smtp.mailfrom=sdaoden.eu; dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b=mcowWEZF; arc=none smtp.client-ip=217.144.132.164
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b="mcowWEZF"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sdaoden.eu;
 s=citron; t=1758401012; x=1759067678; h=date:author:from:to:cc:subject:
  message-id:in-reply-to:references:mail-followup-to:openpgp:blahblahblah:
  author:from:subject:date:to:cc:resent-author:resent-date:resent-from:
  resent-sender:resent-to:resent-cc:resent-reply-to:resent-message-id:
  in-reply-to:references:mime-version:content-type:
  content-transfer-encoding:content-disposition:content-id:
  content-description:message-id:mail-followup-to:openpgp:blahblahblah;
 bh=f93NaUaUzTKOpgjJS/1V2G/IPJ3Z76xLzPxLLhGg5pU=;
 b=mcowWEZFBdMm7w5UJrrkI8MrOD52wx2R7XvdrN9pSVD1gmrzTPAtQld88QccAD6MhlLHBsP0
  JJ7VBiWCudRF6iDIUmCio59Ruc82B2jUrNBHsy4h6atVEP5e/Udqx7kMLkQcg8gitijd7sNerM
  S4RYRH1QAsuSIR1Vf5qEhS4hUkFn8W1fdBsPRSqcSihukRZ4kZh4J+CPkfYBvZD8NMQlAtn26V
  nbxu9pxlZgU2wnYhQAZhUsIYXs1h5e9PiJbDRVhIs/yJ80lHYkihkvVUJalh7JaCDigc/mh0EW
  TP/hSdU5FO47xvN7lMkpqJtgJruhiovsyHkdSSGWSRfok2GA==
Date: Sat, 20 Sep 2025 22:43:31 +0200
Author: Steffen Nurpmeso <steffen@sdaoden.eu>
From: Steffen Nurpmeso <steffen@sdaoden.eu>
To: Paul Eggert <eggert@cs.ucla.edu>
Cc: Alexey Gladkov <legion@kernel.org>, kbd@lists.linux.dev,
 79433@debbugs.gnu.org, Steffen Nurpmeso <steffen@sdaoden.eu>
Subject: Re: bug#79433: kbd 2.9.0: build error (under fakeroot(1)
 environment)
Message-ID: <20250920204331.CK4daIut@steffen%sdaoden.eu>
In-Reply-To: <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>
References: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
 <aMBGmTfQO-ukr9GP@example.org> <20250909211818.pSB8ayld@steffen%sdaoden.eu>
 <aMFMHp57qTVOKSUv@example.org> <20250910123724.s2uU6eVo@steffen%sdaoden.eu>
 <aM1z1wErMKbNTAZP@example.org> <20250920155713.HWrxAHSs@steffen%sdaoden.eu>
 <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>
Mail-Followup-To: Paul Eggert <eggert@cs.ucla.edu>,
 Alexey Gladkov <legion@kernel.org>, kbd@lists.linux.dev,
 79433@debbugs.gnu.org, Steffen Nurpmeso <steffen@sdaoden.eu>
User-Agent: s-nail v14.9.25-712-gc20034e134-dirty
OpenPGP: id=EE19E1C1F2F7054F8D3954D8308964B51883A0DD;
 url=https://ftp.sdaoden.eu/steffen.asc; preference=signencrypt
BlahBlahBlah: Any stupid boy can crush a beetle. But all the professors in
 the world can make no bugs.
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>

Paul Eggert wrote in
 <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>:
 |On 2025-09-20 08:57, Steffen Nurpmeso wrote:
 |> - Given it seems i have problems with Paul Eggert, for example
 |
 |That wording could be interpreted differently from what you intended. :-)

I thus better come to the conclusion that i do not have a problem
with Paul Eggert.

 |Anyway, I'm looking into a Gnulib workaround for the fakeroot bug - and 
 |it is a bug, in that fakeroot chown does not conform to POSIX here. That 
 |should fix coreutils as well. It's not a bug in coreutils itself.

Thank you!

 --End of <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>

And a nice Sunday i wish everybody, if at all possible,
Ciao from Germany,

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
