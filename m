Received: from smtp.kernel.org (aws-us-west-2-korg-mail-1.web.codeaurora.org [10.30.226.201])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F78C8C7
	for <kbd@lists.linux.dev>; Mon, 23 Sep 2024 16:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=10.30.226.201
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1727108699; cv=none; b=PmMlTIgwHtlp2by86x5p4ATXQF3jCI9UUYe1+QL1KN4RrEBoFENty+F0q3q+SbfYVu8kbmW4eJfsUk7RWXuMeZm2s+956Zq2uUqGqNj9AwkCln2JKQORuHm2D/LLKvnGwW7EUVvEORUJ6DJrd9y6aUHG89ZHSxSnRREair61AQc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1727108699; c=relaxed/simple;
	bh=uw3DtzG5bjvdB/rUKhrR/dkwggfu8D4VSQYmiBy8IPo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UaMTdq5eTni5jpL0IILoUHFvioy22Xwf4MYPc78DqptqwuZiamO5HuSG0z9eR72UOw+i0kxsCqZzNIREaptVri8eZLhYLo9OQY6U3R2ARHQR/ZAsZx4aePqMmWgN3Rpuqwp39SWmrm2LA0BJomoB6WEJQ0CgwGjMxMEW00ytw9w=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b=SvPUExDy; arc=none smtp.client-ip=10.30.226.201
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.b="SvPUExDy"
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69170C4CEC4;
	Mon, 23 Sep 2024 16:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
	s=k20201202; t=1727108698;
	bh=uw3DtzG5bjvdB/rUKhrR/dkwggfu8D4VSQYmiBy8IPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SvPUExDya1dfK5AYvJFWjbzzsqFxY8SIqqR1uvCtufT7IP5+j852NswvrpAENDfDS
	 YnIammT0bnwHIG7RiBilKrajgb3xiV76yOQneVuiFl0Q3IAyin3ea5J5ROdpOzmeML
	 GOMLHAGgAj0H4GAI8NTT8pwO7bJbvS2twVNfrxiKYrFLC7t30uMOg9J8RhBQdcSVNP
	 lya8wHVjhXwdm9CpQh9bDFV0/2W9i7S0E0e/eUMwt4GB+II1dYQfzhHHVWrui3nQ+i
	 War6pHXcTFjvPk6Xy6UG3abUp+th0p0fDb0JFV1g4jpFdG5WMMuabyT2l0zxwd2kXn
	 KG8f+KeRpldtA==
Date: Mon, 23 Sep 2024 18:24:53 +0200
From: Alexey Gladkov <legion@kernel.org>
To: Callum Andrew <contact@candrew.net>
Cc: kbd@lists.linux.dev
Subject: Re: [PATCH v2] Update Colemak-DH keymaps to keep CapsLock unchanged
Message-ID: <ZvGWVX62KTPZKpvM@example.org>
References: <20240921135317.13792-1-contact@candrew.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20240921135317.13792-1-contact@candrew.net>

On Sat, Sep 21, 2024 at 11:52:26PM +1000, Callum Andrew wrote:
> Keep CapsLock key as CapsLock by default.
> This is the default behaviour in the Colemak-DH specification
> (https://colemakmods.github.io/mod-dh/keyboards.html)
> and the Colemak-DH author has given the OK to the same change in XKB
> (https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/merge_requests/756#note_2578777)

Ok. But please add 'Signed-off-by' to your commit message. kbd uses DCO to
format patches.

https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git/tree/docs/process/howto-contribute.md#n105

> ---
>  data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map     | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map      | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map      | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-ansi-us.map           | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map       | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-iso-uk.map            | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-iso-us-wide.map       | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-iso-us.map            | 4 ++--
>  data/keymaps/i386/colemak/mod-dh-matrix-us.map         | 4 ++--
>  10 files changed, 20 insertions(+), 20 deletions(-)
> 
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
> index 8c895e8..9374927 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-awing.map
> @@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
> index b9aa128..d77bde0 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz-wide.map
> @@ -65,8 +65,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
>  keycode  56  =  Shift
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
> index 5b42d0c..fe60a64 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-fatz.map
> @@ -65,8 +65,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
>  keycode  56  =  Shift
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
> index c09692d..34cd97a 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us-wide.map
> @@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-ansi-us.map b/data/keymaps/i386/colemak/mod-dh-ansi-us.map
> index ee2a8f8..e31440e 100644
> --- a/data/keymaps/i386/colemak/mod-dh-ansi-us.map
> +++ b/data/keymaps/i386/colemak/mod-dh-ansi-us.map
> @@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
> index 6209d84..c3879e6 100644
> --- a/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-iso-uk-wide.map
> @@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-iso-uk.map b/data/keymaps/i386/colemak/mod-dh-iso-uk.map
> index 71779db..37d8b66 100644
> --- a/data/keymaps/i386/colemak/mod-dh-iso-uk.map
> +++ b/data/keymaps/i386/colemak/mod-dh-iso-uk.map
> @@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
> index 998e779..1bf157b 100644
> --- a/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
> +++ b/data/keymaps/i386/colemak/mod-dh-iso-us-wide.map
> @@ -63,8 +63,8 @@ keycode  53  =  period        greater      asciitilde       asciitilde
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-iso-us.map b/data/keymaps/i386/colemak/mod-dh-iso-us.map
> index 0e55dee..353ab63 100644
> --- a/data/keymaps/i386/colemak/mod-dh-iso-us.map
> +++ b/data/keymaps/i386/colemak/mod-dh-iso-us.map
> @@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> diff --git a/data/keymaps/i386/colemak/mod-dh-matrix-us.map b/data/keymaps/i386/colemak/mod-dh-matrix-us.map
> index c80d825..2bd94a5 100644
> --- a/data/keymaps/i386/colemak/mod-dh-matrix-us.map
> +++ b/data/keymaps/i386/colemak/mod-dh-matrix-us.map
> @@ -63,8 +63,8 @@ keycode  53  =  slash         question     questiondown     asciitilde     Delet
>  
>  keycode  57  =  space         space        space            nobreakspace   nul
>  
> -! Remove this line if you want caps lock unmodified
> -keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
> +! Uncomment to set CapsLock key to Backspace
> +! keycode  58 =    BackSpace     BackSpace        BackSpace         BackSpace
>  
>  keycode   1 = Escape
>  keycode  14 = Delete
> -- 
> 2.45.2
> 
> 

-- 
Rgrds, legion

