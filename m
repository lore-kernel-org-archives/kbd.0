Received: from sdaoden.eu (sdaoden.eu [217.144.132.164])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD44B322546
	for <kbd@lists.linux.dev>; Tue,  9 Sep 2025 13:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=217.144.132.164
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1757426142; cv=none; b=CP/fxsdibRwbrl4cnA7HtHM0YAuK42bxQppyEgcNYHx0RkkevY6KH+xIs2vKm6qPKUkPLflxEnaKy0QPQZtMsceNx6Df2nBKxmoF4oKANY7TuQghN+UisYZUW/OyDQ3danG4mV2iuAtsRe9G61A2BdoPQkODR1G4gurAaLLwPH8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1757426142; c=relaxed/simple;
	bh=iQN3ssV9OpzZ6R+XS+bdlcxetq3zkWAa7UAlh5QE3T4=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type; b=ZDUns/RdaviAYVnBuV3bkJkep/UfGlxkUX9MvLSqxHzjvniyfJU2ukBDKqSdzpU/kzchAYvdphd0fdOstXTPjqJn6IcFpVheMjU6bZhfy4u7KPzkdbp+3YpqZaxI+7ac+IJFMgSbweFDvuyUbMjBLPURxpCrtTFFv91jl3/aHL8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu; spf=pass smtp.mailfrom=sdaoden.eu; dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b=K6hegnhS; arc=none smtp.client-ip=217.144.132.164
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b="K6hegnhS"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sdaoden.eu;
 s=citron; t=1757425535; x=1758092201; h=date:author:from:to:cc:subject:
  message-id:mail-followup-to:openpgp:blahblahblah:mime-version:
  content-type:content-transfer-encoding:author:from:subject:date:to:cc:
  resent-author:resent-date:resent-from:resent-sender:resent-to:resent-cc:
  resent-reply-to:resent-message-id:in-reply-to:references:mime-version:
  content-type:content-transfer-encoding:content-disposition:content-id:
  content-description:message-id:mail-followup-to:openpgp:blahblahblah;
 bh=7CbY79cXpLaTMutscT24g6Tqr9xosn7fO4wHperOgx0=;
 b=K6hegnhSwsdQO9BA8QXZCpSyUBxK6ZfiyCuKaPKW5nSDeZ5RIXuP812THByyvhRstaniIxz1
  /Zp1+aTfWndQGoapem1LininTzPR6nD62o5LEtfc3jmIKCGUg6d6VEo5RUg+mehW8Gs7TmZvMh
  NJL45nYOcKclZHUIDey7oIOzKM34UqFYxOaQNPrUI3qM4T6FZVyKzXRODKN4FkDz3m8uwR+XjE
  UhJzU+QiKZvgKypz63gu7U4x9Z346G0+KrXDKamPVy/ScpFsTFHqi665R3JVAjh6fBIiE80sV1
  41n26ajujBTPNUCHa8Y702r2F58rH9OrG/5bEwyTP9NmXWyQ==
Date: Tue, 09 Sep 2025 15:45:33 +0200
Author: Steffen Nurpmeso <steffen@sdaoden.eu>
From: Steffen Nurpmeso <steffen@sdaoden.eu>
To: kbd@lists.linux.dev
Cc: Steffen Nurpmeso <steffen@sdaoden.eu>
Subject: kbd 2.9.0: build error (under fakeroot(1) environment)
Message-ID: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
Mail-Followup-To: kbd@lists.linux.dev,
 Steffen Nurpmeso <steffen@sdaoden.eu>
User-Agent: s-nail v14.9.25-706-g6d4f152ba4-dirty
OpenPGP: id=EE19E1C1F2F7054F8D3954D8308964B51883A0DD;
 url=https://ftp.sdaoden.eu/steffen.asc; preference=signencrypt
BlahBlahBlah: Any stupid boy can crush a beetle. But all the professors in
 the world can make no bugs.
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello.

My distribution (CRUX) updated to 2.9.0, and the build failed via

  cp: failed to preserve ownership for /tmp/.pkgmk/pkg/usr/share/kbd/keymap=
s/i386/qwertz/sr-latin.map.gz: Operation not supported

Thing is that this seems to only work for real root user, but that
is not who is doing it, really.  Problem is also that the build
system uses "set -e", and cp(1) will exit error no matter what
(-f etc) after the above.

=46rom my superficial BSD-style-simple-filesystem-usage point of
view symbolic links have no attributes to preserve, but that
sounds dick.  Maybe it is a GNU coreutils cp(1) "exaggeration" to
say and fail for the above for a symbolic link, as it seems to be
only about ownership, not whatever attribute or security context,
however, still.

In data/Makefile.* a lot of work is done after these "cp -a"s,
i wonder why beyond $(IGNORE_KEYMAPS) anything that is a symbolic
link is not "simply" $(LN_S)d after $(DESTDIR) has been populated,
as it is cd(1) entered for work anyway?  Ie, some kind of
$(SYMLINK_KEYMAPS) or something.

Thank you!!
And Ciao! from Germany,

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
