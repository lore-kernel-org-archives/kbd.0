Received: from smtp.domeneshop.no (smtp.domeneshop.no [194.63.252.55])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B8A31064E
	for <kbd@lists.linux.dev>; Tue, 19 Aug 2025 11:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=194.63.252.55
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755602695; cv=none; b=ozW2iWRcpl86kSGnN5w4f92ZJm/6iG/4ism9OQfaWDXHNqt2Yv1+iGh2hTZPwxDJkO7WAc+W0c196heyDNpF/qD4v4sIcWcpNkhlBnrpVxvXkEaiKfAsn9dWGCwT3MoHDjddXT/Z7Su/yje/fY6KlqBswP4Rb8ZqHZjBtUSBqOc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755602695; c=relaxed/simple;
	bh=EpK75/kuavSd3SUkQL6mb5N2HYPQq7Aj4klIaChyhVo=;
	h=From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type; b=I1ue2tyLPrvxmLt5jmcMuZ1MIfM//esJuBNGO0aJ06oEW3kfgKrBVfY+QiPi+kiE+g0VOw8bzo5+jcxGFCsXQHHBYZtQ0grdYFywB8WhIYEOP4ws7uMo/U9AX3Pwr/u6wtIoHFRSK1LRHhR1Ju1BnV6YC801YrLM+C2PeuhL3sQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xn--no-cja.eu; spf=pass smtp.mailfrom=xn--no-cja.eu; dkim=pass (2048-bit key) header.d=xn--no-cja.eu header.i=@xn--no-cja.eu header.b=ZU3FZv9A; arc=none smtp.client-ip=194.63.252.55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xn--no-cja.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xn--no-cja.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xn--no-cja.eu header.i=@xn--no-cja.eu header.b="ZU3FZv9A"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xn--no-cja.eu; s=ds202502; h=Content-Type:MIME-Version:Message-ID:Date:
	References:In-Reply-To:Subject:To:From:From:Sender:Reply-To:Subject:Date:
	Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=EpK75/kuavSd3SUkQL6mb5N2HYPQq7Aj4klIaChyhVo=; b=ZU3FZv9AWFzIRLiZtjHFuCXi8A
	uR/6ErcgxvQxRZ0bS2cGfm3YdSpYHffTn3ToCLVyo/2iH2TGR9FVXHxz9jxXw2SXD4E2As6YG/TsC
	9zWeNv7L7Ft9rEV1+tjamBuPsSWVECg+6/7JqA6LoIi8Q67wIw4xOrvl3n6OH61hGqNq7US24dsSR
	CORYIzMI3O4Pv60oOat0pMPvesPgDonde54JGhrAZNrMeoNG1NItvUwksPdCXF4WPoCvUpKS709aD
	MO/YtLACUQCBO2R7F0bPWUzfVC17E4bjgKbINjdG5HYz57MPIKwE8e7/Qxhxji6HU1954Ev8xBeDj
	7FYiVmvA==;
Received: from smtp
	by smtp.domeneshop.no with esmtpsa (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	id 1uoJNb-006zJo-IZ;
	Tue, 19 Aug 2025 12:15:47 +0200
From: =?utf-8?Q?No=C3=A9?= Lopez <noe@xn--no-cja.eu>
To: Matthias von Arx <matthias.von-arx@gmx.ch>, kbd@lists.linux.dev
Subject: Re: Subscribe
In-Reply-To: <9A99F523-F5E4-4DBF-BBDA-9A39D5174418@gmx.ch>
References: <9A99F523-F5E4-4DBF-BBDA-9A39D5174418@gmx.ch>
Date: Tue, 19 Aug 2025 12:15:43 +0200
Message-ID: <87cy8rwrao.fsf@xn--no-cja.eu>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha256; protocol="application/pgp-signature"

--=-=-=
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Matthias,

The right address to subscribe is <kbd+subscribe@lists.linux.dev>.

Have a nice day,
No=C3=A9

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQHGBAEBCAAwFiEEXVTPJVeyOOiNwYCiLSIyQQq3QEMFAmikTs8SHG5vZUB4bi0t
bm8tY2phLmV1AAoJEC0iMkEKt0BDnAUMAMQlQTkRRXXavWmrt4PLgh7gmSzj8X+S
fTJ7ZNi2RX/cFfJD3r50SVdPfZUS21FaGNB81bVjUe2EqQuoeLRFup1PV7kSzZOL
s/doVrjCAY0w8uRkfku35z5rHKB4RVZwC/3sWrLYW2ws2UJHeVPL1IiYtmdS+Lq8
Bo/RhPyC9RxF7ktEBymUOaFVwk+lG08Dkj0NTvyuJ8oEo7n8mwyciVrqGq0mSp1Z
1400jxYE50OmTEoJc9bDgQ9kJNZED7MFMQfwXytt1gTSwge9lhm9mcnVCCJbU3Jq
e1tHEhhGOktyhaW++f1VcKADI58mgETTqyq7xO/xzpPSMP7yw6li+ZxBG+cl5Exu
R1vv8xSJB42fg/tNqyQHFEMGwdkCtpzWfIM2WcRrdAy5OdW+WuBt4NSJPnuIupoc
PlDk1hGg1jvCOz8GEYYM7Gc6wofv40Mzpu4+4xXRgZH4e79LzSHFE1wsng+AJvPD
TahgEU+4LBipstqtGAVVqz9AJrFrUH5Z0A==
=1jw/
-----END PGP SIGNATURE-----
--=-=-=--
