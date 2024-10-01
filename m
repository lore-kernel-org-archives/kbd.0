Received: from smtp.kernel.org (aws-us-west-2-korg-mail-1.web.codeaurora.org [10.30.226.201])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86422B9B0
	for <kbd@lists.linux.dev>; Tue,  1 Oct 2024 11:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=10.30.226.201
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727782315; cv=none; b=FDQvsvdGKAHBIaOgnNTaQSnM3XCHOBG0FaH7VQZoO4LC0Qw8X3ApXHx++yicYaMb6+eA/yxT6gH7+Mr1Iid8GS8BLPg0FWUQmeusbsDwQePCg9qGyK9SA1bTMbLI+ZhFf10KJUbR+XPwUAioc1tFJEdziN+Fn61EtPWosFPZ7+4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727782315; c=relaxed/simple;
	bh=xPh95Vm7U6AVXTeiyWxgfNqocTGJ9kYR91EOtf+19c4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=QcjkeU6xCclLcNAyILcmMudNIe2ifjhZQ9NsSnMz5iWokAIyBstZuL6wuw30fEOL/SyjofkaOx2tIVQY6IBbp0yaWzo+2fhTvbsrCR52BUb/8g9nqZ0ewHbZ7gNvy5hSboW/2tDsLdVgWJcQiBcQMqGmDICGSkXdL+tL6hqku4U=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b=KLufArkz; arc=none smtp.client-ip=10.30.226.201
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b="KLufArkz"
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC600C4CEC6;
	Tue,  1 Oct 2024 11:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
	s=k20201202; t=1727782315;
	bh=xPh95Vm7U6AVXTeiyWxgfNqocTGJ9kYR91EOtf+19c4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KLufArkzqsjEX5vmP+EME8L/T/NX6DwZBmD9L0z+rP9+aYSqWhzDGFXWWEZARE6OB
	 d7oNCI0VdY3tZm/mcPNUFAvLi8fiN9QtFFBrB3CgaiyX46SQgpVf3IfefRbv66U8PV
	 UuuxMCct+9uoP48pkZeIX0RR57+d5yVdl/e5q86lXTkxGqj9njYD8WWn6VcnzbrmPd
	 a9meJxD8NeKmcqV75E6OaJ/Z0ybmu3ksui3qE2YRd8Z34daJXHS9teCYhuoBHQuZBt
	 THBSbxDqTy5u5UXvBGp4OMY9BobU4TOpPpNDI/5ppoU3DXOSrTa21kxcY33KO59jTw
	 Onkov1Dw2pKrg==
Date: Tue, 1 Oct 2024 13:31:50 +0200
From: Alexey Gladkov <legion@kernel.org>
To: Callum Andrew <contact@candrew.net>
Cc: kbd@lists.linux.dev
Subject: Re: [PATCH v3] Update Colemak-DH keymaps with upstream changes
Message-ID: <Zvvdpkmpth29JBLy@example.org>
References: <20240928095328.23259-1-contact@candrew.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20240928095328.23259-1-contact@candrew.net>

On Sat, Sep 28, 2024 at 07:53:26PM +1000, Callum Andrew wrote:
> Make Wide Mod mappings consistent with layout specification
> 
> Signed-off-by: Callum Andrew <contact@candrew.net>

I added a link to the upstream Wide Mod keymap and applied. Thanks!

