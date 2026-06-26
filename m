Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A773385539
	for <kbd@lists.linux.dev>; Fri, 26 Jun 2026 02:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=202.12.124.145
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782441408; cv=none; b=NZvBNv/vtJ8LzZnlg7Uj8WJwrD8ikpYTlTR5+BOFGAcagGw41QE4ONU0pqRFePmbwnzWj+7tJhnpMIGN2rA6yWFKo8INYJ+dfVPNHR/V7B2HdfN92b7IkdBDs8TlI3oThmQlczDQ1g/DZfrJ7BN9lvLTP4CaLS4SO0umEmUd3OQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782441408; c=relaxed/simple;
	bh=rMyBsmZDbqLfvbUzzNzqQoCJlsOEPwvk11kmaGyDEFI=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=jv8cu/HOFjekcjGepOFPUM+kT82/MlZvLfskxkewlHn6amF5j9CflO/OfhLMwP1UQfy2QALeiH5Js2TDEI9AXgT9XrhyMueAURQfFwogaDTGpdHlZaCwFbh7DSe1YxIpUCJmodU+zygmCfVe8sS7i4NHOo4hRO6WZn+i1BPc90Y=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=GFwISXvP; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=Aew4cHRW; arc=none smtp.client-ip=202.12.124.145
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="GFwISXvP";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="Aew4cHRW"
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 43B4F1D0006B;
	Thu, 25 Jun 2026 22:36:41 -0400 (EDT)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Thu, 25 Jun 2026 22:36:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1782441401; x=1782527801; bh=+jhklPD2/C
	Ld3dKztNQKVJMPUJR2apgQtWS/T2XjM0c=; b=GFwISXvPLbDnBbB7aFcybw4r1z
	uI5lltk+wtaO/lCRM9xY/GlZuXmSPA+cj+HJHp6cJgDEGFvQ0HZmDx9K2cqdS9bN
	7yHZFHkKvKIEIoPkrU8fJCJmF5V5t4FkJw39RiqdijCL7vkMKKVCHZZaQbLqeHkw
	qFP7GmWyxfuFd1qRPt4Nff5PpRIckigjoS+GK7TGIm7VHSb9Th5oXERocV06K+3Y
	7wNCtmhN97iiwuTQR0UTxmWvOW5x6fzwkDF4U1Qv1ze/onLKfQTJLey+6FR3wqns
	VD76e/4yF6b3jmBVpVqBtO0iBdnDCnRmH1IF0vuVMXljhBQOQ31T/XePxMqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1782441401; x=1782527801; bh=+jhklPD2/CLd3dKztNQKVJMPUJR2apgQtWS
	/T2XjM0c=; b=Aew4cHRW6Mi0LzhCWmVU9aHcUIu9Wi1gavWR21PfGQHFshBFKDk
	VkEmbu7ylUDaowyONDKbXcjYT+DiLz2fGf3C6H057yO6FjQKjdf5q2COQIOpvyje
	lYa+kINt9JJVmW+uz5AttysSG1yjm2omFVrpSc28ABf0+g0N0jwE1nXUPytGnF36
	TYwdmPvN8r15U6GD+dWHJ+U0m3MtwOjoEfNpfbgsmDw9chBdE3/JoXqTyYAOJ8EX
	z8pySeR3nSV8m1rsGGSx/yjtr2T4IT/xt0Yw6dxx3+PlHTd7Q/PYVNpxiszwmNbD
	fdrILfm7UKFOPq8Of6FXaXcuI/Olilt4fug==
X-ME-Sender: <xms:uOU9aqXm4bBzDTX2NknYCWljx62gOPgRfqPqDz8EHTJrtmguyqnrJA>
    <xme:uOU9atkysl7vcHbtfqIwFmo22y5IIXTzZAV9b3Ezboq2XWnipobV_1NW1_afCTHPE
    9LaaIaFuctec7L5MDSq_MtlgCV_9cJJRqhsHUU-faSkiKgNxl2dlew>
