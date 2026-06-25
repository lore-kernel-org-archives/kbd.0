Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537CF3E2ABA
	for <kbd@lists.linux.dev>; Thu, 25 Jun 2026 16:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.157
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782404929; cv=none; b=i0USHPSCy/oEOIW/vSwJ4aLvjiVvNopNbQRqrlL1iDHY/v1UksYYjfcXAUOLeTo5umh6m0Tzh+anX+X7lO0asR8TwydZabis3eZYBziCKEw8F4a1tMwEoKFp9c4myexipB+evRfvVLZE5a3iXBEouutL66CuRjX9/OdgBKkopMk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782404929; c=relaxed/simple;
	bh=4nvmJXuniBA5AAlgYa0mczFEW18vTuHemSMs++4Jwx4=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=Nrvf0QD4bTZJpk6Wwva2u5Keb6ezZMnKoWyUcxKN2IRUn2LwWhYP+iE7OSc8Jm9XGxPW9v1l0IWbb3/0ohMhjwaEE9qNxm5pHRCynhKgOJHVo1J52Qntqn0avUeQgczWa1jgnsIXDf6yuhsutFykkeoU5I+tFU1wJhlk7WBzc5E=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=YExrWbN7; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=U4fEY+mi; arc=none smtp.client-ip=103.168.172.157
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="YExrWbN7";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="U4fEY+mi"
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 670E41400029;
	Thu, 25 Jun 2026 12:28:46 -0400 (EDT)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Thu, 25 Jun 2026 12:28:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1782404926; x=1782491326; bh=+TRioakqcO
	hG8yn5e+zqxSia3rh9mWPSV3XCCHPB/YY=; b=YExrWbN7Vriv8PUt2sjUO+1x3X
	Pak5ky1h0T67UD3hALUYOz7Evnf1yzwzsmwGhs8J6Lzanof+HxQeXY4/pmHl5xNZ
	gz9lE7c47r5ygwUaclQaUz8hZawpRLAmrQNIVwO9L/YyT2VbJ1bsuRo82fq93ojD
	cReS7/QoMwPWyxCy4G7j582mhMCviyEs/d0DVozYZtW9pD2GmvVKMDtZHSMSxXK0
	+jXtvWyqwzU0vmDZOixKPA2okpWJhkvE6hMa6CZIF0RUb9qXFjfJ0GBFfazaIodp
	DFR1koRVvI9Z6tB4sh5w4f0P1t+hF3+IsZUwW+VyM9ONNIrqRHUPBH280T1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1782404926; x=1782491326; bh=+TRioakqcOhG8yn5e+zqxSia3rh9mWPSV3X
	CCHPB/YY=; b=U4fEY+mi/K+veXpDb+R2GivdpQhL1+XyE329zAZK837RJZwwFEi
	LPMV1Eq3jiqMQjAT/pSSeoAPLEG4I4LgJfHBRWmr1ZkThsltc0oacoCNmcmdnKDH
	CZNbD6d9NiKq4H6gaSGj3tFQqhtXZ/9L2mOgBaHzB2cDWGsqmNhbTYpfOyWI5hQk
	1m8K0O4QVm2KMmWynNpVtCAY7Hj2Hc+pPqBMXc3ELHTSYf882cCqP5QErLJDNVuS
	SR6oA0zFcnp0arI9kLFDCvvsggHC26sI3lLSh09Jo3JK+C8BWkMM/xLpf/BYtXQx
	QyJd6h2mfKdWb2TLkQv6KU6AmYqD94yIVvg==
X-ME-Sender: <xms:PVc9alAdJKHEdHIAMvXYNnG5acWwvuDhj3JAbI2KceXj8MZnvqAj0A>
    <xme:PVc9aqgbpddSNWJsdlL250zKCIhbSs0aoyPXdMM1xhas5m65vfyTrjSbyw5lSbQC9
    VNARsuIX14Ni1yb46oWRQOwls2-Rkdeh1x3TEd02wyFo1xpSjEbKeo>