> ---
>  data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map      | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map       | 8 ++++----
>  data/keymaps/i386/colemak/mod-dh-iso-us-wide.map       | 8 ++++----
>  4 files changed, 12 insertions(+), 12 deletions(-)
> 
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
> index d77bde0..0dae32b 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
> @@ -15,8 +15,8 @@ keycode  3   =  two           at           masculine        twosuperior    nul
>  keycode  4   =  three         numbersign   ordfeminine      threesuperior  Escape
>  keycode  5   =  four          dollar       cent             sterling       Control_backslash
>  keycode  6   =  five          percent      euro             yen            Control_bracketright
> -keycode  7   =  equal         plus         multiply         division
> -keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  8   =  equal         plus         multiply         division
>  keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
>  keycode  10  =  eight         asterisk     thorn            THORN          Delete
>  keycode  11  =  nine          parenleft    asciitilde       asciitilde
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
> index 34cd97a..ea8d47c 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
> @@ -15,8 +15,8 @@ keycode  3   =  two           at           masculine        twosuperior    nul
>  keycode  4   =  three         numbersign   ordfeminine      threesuperior  Escape
>  keycode  5   =  four          dollar       cent             sterling       Control_backslash
>  keycode  6   =  five          percent      euro             yen            Control_bracketright
> -keycode  7   =  equal         plus         multiply         division
> -keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  8   =  equal         plus         multiply         division
>  keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
>  keycode  10  =  eight         asterisk     thorn            THORN          Delete
>  keycode  11  =  nine          parenleft    asciitilde       asciitilde
> diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
> index c3879e6..2b89894 100644
> --- a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
> @@ -15,8 +15,8 @@ keycode  3   =  two           quotedbl     masculine        twosuperior    nul
>  keycode  4   =  three         sterling     ordfeminine      threesuperior  Escape
>  keycode  5   =  four          dollar       cent             sterling       Control_backslash
>  keycode  6   =  five          percent      euro             yen            Control_bracketright
> -keycode  7   =  equal         plus         multiply         division
> -keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  8   =  equal         plus         multiply         division
>  keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
>  keycode  10  =  eight         asterisk     thorn            THORN          Delete
>  keycode  11  =  nine          parenleft    asciitilde       asciitilde
> @@ -34,7 +34,7 @@ keycode  23  =  l             L            asciitilde       asciitilde     Contr
>  keycode  24  =  u             U            uacute           Uacute         Control_u
>  keycode  25  =  y             Y            udiaeresis       Udiaeresis     Control_y
>  keycode  26  =  semicolon     colon        odiaeresis       Odiaeresis
> -keycode  27  =  numbersign    asciitilde   dead_circumflex  asciitilde
> +keycode  27  =  slash         question     questiondown     asciitilde
>  keycode  43  =  apostrophe    at           otilde           Otilde
>  
>  keycode  30  =  a             A            aacute           Aacute         Control_a
> @@ -55,7 +55,7 @@ keycode  45  =  c             C            ccedilla         Ccedilla       Contr
>  keycode  46  =  d             D            dead_diaeresis   asciitilde     Control_d
>  keycode  47  =  v             V            oe               OE             Control_v
>  keycode  48  =  backslash     bar          asciitilde       asciitilde     Control_backslash
> -keycode  49  =  slash         question     questiondown     asciitilde     Delete
> +keycode  49  =  numbersign    asciitilde   dead_circumflex  asciitilde
>  keycode  50  =  k             K            asciitilde       asciitilde     Control_k
>  keycode  51  =  h             H            asciitilde       asciitilde     Control_h
>  keycode  52  =  comma         less         dead_cedilla     asciitilde
> diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
> index 1bf157b..5058603 100644
> --- a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
> @@ -15,8 +15,8 @@ keycode  3   =  two           at           masculine        twosuperior    nul
>  keycode  4   =  three         numbersign   ordfeminine      threesuperior  Escape
>  keycode  5   =  four          dollar       cent             sterling       Control_backslash
>  keycode  6   =  five          percent      euro             yen            Control_bracketright
> -keycode  7   =  equal         plus         multiply         division
> -keycode  8   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  7   =  six           asciicircum  hstroke          Hstroke        Control_asciicircum
> +keycode  8   =  equal         plus         multiply         division
>  keycode  9   =  seven         ampersand    eth              ETH            Control_underscore
>  keycode  10  =  eight         asterisk     thorn            THORN          Delete
>  keycode  11  =  nine          parenleft    asciitilde       asciitilde
> @@ -34,7 +34,7 @@ keycode  23  =  l             L            asciitilde       asciitilde     Contr
>  keycode  24  =  u             U            uacute           Uacute         Control_u
>  keycode  25  =  y             Y            udiaeresis       Udiaeresis     Control_y
>  keycode  26  =  semicolon     colon        odiaeresis       Odiaeresis
> -keycode  27  =  numbersign    asciitilde   dead_circumflex  asciitilde
> +keycode  27  =  slash         question     questiondown     asciitilde
>  keycode  43  =  apostrophe    quotedbl     otilde           Otilde
>  
>  keycode  30  =  a             A            aacute           Aacute         Control_a
> @@ -55,7 +55,7 @@ keycode  45  =  c             C            ccedilla         Ccedilla       Contr
>  keycode  46  =  d             D            dead_diaeresis   asciitilde     Control_d
>  keycode  47  =  v             V            oe               OE             Control_v
>  keycode  48  =  backslash     bar          asciitilde       asciitilde     Control_backslash
> -keycode  49  =  slash         question     questiondown     asciitilde     Delete
> +keycode  49  =  numbersign    asciitilde   dead_circumflex  asciitilde
>  keycode  50  =  k             K            asciitilde       asciitilde     Control_k
>  keycode  51  =  h             H            asciitilde       asciitilde     Control_h
>  keycode  52  =  comma         less         dead_cedilla     asciitilde
> -- 
> 2.45.2
> 
> 

-- 
Rgrds, legion

