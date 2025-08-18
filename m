Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739491E868
	for <kbd@lists.linux.dev>; Mon, 18 Aug 2025 21:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.15.18
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755551030; cv=none; b=L1HqoOuFsVvCoALSYyJBVFLznrA2KRCqreG7UNJODWL2wIVkOQu4P1V9Kc1/AA8TVm54KKwo7TJZ1iYMKiLyt3DXpFcwzzW4cJUKkCM5U04GWZpbQJi5421Q5TWQoDwqjjaIvybCd0uRror3Xe1jn1mG2TIBNi6UXg1ob+plb5I=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755551030; c=relaxed/simple;
	bh=1vG2vNHmHucvMUmLN15JrluUcby/kTFQ5BkfF/FE1vc=;
	h=Content-Type:From:Mime-Version:Subject:Message-Id:Date:To; b=QdJueQotU9go78KtO1C9+aYgGe/C/adZgvkmMJRLxb0a2OVJ7hDcclyHZ41przthMpq+BoEHU7tKFe60st2MD/LS7TSKJ6aXmvjExu5jcj+4Yt54VAugOlb2hOy/XWRzlQqxRMLf/Hhuj3A4sF/fpD3dP/fEbbVC6HRk8moKHwY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=nd7sSWCt; arc=none smtp.client-ip=212.227.15.18
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="nd7sSWCt"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1755551025; x=1756155825; i=matthias.von-arx@gmx.ch;
	bh=1vG2vNHmHucvMUmLN15JrluUcby/kTFQ5BkfF/FE1vc=;
	h=X-UI-Sender-Class:Content-Type:Content-Transfer-Encoding:From:
	 Mime-Version:Subject:Message-Id:Date:To:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=nd7sSWCtCKWortoY0a2Y0z4qyMNZLp4w+AQf88X6gb+kplltSBklm69gmqdw4PgP
	 e0qN7kqiWeOmSQVg5vOrsWUcyFT8ohXJZBveBmVOHaxeMKIBuQgqZrPoQJOxKn2q3
	 gX+K3GNGWff0dJp+PWwG7hHFkd1YHYnaTYgvuWom5nlNfYLQiNub+4cQgp+NZ9BH9
	 WprA17kn+oe7lVjE2+Ey/QWTbTf4qvd2CuMu4OR0bFPaUaFgzTmiMlp1OvAe0lJ+t
	 /BaUQ7lAagM3lVKtc7EUAx2C9LvxfqrA0tVLYiDCyuqMozuQHxqelFHZy7j/bvm2+
	 e0SnIJDnPPUyDPoT8w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from smtpclient.apple ([85.195.228.163]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M7b6l-1uvWTE1yPd-007Mr7 for
 <kbd@lists.linux.dev>; Mon, 18 Aug 2025 23:03:45 +0200
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64
From: Matthias von Arx <matthias.von-arx@gmx.ch>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
Mime-Version: 1.0 (1.0)
Subject: Subscribe
Message-Id: <9A99F523-F5E4-4DBF-BBDA-9A39D5174418@gmx.ch>
Date: Mon, 18 Aug 2025 23:03:35 +0200
To: kbd@lists.linux.dev
X-Mailer: iPhone Mail (22F76)
X-Provags-ID: V03:K1:4kb6+Ldpnvbddei5ukQpjLDgi+QahGmDxJ1rWjOmV5bl/g1p9Bj
 9bscHgH5C7+44Xj0Hh76P9TvfuVNk4tCGzQ3PWpishPzdI9wF8FwSDlA5Dw1qjabR/uupXT
 1t8UG4f2oagn+KfZZfp5ITGXJGeekO/to+QFoBSHPal+TOUrDiQ2J8yRdaqnuo6227KGZNP
 kIbDM3bPuo9bvH1N7ba0g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:LtbNBgmgl8c=;MUdBSU7wu+iRdtkSqBVP2WiK5Ed
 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
 SqTKca6VzfBpxaTUgC4qxw==

77u/
