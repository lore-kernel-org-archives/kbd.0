Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CEA3DF01C
	for <kbd@lists.linux.dev>; Mon, 31 Aug 2026 11:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.222.175
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1788175400; cv=none; b=d/p1sCQbBaYTov0X2jdSQITj96yl7lldIXr/oNwPg87IbVBQno2QWzRjmcG3DRpYs2d5Ssi8gBog/6KmlTevSGPadXg3by7r7GvNgVtt3d8q7Ry3ZddHxhCsAfpxQsgeFhrVKge7WJUb107qPIdm/FtCLHa0VQ6ZGgcuMfnz45A=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1788175400; c=relaxed/simple;
	bh=uEF/CG2mL04mpnWXYZTL3hgbmnQxgmU34nAuZ6Y//nk=;
	h=From:To:Subject:Message-ID:Date:MIME-Version:Content-Type; b=TCNG5SPSANLCGopOUkZVFXTerbyHPVt5T1uhqQ4ecM/DKzQrBwMO6RCcWlkZjbuuEbAvx/GuyOmvXCg/0dwVLaCl1N5C8QK72GpRAdz3Q8I1mZL3mVQZtJHi4ltBrL3z6h7pdM8EK7m73pZP5zIB4W+FMjBspPVsTOyal3honaU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=reachsaas.co; spf=pass smtp.mailfrom=reachsaas.co; dkim=pass (2048-bit key) header.d=reachsaas.co header.i=@reachsaas.co header.b=Co7Vqa15; arc=none smtp.client-ip=209.85.222.175
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=reachsaas.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reachsaas.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=reachsaas.co header.i=@reachsaas.co header.b="Co7Vqa15"
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-939094306b0so263152085a.3
        for <kbd@lists.linux.dev>; Mon, 31 Aug 2026 04:23:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=reachsaas.co; s=google; t=1788175396; x=1788780196; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:reply-to:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uEF/CG2mL04mpnWXYZTL3hgbmnQxgmU34nAuZ6Y//nk=;
        b=Co7Vqa15MqaSkWx98TQ3JiIEEzp779qibn3aRw1adK3Gn4ZqjBg6x3NgJjmFa8kn8f
         fhiek7ad461uhToLTLb0c2l5hNAyT+dvHIr/ut2bH2CGVKek9rVM6clh0WfTu+JUo6UW
         Nk5ot57PcK/pH+vuA0gCRCX1dMTm1kOt/BBMRLGCV+Krwf7joZVGvkM1fGABRWR+J0st
         H2KgTXpEK39O/KUfv9bIpUULpnl8zC5W8OdJ8s8kw8tKIntwbginLzuzl2Vcn3XCvtkO
         tjymtmofkXhRl4D/m+1APFpX8GG3C7YleeXsCLPBlGwxqWYkyc2oCs0YpPIs3PC1LKL3
         5hmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1788175396; x=1788780196;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:reply-to:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uEF/CG2mL04mpnWXYZTL3hgbmnQxgmU34nAuZ6Y//nk=;
        b=rOfhuco3vDTv6no3kPg+CdGNEoKyuWT03JM6rOtSCS2TSprC/0MVx/rjjLZUYVl35/
         OFmzaiigP0reZiWub4uqm5G2qI1nxp/TZzJNF1aCG+z16/NZn/wyBitV5XLJVXZBvHzz
         PAIxeh4vXZ9sRcNpUWpmQi8E8VTGOeuXwD8FOynPmNfAq4eOvGSava20O/FLF6J6Df4X
         3UADwoDX1ywevJAwlcKQf3qGJ/zenTFH4rNszRaie84ebpc7Q8IqZ9EFG8Ni7pX7FxLS
         cEv/AG/5lmEzicrKP9H9FzOL4E7ye6UKf31o301B1IJhErQgf9J55fI6s6U/jvLEiCde
         r0fg==
X-Gm-Message-State: AFuF++kVdujG0+k3+rzxW7N5A/c6Z5AtYJYyNuTArBuxBzQ6LF94AokU
	BYjQwwMTQcvrjnr86INithZukxNx16V84G7vYU1Q989aYqU/FcApFvwwDLsvUfU6/CpGcEPkXYR
	xjUDuKg==
X-Gm-Gg: AR+sD13RFDMtst9OfTH768eT5rwMFyorEdqs7sMc6YOgTZKJunHWrboWDU5kCFsV/4e
	tkvOT8InLC/qJgIA0lYhzeuDneAKXBBGfUFSaifPIsHnkUlFQvWnDLQomoZng5olpcu8DKydKLL
	95T0YLGXadvupJfC/BxN5HYFIP5AVxmehVZEIuH8wfvzr/Sun/YlQ6+yfHfN2BreBvtjkoeL3zU
	Maf7Kct+6m/laWHV7eQX/cbn1ebD0V6S8fMzZivsPGmB7dK4j4xYp0OyaCd30LjZ3skI/9ZAD6R
	sQrqUkWYjIKxIYHC76oJjGN/a7G/0QJnrYe6AITzYRi4yf+wT1I5vWsxV0MJ1DlLlnhNyg63P3+
	rm9RctfluZ636/gaSUJnKUp+Sd+tBjK4jGyqFXSMUbfefp01Dc0jImCqoaiwZVonTxceJWr/RXl
	zsqh1rpk0/4QlagHdtbQEWr9Sw1WCxBggNT8q/K84r3CgAwx32590KhA8IhZdwdE0sFm4VijQ7u
	9vdDwZI7gW64q68K9/l15Y=
X-Received: by 2002:a05:620a:4b41:b0:937:6832:1f04 with SMTP id af79cd13be357-93913958bffmr2142603585a.34.1788175396335;
        Mon, 31 Aug 2026 04:23:16 -0700 (PDT)
Received: from [127.0.0.1] (vmi2815466.contaboserver.net. [154.53.53.190])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9391703a49asm766877585a.11.2026.08.31.04.23.15
        for <kbd@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 31 Aug 2026 04:23:15 -0700 (PDT)
From: Ryan Clark <ryan@reachsaas.co>
To: kbd@lists.linux.dev
Reply-To: Ryan Clark <ryan@reachsaas.co>
Subject: Quick Question About Sponsored Content on kbd-project.org
Message-ID: <23923a3c-4fe7-40d7-a3df-5ab518a2961a@reachsaas.co>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 31 Aug 2026 11:23:15 +0000
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hello kbd-project.org Team,


I hope you=E2=80=99re doing well.


I=E2=80=99m reaching out from PressWhizz=C2=AE, a US-based SEO and =
marketing agency. We work with a large number of clients who are interested=
 in publishing sponsored content on authoritative websites.


Could you please let us know if sponsored articles can be published on =
kbd-project.org and what the associated costs are?


It would also be helpful if you could share your editorial guidelines. =
Additionally, please inform us if your website accepts content from niches =
such as casino, betting, CBD, etc., along with the pricing for those =
placements.


Looking forward to hearing from you.


Best regards,

