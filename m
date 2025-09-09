Received: from sdaoden.eu (sdaoden.eu [217.144.132.164])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903D0247281
	for <kbd@lists.linux.dev>; Tue,  9 Sep 2025 21:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=217.144.132.164
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1757452707; cv=none; b=LwNUtLdGPvO0fAQlM8lJyc9GmsgpgMoXmv1pEL3id+EYsEpMNiG4LiK0RJNwMKdKaSq9aZse8p0kOL/eocD6BWUJ9QTxnowwXMSMjBGBMZ8yrTKjYccDERnznJ01NyBjFKgZ6vmVi/46wYtwufE5AVdEnEWTr1Ss3zE25SkTePM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1757452707; c=relaxed/simple;
	bh=x/b29oFccFJJNXqoxCL2CxRxQviHLZsIIps6F2af9Bk=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References; b=T+BrXYn0nHuo1qJeZ433gXv0yVTFT1tn6i81krd6AnR3Y53kDVLAicrdlmgiRlY0fqeLFH9YZZHDbOlCXvb+SAD6febgNWh91CINKnU3YDDwF5PWH9abB8E3tB2ertW4Vn926ZZUGWG4YwZWjj74My9hDa1eyyPL3kunJX6ClnY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu; spf=pass smtp.mailfrom=sdaoden.eu; dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b=SnIHpi6j; arc=none smtp.client-ip=217.144.132.164
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sdaoden.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sdaoden.eu header.i=@sdaoden.eu header.b="SnIHpi6j"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sdaoden.eu;
 s=citron; t=1757452699; x=1758119365; h=date:author:from:to:cc:subject:
  message-id:in-reply-to:references:mail-followup-to:openpgp:blahblahblah:
  author:from:subject:date:to:cc:resent-author:resent-date:resent-from:
  resent-sender:resent-to:resent-cc:resent-reply-to:resent-message-id:
  in-reply-to:references:mime-version:content-type:
  content-transfer-encoding:content-disposition:content-id:
  content-description:message-id:mail-followup-to:openpgp:blahblahblah;
 bh=/3R4rf0TavLgdlfOjT8PP+PYnDPr6EANgCTORp0WFAQ=;
 b=SnIHpi6jqvZegaIs5OHlWj7u84qkvj20i0F1iKMa5d3EcnodCBoSf6FHakMaCdh8qiNLRyx0
  L63JeJE1o4K8hL1bV0DXbhTM5/5Su1sTwisxtVF9bzTFP6wnatFy3eln476wJIJJqEFyMzeoe3
  SaSZKvkUTYTPRI4SAND013G6TFJyKPuEJQ5tgLjjXMMAzIrEJh0KkZ7saeE+JE/PP50DvTSHTd
  N9pIVeP6mB6QX62BLoFvI/QlltHnCJCRaElRmBAm4lGmJnkH6GHDCyizEp4v3WwKO5dmsSZ6NE
  Cn6GkjYpPqbJAA3n5MR3eeIyo+iZYGnqS5LbSK7uP01w2FKw==
Date: Tue, 09 Sep 2025 23:18:18 +0200
Author: Steffen Nurpmeso <steffen@sdaoden.eu>
From: Steffen Nurpmeso <steffen@sdaoden.eu>
To: Alexey Gladkov <legion@kernel.org>
Cc: kbd@lists.linux.dev, Steffen Nurpmeso <steffen@sdaoden.eu>
Subject: Re: kbd 2.9.0: build error (under fakeroot(1) environment)
Message-ID: <20250909211818.pSB8ayld@steffen%sdaoden.eu>
In-Reply-To: <aMBGmTfQO-ukr9GP@example.org>
References: <20250909134533._bzZjw_N@steffen%sdaoden.eu>
 <aMBGmTfQO-ukr9GP@example.org>
Mail-Followup-To: Alexey Gladkov <legion@kernel.org>,
 kbd@lists.linux.dev, Steffen Nurpmeso <steffen@sdaoden.eu>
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

Hello.

