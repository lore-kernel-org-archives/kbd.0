Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB1D351C35
	for <kbd@lists.linux.dev>; Tue,  1 Sep 2026 11:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.210.176
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1788263650; cv=none; b=ctgUuO8rRNXXyjwPG+p6g0Tud3faQMdi42grQbLv6WPmDQqeRXBSBh6DmWarILjBFr2JIPqTflwR5UKlYPPZc1vcun/dVl4AbNnydVMnDq1MTqr9dTs0Rqm0TPVByqIKGQsTKVBLG7XKhnmUHSsiY768l4qKwFjfojFORYlnX9A=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1788263650; c=relaxed/simple;
	bh=ra+BZFD33WanIu/9I5hWrQXUk1gdaP4EWhpD6aF6erw=;
	h=From:To:In-Reply-To:References:Subject:Message-ID:Date:
	 MIME-Version:Content-Type; b=iNOfnTYP00kqgpHTXXb9nKXLSn/jNw9NGTzyv/Dp1T5zhT58B2NZNeJv7gfxZnO6xBlPOEoiED+BV3DlLgpRY2xZkKs83pc9xqWOD63JZOCXx5UXIxNK7xijEUItrpoINoczxvSnx/5f4pFwYClz5m85IDCsaS0vCdvO6xp1Ao0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=reachsaas.co; spf=pass smtp.mailfrom=reachsaas.co; dkim=pass (2048-bit key) header.d=reachsaas.co header.i=@reachsaas.co header.b=lZR6XIQ+; arc=none smtp.client-ip=209.85.210.176
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=reachsaas.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reachsaas.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=reachsaas.co header.i=@reachsaas.co header.b="lZR6XIQ+"
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-853c401326eso2662129b3a.2
        for <kbd@lists.linux.dev>; Tue, 01 Sep 2026 04:54:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=reachsaas.co; s=google; t=1788263648; x=1788868448; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ra+BZFD33WanIu/9I5hWrQXUk1gdaP4EWhpD6aF6erw=;
        b=lZR6XIQ+uf2D0YJ+szcvdENP9zzpY/aTap4/kSFR0jtUCEHLrYLnmcDFxqs3ZFj3Zp
         PWAiBOAsWYg1/Zmnf0aYaPilb2OmRq2ij9IqwgUp4oOo4YhHYEwDC26eEiCeCuUCI6m3
         bt+dY+HKy/eMizx1ipKKmuwngjxva5sgTdIpxXeIj7JY8XDuLIKpu1g/RBi1CXDbOuds
         Gpv+AUHrKb1QsOV+uARD9rrGcfd0F/l0SxF1DGAQQrjy9ZrM++jPIHXBT/3M4wyNhIRe
         vQQNGWDvxRM4OtqHTo42+T5qqulL18rWInFyU7EuxuT5zb9iaN1dMgVvMbk3YOOW9yI/
         g/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1788263648; x=1788868448;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ra+BZFD33WanIu/9I5hWrQXUk1gdaP4EWhpD6aF6erw=;
        b=jk1oSmV5cUefsYVAj/D7mXHP+LXb10VPOC6hxMFT8P+pjTrF1KWHTpr3Su2s0z22u+
         +15uZP8qXt4kzkftK9ZHpKCtF1rz9rL6w+9a6KbsCwMMhLZB4c0Xv6b1yv//rqKWl9eA
         UO30q/hyrnsH/fS0d2l+NCTlVklujAjoNu64YNOtgCN3VjycQNcAuLvbX7a9AzHksxsN
         dGKb+PtmIx+hrQV38ErAaSXSVAhXjCvUheRGn0vPEEdx2Q0MpCOclCpZh37bVaZBa9au
         drZQTL/bipZgMfRNcPQlzj1fz5ONmYHmQdNVd9tLjWjhnB3eE+CXglTBf9W4Fu2GvHjz
         GVzA==