X-ME-Received: <xmr:PVc9alnE78Qq73j8q8m3AB5OcVcBhwokIxyZG470WKDV4uKMAy5If1ObCi9f4C7zPLy0-O_8LE8lb9MKQPtHM2TDyWKF8gPDlW1kEw3ZMcqfLjM>
X-ME-Proxy-Cause: dmFkZTGVtj1AmjJ0Y3zjIkZPsiMfvMMlcM7GycxfiE4W86PZ9ANvYBsJgu5pn6SFk3eRRG
    HjcJ6NONaYxKeGo4EPSmHVsQIgu2on3d1L5iTsn/tckbJ5mrOntSLEm3mja5T55SwVRd2j
    GEzy2/tcAXkqSxWKRUGbOG0rdWRdsFmm+DaZnBGCGGzzp8oZdfyVRnfLdomoqQ17h5nlLi
    AhtHW914zvresxz9zhHnF+XBQZhrHhv1Bgkq3gs5XibZ9vJcE6Oo7Waxay17sG6ZI2xqkY
    +D97F/adgZpKolhvK80FCFqSy8Pp99zYGBz5PgUSgPE4P4qFFgen7Dz5poh5AZxpb4VHsj
    B/cx9FutzIN9qLdpSKVNFTztFeWc1qNdaIRATd6VaV8jdb2RQyYNWhbuIVrlqicsdUXjxb
    5yer9umXkXJbBLfLRBg1Cj+MgS1Aw8kvV7V+5GJ4bTBs2sOs8QiO8LxS6X5MX+74bKSqCY
    6XkugYhKOmJWlZOadFteRGIUK6Id2f9vCSvlKfVdLEt/UfPlJXFj0v3E9OwOFMttV+03W1
    wGrHxOsOGUY0Fxe3tZdgoKQHfw0rWuSKs/toW5UF7rRA2fiCZ+12KwOrr1VM8w3wEvQA69
    wbhIBNL5NpX4ouNxVFdh8EYFwyQjwXL8kYYb+Qo5GohDoq36n1/TyKBTK7JA
X-ME-Proxy: <xmx:PVc9auqdqk26fwxriEANwwzOEPpZwwepVmlTmZIxo6BAQNzNJ-eGlA>
    <xmx:PVc9amGufoj2Ci0MOXFK3EKI3CjqEMd9pG-pgOfrIWhWQY7cL7_k3g>
    <xmx:PVc9aiyznRzyJRcPuMrEqMkZ9kYvpmdFEp49jA4K3RWv74qmwj45Jg>
    <xmx:PVc9ajrlmbpt9mleyBNgxSrYk5WT7H9kah_SsUvlyM0H_BRsueQDOw>
    <xmx:Plc9anzNqRsK0FQ1OznuDOCyriPK7RAPrPXEa8uWWsuV1CcKTKjAGq8F>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 25 Jun 2026 12:28:45 -0400 (EDT)
Received: from xanadu (xanadu.lan [192.168.1.120])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id C89CD169E3A3;
	Thu, 25 Jun 2026 12:28:44 -0400 (EDT)
Date: Thu, 25 Jun 2026 12:28:44 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: Alexey Gladkov <legion@kernel.org>
cc: kbd@lists.linux.dev, gladkov.alexey@gmail.com, 
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v2 0/3] support for the kernel 7.1 modifier-aware KT_CSI
 keysym type
In-Reply-To: <ajuapcd_UXaSxk6n@example.org>
Message-ID: <pr219nr8-0p04-onq5-nn6p-q183921r062r@syhkavp.arg>
References: <20260623224858.3249421-1-nico@fluxnic.net> <ajuapcd_UXaSxk6n@example.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 24 Jun 2026, Alexey Gladkov wrote:

