Received: from smtp.kernel.org (aws-us-west-2-korg-mail-1.web.codeaurora.org [10.30.226.201])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27A31FDA8E
	for <kbd@lists.linux.dev>; Tue, 19 Aug 2025 14:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=10.30.226.201
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755613212; cv=none; b=Kg2YxeiTpA66nsTb4e44OhMYV0LgeDxrwnrZE2eoCEePJ+BK1YOO+vR0/9nQvdQeNt8muEzVQR2bPztGZnPDDcfouSugRoxskb3VnjttFO6pqkxYlwwyyTem/8whioRhESBCoFKmWDavmUv1Q0JoPUD2IKtn7cZCXZOzt35xojQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755613212; c=relaxed/simple;
	bh=YzXVewIj/f4x90EmJCpE0aihPM8iC664+qeGsKYTOSY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=MAJq13Y9CuhrBVkGJxglyVjVZXaXypo1lleR6SaEj+2VC+P29x//ItCrNYiOj+AY4ARj9T0Nh+FHKnnRT721fX0HnfE5yr+Znz6n0YVfwLST1gmbQN8Vd3VN9hYjiO5nmPCJiAptRYJ7Qk2JMN6VGxwVSd4cZlictYIr8Sv4NoA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b=cBbZix9y; arc=none smtp.client-ip=10.30.226.201
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b="cBbZix9y"
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D13C4CEF1;
	Tue, 19 Aug 2025 14:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
	s=k20201202; t=1755613212;
	bh=YzXVewIj/f4x90EmJCpE0aihPM8iC664+qeGsKYTOSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=cBbZix9y3il2BQYEW8Xu1X3Htu88xqZ9hYSap1ZhzevEofeE3v1XlwnRX1RrISrtK
	 OlMLu8rlTAhTBJGFkNi+pKXiZRvFQB7TDtRbaKwVyZSrAbUDjxyxALAQf0A8icKAbM
	 PdLdbiC83gxRuomfCikmbnD+2T18tOXrK7r3LFZGyMbrUs1Kv6bsIIQWpDi3b8kXSM
	 nfcoo2TOnY54jHFBcsvauZO9HB5ExjcFkKPeXtfmgV/F95RA/KyTRtPRQZ82LyBG4d
	 vyEn3myl5MtbE0hY6vj83Fu/hYGcW9/CEwTT59n+7SXIDMmQqJ2u7sBrx8pxf8WlSV
	 VoJ4RNiO8voLg==
Date: Tue, 19 Aug 2025 16:20:08 +0200
From: Alexey Gladkov <legion@kernel.org>
To: Matthias von Arx <matthias.von-arx@gmx.ch>
Cc: kbd@lists.linux.dev
Subject: Re: [PATCH] kbd: Add console keymap for Mac swiss german keyboards
Message-ID: <aKSIGMhz2QKJ0AtI@example.org>
References: <20250818211508.9111-1-matthias.von-arx@gmx.ch>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20250818211508.9111-1-matthias.von-arx@gmx.ch>

On Mon, Aug 18, 2025 at 11:15:08PM +0200, Matthias von Arx wrote:
> Add swiss german Mac keyboard layout with Mac-specific adaptations.
> 
> Signed-off-by: Matthias von Arx <matthias.von-arx@gmx.ch>
> ---
>  data/keymaps/i386/qwertz/sg-mac.map | 172 ++++++++++++++++++++++++++++
>  1 file changed, 172 insertions(+)
>  create mode 100644 data/keymaps/i386/qwertz/sg-mac.map
> 
> diff --git a/data/keymaps/i386/qwertz/sg-mac.map b/data/keymaps/i386/qwertz/sg-mac.map
> new file mode 100644
> index 0000000..f94c0e4
> --- /dev/null
> +++ b/data/keymaps/i386/qwertz/sg-mac.map
> @@ -0,0 +1,172 @@
> +# Swiss German keyboard layout for Mac
> +
> +keymaps 0-2,4-6,8,12
> +include "qwertz-layout" 
> +include "linux-with-alt-and-altgr"
> +	plain keycode  83 = KP_Period

Is this a cut-n-paste error? Why is it here?