X-Gm-Message-State: AFuF++k9WcjI4P7MqbnxgehC0SIb+kFML2YUE79PsYsqR8EQJxVyidjV
	Rndi3fm5J0qoftFmizdeQGy/pF8qZiLQh7DAb80uHIX1/VffrBeYxIciMx215Plb5kb97JwJ2qN
	OtK94vw==
X-Gm-Gg: AR+sD13pcuvTAfLiVvKEowIvtyzB+g0rVDHTPN5VZsHJC7ANmXvMKYBQ2Y652zNhzdh
	zNVRX2Fefdl+Wp/XTwdrw5FtJ9LdXGel7w/sni64A/OKS1AWMJWnGLugka65du9abEso5difTst
	Aysy8PXLojX5hen7Z+hC62zBRr9P9bLd32pWMh0Mqmy9qJ5c5wxzJIfe/fZgdgzCiZq1CXU/Ddd
	FAveMTjNHul3ajCq9ziGbmSjn0wrvB0is9H2/D7ixExe8iAkA38gTBhJGc4INcZr/K14v1jd/gF
	0DE+OI7KGRnEUDIK4tsbrzmOZ4161d1vkbzDXUX9uRk8+FbRt9loEBOLkS5t1kkSB9OfOhg+srT
	GcBhQVzXGDcndlwzwhXCKlEGjy7sIpIp9ECmNfgIOUzOhJto/D3YqeEytXF+POmgz4Js+Fsdgf2
	Xu7ORNNVMkwFNJJL68S7TSTQun9+U8W555JZTTbfqKpFJ/ueCaYeM7gdRib4IeVh36gfs5M3u2v
	U8jKwvEpGB3ZSVE5x6M7XZTSadXy/QvtTh4VFhnwQSzwhzfJ36ebFdmpATkU+OIffWfcTC7JX3G
	o5xGbq4IkikqINazgfteuptmBp4f
X-Received: by 2002:a05:6a00:bd89:b0:847:8b0f:2508 with SMTP id d2e1a72fcca58-85b5b3240f7mr11313518b3a.13.1788263647708;
        Tue, 01 Sep 2026 04:54:07 -0700 (PDT)
Received: from ip-10-13-64-241.ap-northeast-3.compute.internal (ec2-15-168-167-138.ap-northeast-3.compute.amazonaws.com. [15.168.167.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-85be6569d84sm972713b3a.22.2026.09.01.04.54.06
        for <kbd@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Sep 2026 04:54:07 -0700 (PDT)
From: Ryan Clark <ryan@reachsaas.co>
To: kbd@lists.linux.dev
In-Reply-To: <23923a3c-4fe7-40d7-a3df-5ab518a2961a@reachsaas.co>
References: <23923a3c-4fe7-40d7-a3df-5ab518a2961a@reachsaas.co>
Subject: RE: Quick Question About Sponsored Content on kbd-project.org
Message-ID: <288c83ed-749f-44b4-9084-05af0d82dc96@reachsaas.co>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Sep 2026 11:54:06 +0000
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hello again,


I know you are very busy these days.


But, I would be so glad if you can take a quick look at my last mail.


Thank you for your interest in advance.

On Mon, Aug 31, 2026 at 11:23 AM =
UTC Ryan Clark <ryan@reachsaas.co> wrote:

> Hello kbd-project.org Team,
>=20
>=20
> I hope you=E2=80=99re doing well.
>=20
>=20
> I=E2=80=99m reaching out from PressWhizz=C2=AE, a US-based SEO and =
marketing agency. We work with a large number of clients who are interested=
 in publishing sponsored content on authoritative websites.
>=20
>=20
> Could you please let us know if sponsored articles can be published on =
kbd-project.org and what the associated costs are?
>=20
>=20
> It would also be helpful if you could share your editorial guidelines. =
Additionally, please inform us if your website accepts content from niches =
such as casino, betting, CBD, etc., along with the pricing for those =
placements.
>=20
>=20
> Looking forward to hearing from you.
>=20
>=20
> Best regards,
