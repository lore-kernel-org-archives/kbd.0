Received: from sdaoden.eu (sdaoden.eu [217.144.132.164])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D982E8B74
	for <kbd@lists.linux.dev>; Mon, 22 Sep 2025 16:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=217.144.132.164
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1758558098; cv=none; b=D2DB/r6nm2Aou6EaFUSnK/ujx8AdzNnDTIZ6mas19vLaYn6L3u5Xm6ZbnbRbQugiBsf8QR0woWXLer1cMvksTnDszvqollKsgcO0DUijAdHKAXfNNL2pPB86CA+LAtjTRPo20vqipzqXd0LDbbXWZAfRG88sLnNjMleawi4SVi4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1758558098; c=relaxed/simple;
	bh=BQ+2Gop/e7EnixU9FhTVpqH1mYecZNPVmLCNndKaA4c=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References; b=icsEZlDr99iNo7bYsvxsm1HaNouXDRKwlhEKxNzNYLFCfqebVqDf0xAcv4G0lToUiHqL5tiRuOZyt0FADxlCNt41XdkeQWD29M0YgtHhyrzf1D6M/HemcM0pkdb7LKhe7gM9yPwlstdMgeHuKzTEcsBfPGSpX+/umegMHMaNNZY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu; spf=pass smtp.mailfrom=sdaoden.eu; dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b=LktckHO2; arc=none smtp.client-ip=217.144.132.164
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b="LktckHO2"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sdaoden.eu;
 s=citron; t=1758558087; x=1759224753; h=date:author:from:to:cc:subject:
  message-id:in-reply-to:references:mail-followup-to:openpgp:blahblahblah:
  author:from:subject:date:to:cc:resent-author:resent-date:resent-from:
  resent-sender:resent-to:resent-cc:resent-reply-to:resent-message-id:
  in-reply-to:references:mime-version:content-type:
  content-transfer-encoding:content-disposition:content-id:
  content-description:message-id:mail-followup-to:openpgp:blahblahblah;
 bh=0MsCwZitq9sBm5DHdM508LR/lYYGPDXVE0WZ+tfOYV4=;
 b=LktckHO2qp5nD35R9HFWAsi7CnNKads5CUJEw0fiZ3+Y0EGKzEb1MY9l/vfQV1Fjvl9xkgRI
  sm8/EvqDE4B9vuWvJjPTTbGTU2PKXEe7ExKTn5pYAx2gAogpIAxUedJjHWLMYs3W3ewe4Yrbog
  pv0079vRM/4mmi61SXlz0tg6aVumL9tOVDZ+mNA2fnbI4pK8uAjuhTuEkDCcVOVH2zhODa+f+w
  G/zF2eY2MZkfDl9K0n5ODK34sdBf1BrioWJbTKQsjI80YRpbOLrQ8YTnLsEoDiyq8KVBHeKWdM
  bfGwzpoPz/R7VMEtwUG7wbD9B+wqEPeOFYXTyWU9EP799Kxw==
Date: Mon, 22 Sep 2025 18:21:25 +0200
Author: Steffen Nurpmeso <steffen@sdaoden.eu>
From: Steffen Nurpmeso <steffen@sdaoden.eu>
To: Paul Eggert <eggert@cs.ucla.edu>
Cc: 79433-done@debbugs.gnu.org, kbd@lists.linux.dev,
 Alexey Gladkov <legion@kernel.org>, clint@debian.org,
 Steffen Nurpmeso <steffen@sdaoden.eu>
Subject: Re: bug#79433: kbd 2.9.0: build error (under fakeroot(1)
 environment)
Message-ID: <20250922162125.A4LThpqh@steffen%sdaoden.eu>
In-Reply-To: <0a091808-7434-4f87-b387-36ae93d1244c@cs.ucla.edu>
References: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
 <aMBGmTfQO-ukr9GP@example.org> <20250909211818.pSB8ayld@steffen%sdaoden.eu>
 <aMFMHp57qTVOKSUv@example.org> <20250910123724.s2uU6eVo@steffen%sdaoden.eu>
 <aM1z1wErMKbNTAZP@example.org> <20250920155713.HWrxAHSs@steffen%sdaoden.eu>
 <314bfbd3-e56a-4840-82fc-e3d2188e6654@cs.ucla.edu>
 <20250920204331.CK4daIut@steffen%sdaoden.eu>
 <0a091808-7434-4f87-b387-36ae93d1244c@cs.ucla.edu>
Mail-Followup-To: Paul Eggert <eggert@cs.ucla.edu>,
 79433-done@debbugs.gnu.org, kbd@lists.linux.dev,
 Alexey Gladkov <legion@kernel.org>, clint@debian.org,
 Steffen Nurpmeso <steffen@sdaoden.eu>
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
 <0a091808-7434-4f87-b387-36ae93d1244c@cs.ucla.edu>:
 |On 2025-09-20 13:43, Steffen Nurpmeso wrote:
 |>|Anyway, I'm looking into a Gnulib workaround for the fakeroot bug - and
 |>|it is a bug, in that fakeroot chown does not conform to POSIX here. That
 |>|should fix coreutils as well. It's not a bug in coreutils itself.
 |> 
 |> Thank you!
 |
 |I pushed what I hope is a workaround for the fakeroot bug into Gnulib, \
 |here:
 |
 |https://cgit.git.savannah.gnu.org/cgit/gnulib.git/commit/?id=162ce0b783b\
 |a837e5e690a5bde812341853e109b

That is great!  Yes.

 |https://cgit.git.savannah.gnu.org/cgit/gnulib.git/commit/?id=12171837a9f\
 |94971bb0c91de193543145ef68e65
 |
 |These patches also fix unlikely security races in OpenBSD.
 |
 |Fixes along these lines should appear in a future coreutils release. 
 |It's not clear whether this will be the next release (which is due 
 |shortly), but at least by the release after that.
 |
 |You should be able to test the fix now by doing something along these 
 |lines (but it may take a while):
 |
 |git clone https://git.savannah.gnu.org/git/coreutils.git
 |cd coreutils
 |./bootstrap
 |git checkout -b testbranch
 |git submodule foreach git pull origin master
 |git commit -m 'build: update gnulib submodule to latest' gnulib
 |./bootstrap --skip-po
 |./configure
 |make check
 |
 |Closing the coreutils bug report.
 |
 |PS. Any word on fixes for the actual bug here? The bug that's in 
 |fakeroot *ch(mod|own)* emulation?

I had Bcc'd him several times (maybe too often even), and now
place him in Cc.  I have heard nothing back until now; i think the
"if user owns, and chowns to root, and EPERM happens, updating
timestamp" would not be too fragile; it, however, is only
a guess whether it would succeed without fakeroot, so...

By the way, was this bug ever reported to OpenBSD?
I do not see anything alike in since 2013?
  https://marc.info/?l=openbsd-bug
I Bcc: bugs@openbsd.org and ensure it gets posted (somehow), maybe
just a miss that chown() does not update the file change time.

 --End of <0a091808-7434-4f87-b387-36ae93d1244c@cs.ucla.edu>

Thank you!

Ciao,

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
