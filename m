Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481634;
	b=Kvm97oqd+w+oI4M9cHGhrrWP1/dYaxcTPKEAPXyLQzNRKeKRYmb4U+RNUeYi6gE4I3PR
	 raTMWF4IvGDLOzbRa4MEhjfHurl33NgRpj4mxWOShw9HKAbHCamBDp3mjF4PfnpYsbUSJ
	 VZTamGOOrKuhAZjciexDowaElM1Dzuy6veT8kIw/hTG/XktNgcHIozvvFBo//i1ajIVSH
	 Q12iDaZHyfhFq+inhY1uEQw1KqEAVjYoHJmMQxbo8CIYpak5TnmNmZ1MRWjbYWgm+dgcZ
	 Uw883pqqzNzq5xQvvk2nA1jR/jPqD2UQC82xaMa5KtbJMmOzaPZdSE8qji91VKt4ITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481634;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UTZ73EZjr2xvTC/D/6Nb23kFQAN9nQ8Ki8MD3rvrEzw=;
	b=jR4nkIwUSC7dBHjv/xLgSp9G2mloDJltYFmqrHczE4FSPVNsFSMBRSl4OllqrtMmOGFv
	 Ea3wx/z9eLR+FbHAawLOSB3qLGOv9jkWFELAjtZUSbC891UrufI3G77sN0iruR0LT38oS
	 Fr2Qtd6qTkggMZRwEayChE/kBBV+fMzGclCibjPlE4hXUwkMErirvAg4W0wmv/9V9VtLN
	 659+bJjsx8xnCvgryc+Fd5jitIwGEhFjgcOqL/Em2Qflp7UWI3wftqFaZROBdJJDIRGDb
	 1yI6aHIw8nc9wZ9Nz0jbQeazV7GnOsnk1PZ267+sbnXzYYgQdpkz9PVW3FaAGmnGjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=WKTLv4yn;
	arc=none smtp.remote-ip=1.95.21.16
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C71606A31F
	for <kbd@lists.linux.dev>; Mon, 28 Dec 2026 18:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=WKTLv4yn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=Date:From:To:Message-ID:Subject:MIME-Version:
	Content-Type; bh=UTZ73EZjr2xvTC/D/6Nb23kFQAN9nQ8Ki8MD3rvrEzw=;
	b=WKTLv4ynvsoOzmsRT8BDxjsSdmws2gkbtKL1XbQJh8sID2SNcbYIWyW7uvdCkV
	P0gUJtW6fhu5mkQZfWKK1WhUYE7tQ3JTvBYdZsHHy5v+TLR7zYwxd3iaDtZpt421
	ePZcG5HRooKlK9Tilou6O5XT/P9OhNJFVbblNeexOEnSc=
Received: from 210ac5881087 (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgDHJpLTpjJriQP1Bg--.3303S2;
	Tue, 29 Dec 2026 02:13:40 +0800 (CST)
Date: Tue, 29 Dec 2026 02:13:39 +0800 (CST)
From: lmybizexplore@yeah.net
To: kbd@lists.linux.dev
Message-ID: <826732807.24263.1798481619294@210ac5881087>
Subject: =?UTF-8?Q?KBD=E2=80=99s_implementation_of_Linux_c?=
 =?UTF-8?Q?onsole_key_mapping_is_very_solid?=
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Post: <mailto:kbd@lists.linux.dev>
List-Help: <mailto:kbd+help@lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kbd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:M88vCgDHJpLTpjJriQP1Bg--.3303S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFWfCr45Wr1xZFW8XFW5KFg_yoWkuFc_u3
	45ZF12vwnFqrn3ta4FqF4Sgw4ktrWjq3Z8Z3sYq34ak34xtFs7GF4qyFW5Zw4xZr9I9r93
	K3ZIvryFqasrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: xop1uxh2h01zxruhq5hhdkh0dhw/1tbiNBRGjGsyptSxMAAA3A

The KBD project's precise implementation of key mapping and font management in the Linux console environment is impressive. Especially the keymap compatibility processing in the console environment has solved many pain points in actual use. This solid technical implementation ability deserves recognition.

 I am a business cooperation specialist at Weifang Leiming Cloud Network Technology Co., Ltd. We are using an independently run AI promotion system to help open source projects connect with potential technology users. This system can automatically scan the entire network, identify developers or teams that match your project technology stack (such as C, Linux Console, keymap, etc.), and push your project to them through automated communication so that more people can discover and use it.

 Many open source contributors like you have strong technical skills and the projects they produce are of practical value, but they are often unable to communicate and reach users - this is a common shortcoming of open source developers. BizBot is free and can be used directly after installation. You can directly search xnx3/bizbot in github to see it.

