Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AAE2609E3
	for <kbd@lists.linux.dev>; Sun, 15 Feb 2026 08:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.161.53
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771142658; cv=pass; b=bsUpw2rYApcOYAdQsiT1sw1gU1w4pvW4bXh8caI+LTpB7oZSG6dOpkoec0V6oDSYDM53aJxV9BSncKvI3o0leZcWjQrXHvF8eV9sM/25hv802XYtV94IleE4yEmp0GmBVxDAWslZPv3DqkQe8vLRhaOnbInOz12xlmfsLm5cSm0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771142658; c=relaxed/simple;
	bh=ANiGJooOreNSRisjUoG/E4YHm+KlFoWK1gkhTmgi7Cg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=WUlBOzMDcu52NiHWv60GpaK759gT984D7BNFMnb9q9MIJPtgDeD2z6SRIdlC76pON9+4oGJEHD1LPe0fCZrHdrOpawtRQtuRb6kKrvE0Z2sxZApyfDlyOAOskBbdnlTqjJOA51xNt8RteCkmSSUnT0eCSJZCv2DwutJQnEjgUYI=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=e9BHaQkF; arc=pass smtp.client-ip=209.85.161.53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="e9BHaQkF"
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-679501fac3cso366013eaf.1
        for <kbd@lists.linux.dev>; Sun, 15 Feb 2026 00:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1771142656; cv=none;
        d=google.com; s=arc-20240605;
        b=AlnIpQHy/E9sfl4Y2aMWOtqKHsx/sMSAIBbfYO2bxS89NACUqshRa+V73ah60WHodp
         wgVnHNyKdHgqVogDUSqH1o+PK2iTyjj24BThSq0ViS7nvk9aDWnhgCW3XbawaqKwa0iJ
         NH/+SPEdBS1+zAga0D9q3fb/7CSTrBh05IjZzB4+VAz/QoSzsvkT0KeBuqPSpVSaDmQ/
         TsWQA9UP9LYR8AbCJ7b5i2SqMh8TOvs+Cq+WliBPz1DDOZFLuIvclEPEleYZCxKCKJCo
         zyQweCnP53YUOsqBPR9BpudOJaPKdgnQWH/aL1HLJarUcBpv35rYm5NGb00wEha8gKFh
         LZZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XVDcRAOwv2OVftxq+gYhSpkQWQzORblS1d5MscfLw7U=;
        fh=e+9zFdMyvPgebeoE23wkff2jHEsYTSX/ee6KCgrZm3A=;
        b=U+RWPzn9K0Nl8INnyqDMms3Cw4sn7wruOK8+qeDd0KymMlamEcEzSN4LYI2EAkK2VB
         hlfMx+KixAO1J7qxug8sD9ziGcZKltSUtv11PPtCHQAActpwJlDeGyA25lUDjEntC99N
         Z/8IYN9k0Z7sAeqqT4rpo/ljlDzsbh9yau5jjFzzSLYCr1Fen8LiMnEtaM6OEj65sMm0
         v7KvQFfEhp4b2MvuQ+v06H1aqFTEBif69VkUN1DnM2nAF4Fy7OwW+TGogk8CU7WzMKbA
         trSUtXXKjJ0oh+zo5Xs2tDACiptxPG5WA4zSarq8VYU4uICcuaIUerCwxTgyY2eSKsGi
         V6Rg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771142656; x=1771747456; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=XVDcRAOwv2OVftxq+gYhSpkQWQzORblS1d5MscfLw7U=;
        b=e9BHaQkFQL/b2gOKui1uXrz1EGxzaxMbbyH+EyjH1XVf6bi1ADsNMa0OQmIFXo6Hr5
         OiaxjXxy4F0M1jNtM2gmNEbFsB8crUXK40wypW4ir9Ke/YPvKkTRI3Ij69k4IvtNMf8P
         qgTL+NzDjdoPX/MhuURx9UPg3XCJsq4MilusFdBM9M4DACAtNUvV6eAXG2R8hjewEYsk
         Tj01gkfUKDZEIdJs0tH+UILNoNpGk5SBhKEdAYFk3+kOIxCYtr4DO52vt18f37qkGyJx
         lDsQ42hAjYWfs0y5rB1nPJj+JrTZxzmAywE52fXg1lWXuQm6eN3hMBfSPDRK7b6AtUWg
         Jx6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771142656; x=1771747456;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=XVDcRAOwv2OVftxq+gYhSpkQWQzORblS1d5MscfLw7U=;
        b=OI+YCFGQIYWIWQhxqq1dMUItFFP6taFz1klzpIPkGyagyAny73MT7OfrNq4p5m44V2
         ayR/WSQrTMl0tLGrymJ4FXWuoIChRc1lFmDl1KQpBF4ozYPNoHpNAG/+hcJ0Nh6VyWpx
         2aXjCigHMWodnG92HSlPPeIkjdndCwXrlvf6wRg3+Jq0tp6/Euc1UIsK27ImUEgcKUJq
         sofBY+p+Hfmo28PkmHfNez1fTgv1KBcTY7DoCqo3oOYpFOlr62VV1ZNIwErTjx7lWKs8
         1bKSMJ9VL4YKA2Os/DSbbi9PQ4ajNNU++7DKDtQ1r+v3tYQaz4D2tnH1WtVAL8YbKLrP
         rZUQ==
