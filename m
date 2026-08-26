Received: from smtp.kernel.org (aws-us-west-2-korg-mail-alma10-1.taild15c8.ts.net [100.103.45.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7758F3B3C05
	for <kbd@lists.linux.dev>; Wed, 26 Aug 2026 19:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=100.103.45.18
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1787773985; cv=none; b=qE9fJvLQOhtYVV9Oea9gPZm/EIfXeZys78HsITc0GW2vNSB8tU2UQy8/wj7ArRLc6xnRHuTvG9SIbBugdSUJ5qjypPPZwVX99P0j5c6ju0m3vgJrOAQT0DbhD3nV6nVR+WSX506OiKfrLRXv/h+iOI7FJx4MkbhwpanyRNtASdQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1787773985; c=relaxed/simple;
	bh=kLsalz2deFOV6eX2pneT8zpwHFSSBxgMtC1TWJhmNYU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=caJxxPeB49WCKfyp5UY8/bV8tuSfAlM01Kh2gdm/ndjuWHdjn46ANoeg9Z2xtVsTyMCUZHto/dwY39pBuxo+KNgm/9fCm6eXcLRLf83mokZVA8/9YLTkKUdMF0iTi67CrnnTZSpd9a17AIt3dDgaselilPmYlKgPdAiPPNfJNyc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b=IidSwlVQ; arc=none smtp.client-ip=100.103.45.18
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b="IidSwlVQ"
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208411F000E9;
	Wed, 26 Aug 2026 19:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1787773982;
	bh=krUCkBzHh+cQpwpAHhSwrLzZvJfDyscZe/cEmmq68Qw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IidSwlVQDb5M8tCEQqf7154j89jZumKurbK12ZBsRuTzPRfzmII6ttCO8XqMI18Aw
	 m0zi2tBAqORWQ+19kLD9Cx9nOsp640hZtk7tUvD3Kl8RvfXowF9FzxUDBqld6kN+DU
	 AZB6+K62E6iNJtCZg1aUt9t9OTb4Ya7nmqaVOrOewkXgoCnf3IyHjRjtJjS7hNTV5t
	 zIpgWivWsTaaoViVwihtuj5D+M7/7k2mwM2j4aCt23ULEleV6IA9IJYi0JlWjvoJHi
	 3U1EKBRGQc0xqg5cKPECNhRqlqgqN72OEWXPvEo/SrQbkEL/JisNY69uzQdbztwmKF
	 Vk2tQ3ySDPgoQ==
Date: Wed, 26 Aug 2026 21:52:58 +0200
From: Alexey Gladkov <legion@kernel.org>
To: Simon Lederhilger <simon.lederhilger@gmail.com>
Cc: kbd@lists.linux.dev
Subject: Re: [PATCH] Enabling Alt+Shift as Meta for no.map.
Message-ID: <ao9EGqlzGzf1So_F@example.org>
References: <20260825124335.24390-1-simon.lederhilger@gmail.com>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260825124335.24390-1-simon.lederhilger@gmail.com>

On Tue, Aug 25, 2026 at 02:42:46PM +0200, Simon Lederhilger wrote:
> The majority Norwegian keyboards use the left Alt button as Meta.
> Add map 9 and enable alt_is_meta.
> 
> Signed-off-by: Simon Lederhilger <simon.lederhilger@gmail.com>

Applied. Thanks!

> 
> GitHub Pull Request: https://github.com/legionus/kbd/pull/158
> ---
>  data/keymaps/i386/qwerty/no.map | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/data/keymaps/i386/qwerty/no.map b/data/keymaps/i386/qwerty/no.map
> index 40d83ad..ab35e03 100644
> --- a/data/keymaps/i386/qwerty/no.map
> +++ b/data/keymaps/i386/qwerty/no.map
> @@ -1,4 +1,5 @@
> -keymaps 0-2,4,6,8,12
> +keymaps 0-2,4,6,8-9,12
> +alt_is_meta
>  include "qwerty-layout"
>  include "linux-with-alt-and-altgr"
>  	plain keycode  83 = KP_Comma
> -- 
> 2.55.0
> 
> 

-- 
Rgrds, legion