> +strings as usual
> +
> +keycode   1 = Escape           Escape
> +	alt     keycode   1 = Meta_Escape
> +keycode   2 = one              plus             plusminus
> +	alt     keycode   2 = Meta_one
> +keycode   3 = two              quotedbl         quotedbl
> +	control keycode   3 = nul
> +	alt     keycode   3 = Meta_two
> +keycode   4 = three            asterisk         numbersign
> +	control keycode   4 = Escape
> +	alt     keycode   4 = Meta_three
> +keycode   5 = four             ccedilla         Ccedilla
> +	control keycode   5 = Control_backslash
> +	alt     keycode   5 = Meta_four
> +keycode   6 = five             percent          bracketleft
> +	control keycode   6 = Control_bracketright
> +	alt     keycode   6 = Meta_five
> +keycode   7 = six              ampersand        bracketright
> +	control keycode   7 = Control_asciicircum
> +	alt     keycode   7 = Meta_six
> +keycode   8 = seven            slash            bar
> +	control keycode   8 = Control_underscore
> +	alt     keycode   8 = Meta_seven
> +keycode   9 = eight            parenleft        braceleft
> +	control keycode   9 = Delete
> +	alt     keycode   9 = Meta_eight
> +keycode  10 = nine             parenright       braceright
> +	alt     keycode  10 = Meta_nine
> +keycode  11 = zero             equal
> +	alt     keycode  11 = Meta_zero
> +keycode  12 = apostrophe       question         dead_acute
> +	control keycode  12 = Control_underscore
> +	alt     keycode  12 = Meta_minus
> +keycode  13 = dead_circumflex  dead_grave       dead_tilde
> +	alt     keycode  13 = Meta_equal
> +keycode  14 = Delete           Delete
> +	alt     keycode  14 = Meta_Delete
> +keycode  15 = Tab              Meta_Tab
> +	alt     keycode  15 = Meta_Tab
> +
> +keycode  16 = q                Q
> +	control keycode  16 = Control_q
> +	alt     keycode  16 = Meta_q
> +keycode  17 = w                W
> +	control keycode  17 = Control_w
> +	alt     keycode  17 = Meta_w
> +keycode  18 = e                E                currency
> +	control keycode  18 = Control_e
> +	alt     keycode  18 = Meta_e
> +keycode  19 = r                R
> +	control keycode  19 = Control_r
> +	alt     keycode  19 = Meta_r
> +keycode  20 = t                T
> +	control keycode  20 = Control_t
> +	alt     keycode  20 = Meta_t
> +keycode  21 = z                Z
> +	control keycode  21 = Control_z
> +	alt     keycode  21 = Meta_z
> +keycode  22 = u                U                degree
> +	control keycode  22 = Control_u
> +	alt     keycode  22 = Meta_u
> +keycode  23 = i                I
> +	control keycode  23 = Control_i
> +	alt     keycode  23 = Meta_i
> +keycode  24 = o                O
> +	control keycode  24 = Control_o
> +	alt     keycode  24 = Meta_o
> +keycode  25 = p                P
> +	control keycode  25 = Control_p
> +	alt     keycode  25 = Meta_p
> +
> +keycode  26 = udiaeresis       egrave           section
> +	altgr   keycode  26 = section
> +	control keycode  26 = Escape
> +	alt     keycode  26 = Meta_udiaeresis
> +keycode  27 = dead_diaeresis   exclam           bracketright
> +	control keycode  27 = Control_bracketright
> +	alt     keycode  27 = Meta_bracketright
> +keycode  28 = Return
> +	alt     keycode  28 = Meta_Control_m
> +keycode  29 = Control
> +
> +keycode  30 = a                A
> +	control keycode  30 = Control_a
> +	alt     keycode  30 = Meta_a
> +keycode  31 = s                S                ssharp
> +	control keycode  31 = Control_s
> +	alt     keycode  31 = Meta_s
> +keycode  32 = d                D
> +	control keycode  32 = Control_d
> +	alt     keycode  32 = Meta_d
> +keycode  33 = f                F
> +	control keycode  33 = Control_f
> +	alt     keycode  33 = Meta_f
> +keycode  34 = g                G                at
> +	control keycode  34 = Control_g
> +	alt     keycode  34 = Meta_g
> +keycode  35 = h                H
> +	control keycode  35 = Control_h
> +	alt     keycode  35 = Meta_h
> +keycode  36 = j                J
> +	control keycode  36 = Control_j
> +	alt     keycode  36 = Meta_j
> +keycode  37 = k                K
> +	control keycode  37 = Control_k
> +	alt     keycode  37 = Meta_k
> +keycode  38 = l                L
> +	control keycode  38 = Control_l
> +	alt     keycode  38 = Meta_l
> +
> +keycode  39 = odiaeresis       eacute           cent
> +	alt     keycode  39 = Meta_odiaeresis
> +keycode  40 = adiaeresis       agrave           ae
> +	altgr   keycode  40 = ae
> +	control keycode  40 = Control_g
> +	alt     keycode  40 = Meta_adiaeresis
> +keycode  41 = section          degree           backslash
> +	control keycode  41 = nul
> +	alt     keycode  41 = Meta_grave
> +keycode  42 = Shift
> +keycode  43 = dollar           sterling         pilcrow
> +	altgr   keycode  43 = pilcrow
> +	control keycode  43 = Control_backslash
> +	alt     keycode  43 = Meta_backslash
> +
> +keycode  44 = y                Y
> +	control keycode  44 = Control_y
> +	alt     keycode  44 = Meta_y
> +keycode  45 = x                X
> +	control keycode  45 = Control_x
> +	alt     keycode  45 = Meta_x
> +keycode  46 = c                C                copyright
> +	control keycode  46 = Control_c
> +	alt     keycode  46 = Meta_c
> +keycode  47 = v                V
> +	control keycode  47 = Control_v
> +	alt     keycode  47 = Meta_v
> +keycode  48 = b                B
> +	control keycode  48 = Control_b
> +	alt     keycode  48 = Meta_b
> +keycode  49 = n                N                dead_tilde
> +	altgr   keycode  49 = dead_tilde
> +	control keycode  49 = Control_n
> +	alt     keycode  49 = Meta_n
> +keycode  50 = m                M                mu
> +	control keycode  50 = Control_m
> +	alt     keycode  50 = Meta_m
> +
> +keycode  51 = comma            semicolon
> +	alt     keycode  51 = Meta_comma
> +keycode  52 = period           colon
> +	alt     keycode  52 = Meta_period
> +keycode  53 = minus            underscore
> +	control keycode  53 = Delete
> +	alt     keycode  53 = Meta_slash
> +	shift control keycode  53 = Control_underscore
> +keycode  54 = Shift
> +keycode  56 = Alt
> +keycode  57 = space            space
> +	control keycode  57 = nul
> +	alt     keycode  57 = Meta_space
> +keycode  58 = Caps_Lock
> +keycode  86 = less             greater          backslash
> +	alt     keycode  86 = Meta_less
> +keycode  97 = Control
> -- 
> 2.50.1
> 
> 

-- 
Rgrds, legion

