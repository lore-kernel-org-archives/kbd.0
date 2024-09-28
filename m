Received: from out-176.mta1.migadu.com (out-176.mta1.migadu.com [95.215.58.176])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464AC14F119
	for <kbd@lists.linux.dev>; Sat, 28 Sep 2024 09:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=95.215.58.176
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727516836; cv=none; b=Ofx6ZjdXIdj17zIhXx0tt5ePsA+XvebCp9uKCFisiSN3xTfhPXvLV6b0qnxXB9Px5AAzAUNIVdCeffRkDo9nwUW2rjotf8swHuFyhnvAYBkouB5g+O/55LjGEBYEX7DLqxDW51065VUvPOzBfOPm89bXf4bTZyPIvdO2eyd9MiA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727516836; c=relaxed/simple;
	bh=+tb6V0BwGAYfqkIif21VgVU2HVmu4YjoStU0Se8Djr0=;
	h=Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 References:In-Reply-To; b=bfnL8WgTuHFLXmyGUm51oQxAKMpzQjRcR0vtb08iAoa1rLLUp4wNXq3vpSUW9C5sPfMCX3vRwULkCM0vScRqD1m5ysdydIsTP9sYRTlwN4L8T5AhCpRc/aM3HMxyaM5T2ET+8AnECtdGocwGOiEX8sUdejE6BXWpOf6CIiqrpHI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net; spf=pass smtp.mailfrom=candrew.net; dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b=eS/chNE9; arc=none smtp.client-ip=95.215.58.176
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=candrew.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=candrew.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=candrew.net header.i=@candrew.net header.b="eS/chNE9"
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candrew.net; s=key1;
	t=1727516830;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fH8sDJzADBBwjBWsqVy/KyRVk52IHW7Dxn3lKw4JIQs=;
	b=eS/chNE9BjPkqTKJKHF0rNkIGderd+1YRWws9ugwq4F78SywRu/Zs1hIleAhinWPfB4u5W
	JHIYWEECvB6q+12efohhVUzxKtwjmejmdYKdMcL7KvL9QZFZP7MWCpL9IL6mNngo+feUVd
	bfhbrJV9+QC/CC+g/5BkKIgRw/9a6XYNYLNqQcTFD+3n8+WcyKTiPhTnqP7jReLgURFKFf
	xXKF+HUSYKi0mL9yucw+QV1Y43DjA2QTbJL047+FnNUn2pYaQjoy8cpo9kNBqgtHNkT9tW
	BTZ/DIp/oZ2KUv2s/gcm7EJgUke0RNwsmuXSBiC7+MdaI7TZ+6X2V1MNt573DA==
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Sep 2024 19:47:00 +1000
Message-Id: <D4HTLRD8WE0J.3F4NL63SH1IM1@candrew.net>
Cc: <kbd@lists.linux.dev>
Subject: Re: [PATCH v2] Update Colemak-DH keymaps with upstream changes
X-Report-Abuse: Please report any abuse attempt to abuse@migadu.com and include these headers.
From: "Callum Andrew" <contact@candrew.net>
To: "Alexey Gladkov" <legion@kernel.org>
References: <20240928012936.22351-1-contact@candrew.net>
 <ZvfCwyirwkfoQ4Nq@example.org>
In-Reply-To: <ZvfCwyirwkfoQ4Nq@example.org>
X-Migadu-Flow: FLOW_OUT

On Sat Sep 28, 2024 at 6:48 PM AEST, Alexey Gladkov wrote:
> Don't mix file modifications and file renaming.

Sorry about that, I'll submit a revised patch with just the keymap changes.

> This renaming looks useless to me. The "colemak" is already present in
> the path. You can always do that:
>
>   loadkeys colemak/mod-dh-ansi-us
>
> in the same way as
>
>   loadkeys qwerty/cz
>
> This is how keymaps search has been working for a very long time.
> Duplicating the architecture, keymaps family, and everything else (in mos=
t
> cases) but the language is bad practice.

Yeah, that does make more sense.

Regards,
Callum :)