X-Gm-Message-State: AOJu0YxFmqn/6r7RVdT+HZFRbWAPnt0VVNu/RNWr6amm1lC3qWncoyWm
	S415ISyIzHxCPdh1MePdjRWYk8vMYWGyD8GQAo0ir3CJSq3VtwS4aCDqCiscQ8Flx+FQN7L0lvG
	F3WHisFsTmm05UrppJBTKC3ZMs4GWA7cVKLrdDdA=
X-Gm-Gg: AZuq6aIQpg0zWg0EsjfNsHxxt8hJ8+SkGPo3wlkb3TgtkPt5agQkXsHHDOuvgjJz9KO
	wEugoxnwvka/T2+z8S7snKWsDXSNjZB2c3BdZtfYOqPErP+mEC4qsr9BH4K7U3F7va0Wou/XBZa
	ET9tnBaYhuoAjWyxrb6x0ja/aFQWspgaR0WGjwIwkIxSl3xYGuM0hyVlACNQsvGvg8hHCyo00R3
	pxc1cfSsGGCZWWDHmCDNHzud9wMZZ/9vPfkoFfhj/udyfavyTjAhL1j9mvwe/nv80juOhadKEPq
	37Q+x1fyMepUxjmJWQtn8hOezpP5EXaobSaJWO1Z
X-Received: by 2002:a05:6820:440b:b0:667:48bf:6ab0 with SMTP id
 006d021491bc7-677668e2f50mr2952661eaf.1.1771142655834; Sun, 15 Feb 2026
 00:04:15 -0800 (PST)
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260214172813.1075064-1-areg.krdian@gmail.com>
 <20260214172813.1075064-4-areg.krdian@gmail.com> <aZEAX5DwskkefCbY@example.org>
In-Reply-To: <aZEAX5DwskkefCbY@example.org>
From: Areg Krdyan <areg.krdian@gmail.com>
Date: Sun, 15 Feb 2026 11:04:05 +0300
X-Gm-Features: AaiRm52YdAavrLpLa4_xEelQV2Ii9UCRwQiSesbBMuV-XeLYbXRftApTUKWdd-M
Message-ID: <CAMj1D1VLW_0tn_3=HT7--W53K67vKv21+hMqQWFz6vK8wd1Npw@mail.gmail.com>
Subject: Re: [PATCH 4/4] libkeymap: add NULL check in lk_dump_ctable
 diacritical loop
To: Alexey Gladkov <legion@kernel.org>
Cc: kbd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Thanks for the reply! All the changes that I made were done by myself.

I am currently undergoing an internship at Redsoft and my task is to
check the output of the static analyzer for kbd. I also wanted to fix
these static analyzer calls, some of them have already been fixed. Not
all of them are real errors, but they can help to detect the error
when changing the code.

Such checks are already in the project. Eg:
for (t = 0; t < MAX_NR_KEYMAPS; t++) { // libkeymap/kernel.c:24
    if (t > UCHAR_MAX) {
        ERR(ctx, _("table %d must be less than %d"), t, UCHAR_MAX);
        return -1;
    }
    .....
}
With these constants, the error will never be triggered, since
MAX_NR_KEYMAPS = 256 and UCHAR_MAX = 255. But in the future, when
changing MAX_NR_KEYMAPS, it will be useful to have a check to detect
an error.

Please let me know if patches of this kind are not needed.
Thanks again for your time.