> On Tue, Jun 23, 2026 at 06:48:55PM -0400, Nicolas Pitre wrote:
> > Linux kernel 7.1 introduces modifier-aware escape sequence generation
> > for the console keyboard:
> > 
> >   4af70f151671 ("vt: add modifier support to cursor keys")
> >   5cba06c71c71 ("vt: add KT_CSI keysym type for modifier-aware CSI sequences")
> >   c1d2deb6492f ("vt: add fallback to plain map for modifier-aware key types")
> > 
> > The new KT_CSI keysym type produces xterm-style CSI tilde sequences
> > (ESC [ n ~, or ESC [ n ; mod ~ when Shift/Alt/Control are held) with
> > the modifier state encoded at runtime. A single plain map entry covers
> > all modifier combinations, instead of consuming a func_table string
> > slot per combination.
> 
> Here's what's bothering me. These patches disrupt the logic behind how
> keymaps work.
> 
> Previously, userspace determined which modifier key should generate which
> sequence. We had `string F1 = "\033[[A"` and use it in any position:
> `alt keycode 16 = F1`.

That mechanism is untouched. KT_FN strings behave exactly as before and 
can still be placed in any position. KT_CSI does not replace them; it is 
an additional keysym type alongside them.

> After your patches, modifier handling has been moved to the kernel.
> The escape sequence `ESC[11;03~` will be generated only if Csi_F1 is set
> to `alt keycode 16 = Csi_F1`. So, for Csi_*, the modifier has taken on
> a special meaning. I can't bind the Alt+Csi_F1 sequence to any other
> modifier key.

I think this conflates two separate things, and the one that matters 
isn't actually constrained.

1. Csi_F1 does not take over the modifier columns. The kernel only falls 
   back to the plain entry when the modifier-specific slot is empty. 
   From c1d2deb6492f ("vt: add fallback to plain map for modifier-aware 
   key types"):

      if (shift_final && keycode < NR_KEYS &&
          (!key_map || key_map[keycode] == K_HOLE) && key_maps[0]) {
              ...
              if (type - 0xf0 == KT_CUR || type - 0xf0 == KT_CSI)
                      key_map = key_maps[0];
      }

   As soon as you bind, say, shift keycode 16 = Foo, that slot is no 
   longer K_HOLE, the condition is false, and your explicit binding is 
   used -- the automatic encoding never runs. The commit log says as 
   much: "Explicit modifier bindings still take precedence - the 
   fallback only triggers when the modifier-specific entry is empty." So 
   the keymap author keeps full control; Csi_F1 in the plain slot is 
   merely the default for the modifier combinations you leave unbound.

2. What you genuinely cannot do is make the Csi_F1 keysym emit an 
   encoding that disagrees with the keys physically held -- e.g. get the 
   Alt form ESC[11;3~ out of a Control press. That is deliberate: k_csi 
   reads the live modifier state, exactly like xterm, foot, kitty and 
   every other terminal that speaks these sequences. But if you want a 
   fixed, hand-picked sequence on a given modifier, that is precisely 
   what KT_FN strings are for, and they still work in any column:

      string AltF1 = "\033[11;3~"
      control keycode 16 = AltF1

   So nothing that was possible before is lost. KT_CSI is opt-in and 
   purely additive: it trades manual per-column control of a CSI 
   sequence's modifier field (which strings still give you) for not 
   having to enumerate -- and exhaust func_table with -- one string per 
   modifier combination. That is the whole reason the kernel side 
   exists.

   Nor is this a new departure for the keymap model: KT_CUR arrow keys 
   already derive their output from runtime state (VC_CKMODE), as does 
   KT_PAD (VC_APPLIC), and KT_CONS/KT_SHIFT/dead keys have never been 
   userspace strings either. A keysym type with kernel-defined, 
   state-dependent behavior is the norm, not the exception; KT_CSI 
   simply joins that set.


Nicolas