X-ME-Received: <xmr:uOU9ajaqhOelbg1MqCl-evKa4p5OZqmywbBh4IUhAyys8-uptawvlAiV0uVBmjHMvy94Gz19WQDrgBS8W2DDnuR0TPIcf6hpJuw2numndowxbjs>
X-ME-Proxy-Cause: dmFkZTGN2mdHHRl5NwJxDnWIgQJkG09fSIksFTJWDsbhD5MMw8UEV3TpHeHPLepCMFzvq2
    dDBdju7yrG5BA6oas38iufPtBFjB92O+O20QqvAWPPM+Hr0I/shcSirzHUCbqKIVVdseOs
    FOhKxIE5EvmSLDJV3+e3ymD+I7hJZswxPSiGM1K5vhqtSxr86QoweVvQCIVYV5XX3a7Gpk
    6UW1Xh94GxYngMAt6cR1Ui9txswNkrj71b0gWwbKvCPlL8ohW9DaZG0ehn4eVoSEP0Jaan
    QaWuZyhcL59/zYNnHrdpNPofi5t346tINIrwCUBC6A6CIRVdX9p/leQyWLMPoXwo7f+Vq7
    a/q+J1qa7C6R0ZpdU8l/wP39681qhFXL4WQWfAKuUH0tF+uaNkgfQ4HHFGHHHRCG/mpwL+
    F6l48OUQjrOuL/pK3y71sFOal//fLPNuR9n0O5ojtAwUhGM9BiNhAYFQEWewP1CRshxpca
    3gNBb1rnoG4UXqdHGmzrXDadYPIRhohiYOOwcaIRe7duF8c1MXrjZ1lftbRCa+c976yZss
    lWL7M8ev65dKxQDQ7C2kJvGRgV5WQDhB8BG/w6YGqHsipv5HJQfFxlxMm+t2OuT1Rca9Vw
    787Jtg+ziiCkgKOyKlOVqBkCWy3jNxmiXxrBn4bc8zwk02pszmfq7LwQ97Vg
X-ME-Proxy: <xmx:uOU9agMLUVvQ8GiL0yyCvT8GsTtABzTfw5OGFVhCEaLhftQLqo5ikQ>
    <xmx:uOU9agaYax87D9BV1vo9SGRDYHuM-8SoaO74NBDGPspREmFFjoFt8A>
    <xmx:uOU9am1sg7NDKBVzFZwg1-I5i33l8LjdPnV1q34af3QrpepUgLGASg>
    <xmx:uOU9aucrxoSjnKg-WnMLmCcGs2btbrzrj43DCihs1HQpNaY2lko2GQ>
    <xmx:ueU9apaivtbdhZKQreE_0_9lLk8lkyRJ7Oh9CjFo8mKXEtFEm7ZHbGnd>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 25 Jun 2026 22:36:40 -0400 (EDT)
Received: from xanadu (xanadu.lan [192.168.1.120])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id E2966169EFE3;
	Thu, 25 Jun 2026 22:36:39 -0400 (EDT)
Date: Thu, 25 Jun 2026 22:36:39 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: Alexey Gladkov <legion@kernel.org>
cc: kbd@lists.linux.dev, gladkov.alexey@gmail.com, 
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v2 0/3] support for the kernel 7.1 modifier-aware KT_CSI
 keysym type
In-Reply-To: <aj2gR0Y7sM6i9s2G@example.org>
Message-ID: <16np0ppq-8499-1r10-0075-ppsqo56n534r@syhkavp.arg>
References: <20260623224858.3249421-1-nico@fluxnic.net> <ajuapcd_UXaSxk6n@example.org> <pr219nr8-0p04-onq5-nn6p-q183921r062r@syhkavp.arg> <aj2gR0Y7sM6i9s2G@example.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 25 Jun 2026, Alexey Gladkov wrote:

> This makes it impossible to use Csi_* in it, since Csi_F1 in the second
> layout will be recognized by the kernel as "F1 with Shift".
> 
> And this seems to apply not only to KT_CSI, but also to the existing
> KT_CUR: k_cur() uses the same csi_modifier_param(). If the arrows end up
> in a layout group other than the first one via shiftl/shiftr, an extra
> Shift modifier will be generated in the escape sequence. And that's a real
> regression in userspace.
> 
> I hope I've made my concerns more clear.

You're right, and thanks for the concrete example -- this one is a 
genuine bug, and it's in the kernel rather than in the keymaps.

I misunderstood the actual purpose of KG_SHIFT vs KG_SHIFTL/KG_SHIFTR.

I'll send a fix right away.


Nicolas
