Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376B21E868
	for <kbd@lists.linux.dev>; Mon, 18 Aug 2025 21:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.15.18
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755551020; cv=none; b=dHbuHSIJhmJOy+BlLbRugtKJi2/jpY96ekJFynjaZJEegtO21LCVar0EtdI8SWrr/3sunSddbVO9pTT5qIDwYzL7oyvLgByt4G+53VdcIL/acmkx3QORjxg8vgh1pE+Dt9tDVHae4SPnCaViTiPbs2BCGtnenaFxYKXw+wqdeYg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755551020; c=relaxed/simple;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To; b=YQmTTrzoL5+267YW7p0y0rLI8gWxNHbIUn0fxE9trzH5ucqiWVSo47mGnTCryMzCLWQ2gxVScptzL/P6z/hT4bRbS8ee0wzKOkPNqcrZ+ygrn7SnbiP2lhh0PyZfSDldFRvRqZc62BoTurHOKVirZwd0nFt6YlqwreNzLSRsxzk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=K/3DGmTH; arc=none smtp.client-ip=212.227.15.18
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="K/3DGmTH"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1755551016; x=1756155816; i=matthias.von-arx@gmx.ch;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	h=X-UI-Sender-Class:Content-Type:Content-Transfer-Encoding:From:
	 Mime-Version:Date:Subject:Message-Id:To:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=K/3DGmTHQ2D6MhQnvRpSnHifeSFmiiVGe2lwIDtk/ngESqBqpsAOCCX9uH5af9jm
	 fx3t3hI2w6iDOzDTadfJvNXdNq+4ISqazVH20Uvpl8yiuzhHiXjKDW2/JIjgB4jfF
	 +P2qp3xSj5VKzKFUaKpq6iCCf8FXOHI9H08l9CFLo9P639H7X8O3L+6jlezO0XDuc
	 TNZIIzQ5J8CGGFQRusQdoJXtDstETLZkKBzVsjcK9HQtP1P+eD5vpqe89z9GLeWMV
	 kw0snjZ1qCEWZC0M+jEVN95cq2qibi2/ywDt5KBlM7GV43PgUb6tu50cL48t7r0mc
	 JRsX2kNYBXWek+2ANg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from smtpclient.apple ([85.195.228.163]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Msq2E-1uYeau0H6G-00ux8C for
 <kbd@lists.linux.dev>; Mon, 18 Aug 2025 23:03:36 +0200
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: Matthias von Arx <matthias.von-arx@gmx.ch>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
Mime-Version: 1.0 (1.0)
Date: Mon, 18 Aug 2025 23:03:25 +0200
Subject: Subscribe
Message-Id: <E11F0F0C-5F95-4EB0-88B0-035D9BE7D2DE@gmx.ch>
To: kbd@lists.linux.dev
X-Mailer: iPhone Mail (22F76)
X-Provags-ID: V03:K1:ghbjUR6fecOvLm5KHbSBMpeARvZq29OP3nJZQASa4St3QUagFLa
 x4S73zyZKyKYYeTiiAkHgGh+g7w5kISyLXH0/I3BOuA6B1o46JamdO1ZaknW0VcdL7exR/H
 mHFfPDEp9gukrRjh2Xm6MeXO77vOYAaUzlzy+zQYypEKolYMSLJURe3vr9MgjTLobxolBuo
 BMLMX5D+XTh7aLCwpZhrA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:q9IJtS0C1ho=;HgV/ktMM2ZFL80VH+/gRckTMsUt
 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


