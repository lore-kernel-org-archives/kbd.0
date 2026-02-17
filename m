Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E213D1DF271
	for <kbd@lists.linux.dev>; Tue, 17 Feb 2026 17:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=202.12.124.156
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771349134; cv=none; b=TcILy8qUMog+Y9sVLx7mzQC5wABHYAlg6vv//7y2LbDhBZW/CzNdPrGAgUdSoiA9w9S1q2dYhs+IGFuHJeXiWixRaoZy+wQD1sORJ0eTUmvF4E0Fz88V+Hf1Id/8YEicyayFiPZA4Og8L4n63wdVAP4XU7GFgfskFSJ+M0ZHJiQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771349134; c=relaxed/simple;
	bh=6fmIqBYvWsCEkuPmbOAXqYitnqIC8O3Fq7xSHq9FW5M=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=O8Cz5/vu8LuIw+VdLBye0vlTjPj6keIQHZli8rrc3BhI+vwDe0aIAQLWdbQpjCHBcY07tZaoRbHPDLaQ0NcMlg07Tr2EAcJEcMbShh1n/a0e4RBSUEfA5A2ApDWW/S62wJ/10BS6mVHZ2C6U5nj0BhEE4NZtPX7Xi8quLTlWgXk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=H8btb27I; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=VuNrCX1t; arc=none smtp.client-ip=202.12.124.156
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="H8btb27I";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="VuNrCX1t"
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 34E8C7A0575;
	Tue, 17 Feb 2026 12:25:32 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Tue, 17 Feb 2026 12:25:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1771349131; x=1771435531; bh=2Sgz/nNxAE
	pvs+uF+MVhuNjO+PYBHnxR2izR1gTNcxU=; b=H8btb27IQCbefazUI2nKEqT4N3
	lGH6k2Uj0QFWFIQCkr46xiTvUn2OjTo9YyRyhTh+zrcYbjDyWGT7GF57TCM5tbc1
	sjiAE0mCyJPVEx/nGP1wboxdEaEP2dU/cK5rIbYXle9xG45UPaFfIUGyC/Jak9kR
	KeEHnBGVesbKnoN8/2HlkqH/TvVqfmYlN0RnPdgFqW/1Lb+2hBJQF0d2LHSxnaD0
	QimjmLCjQLNiYnQyA3LVnZD+vuJddZjWgv9y4oe2Rf1ojmIlL1FDe2171w0sMxyw
	BporC7LXmecx42w5pgirINuoTo/RfPN4PF8ucLby9GYU/XcPhr12XqIQRXZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1771349131; x=1771435531; bh=2Sgz/nNxAEpvs+uF+MVhuNjO+PYBHnxR2iz
	R1gTNcxU=; b=VuNrCX1tzkb/isc/BYvTu2XfOFJBga3vuC41R+AT9PhYu2SrHFK
	wJp+eDSmlhGStNTLk/h3j6y5Y3BGMR4PNxPe7St/6T6CA7uFaGnW1oTXPq4mzP5/
	59GQXKYEkq/WIX6SJ5d2dNhyWXRQ+Mz11zcezSdVDP94k6L9YVwVIBd0E7HnxKhw
	MUQXEE6ilIGFs1gQoUaH2HwuvRBsTWX7BIwnaH+mwzPTVOgt2Y50TJz2i9edfesN
	WSRQXWzzCY1vAP1OgHmhwQtRjsLE/45BnGaXfLsEhjw2gNFOgLTLU06VlBgHkbYN
	2aPIfCCVoUDRgLGphY3Lr1tbx3EUegIBWbg==
X-ME-Sender: <xms:i6SUaQYWjpupCVMVB15yJodjlmMz-k8ga6UWS6PH9h6N09LIkblH7Q>
    <xme:i6SUaRZkZD1H4N_-4h7k6c6f4OwWofCl-fpT9dApyoEM7yTwq14ad59dwomEFcPkJ
    6FuBwemmQDS3gg812Yc3vJetbkPD4d-r6H1GX5NttztTujXajJlMg>