Alexey Gladkov wrote in
 <aMBGmTfQO-ukr9GP@example.org>:
 |On Tue, Sep 09, 2025 at 03:45:33PM +0200, Steffen Nurpmeso wrote:
 |> My distribution (CRUX) updated to 2.9.0, and the build failed via
 |> 
 |>   cp: failed to preserve ownership for /tmp/.pkgmk/pkg/usr/share/kbd/keym\
 |>   aps/i386/qwertz/sr-latin.map.gz: Operation not supported
 |> 
 |> Thing is that this seems to only work for real root user, but that
 |> is not who is doing it, really.
 |
 |cp -a is used in the makefile. The -a means no dereference and preserve
 |links and other attributes. This should not be a problem if you have
 |the same user.

GNU coreutils 9.7 cp(1) is of a different opinion:

  $ touch xa
  $ ln -s xa xb
  $ cp -a xb xc
  cp: failed to preserve ownership for xc: Operation not supported

 |> Problem is also that the build system uses "set -e", and cp(1) will exit
 |> error no matter what (-f etc) after the above.
 |> 
 |> From my superficial BSD-style-simple-filesystem-usage point of
 |> view symbolic links have no attributes to preserve, but that
 |> sounds dick.  Maybe it is a GNU coreutils cp(1) "exaggeration" to
 |> say and fail for the above for a symbolic link, as it seems to be
 |> only about ownership, not whatever attribute or security context,
 |> however, still.
 |
 |You can try to change "cp -a" by "cp -dPR". Maybe this will help with
 |fakeroot.

Yes, it does.
The CRUX team said (especially first note, yet they not have
committed that yet) [1]

  16:38 <farkuhar> Regarding stenur's failed build of kbd 2.9.0
  (presumably using fakeroot rather than building as the real
  root), it should be enough to insert this line just before
  `make`: sed -i "s/cp -ar/cp -r/; s/cp -a/cp /" data/Makefile

  16:49 <farkuhar> cp(1) is notable for its brevity, saying little
  about what the default action regarding symlinks will be, in the
  absence of an explicit flag like --no-dereference. In my tests,
  however, dropping the -a flag had no ill effects, and the
  resulting package kbd#2.9.0-1.pkg.tar.gz had the expected
  footprint.

  20:36 <farkuhar> cp(1p) goes into much more detail, but even the
  POSIX programmer's manual offers less than definitive guidance
  about what should be done for symbolic links. "If the -R option
  was specified ... [and] none of the options -H, -L, nor -P were
  specified, it is unspecified which of -H, -L, or -P will be used
  as a default."

  20:40 <farkuhar> Notably absent in the POSIX programmer's
  man-page is any indication that cp should behave differently
  depending on $UID. So there should be no need to safeguard the
  sed command on kbd-2.9.0/data/Makefile behind a test of $UID
  = 0, the resulting package will have the correct footprint
  regardless of whether fakeroot or real root was used for the
  build. 

    [1] https://libera.catirclogs.org/crux/2025-09-06#

 |> In data/Makefile.* a lot of work is done after these "cp -a"s,
 |> i wonder why beyond $(IGNORE_KEYMAPS) anything that is a symbolic
 |> link is not "simply" $(LN_S)d after $(DESTDIR) has been populated,
 |> as it is cd(1) entered for work anyway?  Ie, some kind of
 |> $(SYMLINK_KEYMAPS) or something.
 |
 |I didn't understand your point.
 |
 |Among the keymaps, there are symlinks to change the keymap name.
 |Previously, when compressing keymaps, symlinks were dereferenced and
 |a copy of the keymap appeared instead of the symlink.

Understandable you want to save that redundancy.

 |I don't want to create symlinks in Makefile at the time of install. This
 |is really hard to maintain.

I understand.
cp -dPr works here, the -p of tar(1) is not with busybox for
example, so

  (cd test; tar -cf - .) | (mkdir t2; cd t2; tar -xf -)

is not portable, and otherwise a more expensive find(1) iteration
is all that comes to my mind immediately.  But since cp -dPr
works, it seems overkill.

 --End of <aMBGmTfQO-ukr9GP@example.org>

Ciao!

--steffen
|
|Der Kragenbaer,                The moon bear,
|der holt sich munter           he cheerfully and one by one
|einen nach dem anderen runter  wa.ks himself off
|(By Robert Gernhardt)