X-ME-Received: <xmr:i6SUaYlXO-L7qU93AY-zQCcj4IEsW4Ns14FwiChNqlkHCWQrHEUZAxA7JPvPBE8TtdnSQtr2qUMCc5t1NNBQqnbs4I4eJ6PItanYXMH0>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeefgedrtddtgddvvddtfeehucetufdoteggodetrf
    dotffvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfurfetoffkrfgpnffqhgenuceu
    rghilhhouhhtmecufedttdenucenucfjughrpeffhffvvefujgfkfhggtgesthdtredttd
    dtvdenucfhrhhomheppfhitgholhgrshcurfhithhrvgcuoehnihgtohesfhhluhignhhi
    tgdrnhgvtheqnecuggftrfgrthhtvghrnhepgfevvdfhfeeujeeggffgfefhleffieeiud
    dvheffudehudffkeekhfegfffhfeevnecuvehluhhsthgvrhfuihiivgeptdenucfrrghr
    rghmpehmrghilhhfrhhomhepnhhitghosehflhhugihnihgtrdhnvghtpdhnsggprhgtph
    htthhopedvpdhmohguvgepshhmthhpohhuthdprhgtphhtthhopehlvghgihhonheskhgv
    rhhnvghlrdhorhhgpdhrtghpthhtohepkhgsugeslhhishhtshdrlhhinhhugidruggvvh
X-ME-Proxy: <xmx:i6SUaVykD0zECVAtic4Tc72yxE38Oe08_GqwlbtnGod53dL9XD-MnA>
    <xmx:i6SUaeMg6qYHgQ3vs_awFCwWkOOqwl-FHp1Sv6dbAiSB1Jj5VWTpPg>
    <xmx:i6SUaRTeFzSaw2CnhD36ejI2kKe-2CaIIPeymI2tEiezto-h9RAkPA>
    <xmx:i6SUaUY5tI2HDnjezf8wySIpEsVzPKLbCsTUyLFDuuN-61uWiV_QUw>
    <xmx:i6SUaWPBFeAv262rfde-0rDnXYRCVk8_7LIcB-7E5krtxFFGk87Clnhe>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 17 Feb 2026 12:25:31 -0500 (EST)
Received: from xanadu (xanadu.lan [192.168.1.120])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id 783AA15357B5;
	Tue, 17 Feb 2026 12:25:30 -0500 (EST)
Date: Tue, 17 Feb 2026 12:25:30 -0500 (EST)
From: Nicolas Pitre <nico@fluxnic.net>
To: Alexey Gladkov <legion@kernel.org>
cc: kbd@lists.linux.dev
Subject: Re: [PATCH] Add Backtab keysym and update keymaps to use it for
 Shift+Tab
In-Reply-To: <aZRCwX6vnXJ-6lZP@example.org>
Message-ID: <13sqo994-748s-9p22-2qn4-pso861psn6p2@syhkavp.arg>
References: <5q7n9p87-603n-4qp7-0112-24r972s34nps@syhkavp.arg> <aZRCwX6vnXJ-6lZP@example.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 17 Feb 2026, Alexey Gladkov wrote:

> On Mon, Feb 16, 2026 at 10:23:46PM -0500, Nicolas Pitre wrote:
> > Add a new Backtab keysym (KT_FN index 30) that produces the standard
> > backtab escape sequence \e[Z. This replaces F246 which was unused.
> > 
> > Update all keymaps to use Backtab for Shift+Tab instead of Meta_Tab.
> > In most cases the Meta_Tab binding already existed for Alt+Tab; where
> > it was missing, it has been added.
> > 
> > This change affects keymaps across all architectures: i386, amiga,
> > atari, mac, sun, and pine.
> > 
> > Signed-off-by: Nicolas Pitre <npitre@baylibre.com>
> 
> Your patch not only does that, but also changes compose. Could you explain
> what those changes are and make them into a separate patch?

Hmmm... those are complete goofs. Not sure how that happened.
Let me repost.


Nicolas
