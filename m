Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.130.217.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219677;
	b=DRXGxq3TOCBasN/E6iqlyY1AGSdRstvlCsKFUDZN+XWWeJyFQWBojfSo3CZlAcosoEgk
	 74kxBH1nFz7u4AZ0jVo3jUhyXyRNM++YCdeMipwqpl8fsnbfD1eSFDetBBx+Oh3jziYIR
	 kvM5TrJWhGg+9FkwTG8EW8By1F47BpmFUyrcOqlFfBQMQeVhQ4XgItJ3WysOtwuCPW6Xs
	 Lqq7QiL77pd4ZImOiNCoMPm4ctY0k/omhE/z3se+mNwi0nmWlfifH+EyvCdGGV7hrp2lW
	 BxxAwKNAEVFwQDsh14+EU9YRuxb3bWFDP7m2c/0anSHwCdPMDGp8YqBrSZBZAtSemew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219677;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Sohu-Gateway:
	 X-Sohu-Antispam-Language:X-Sohu-Antispam-Score;
	bh=kz1EEIAnh+ArmHMTGZT4HBIs+6Owk3b69I8pbvEpf90=;
	b=ZsZDo40sZDxX+auHZBTqEM1OQ8BeUot2r/1KSXlRiLizlhMwjuIruzZSnU80drOw+wp6
	 720YDj7iyAtAHlfKLws2/kyb+CO2XEc4dCNmaotq0Be68/W+1WExOsH+gsdGGJNRzM1VW
	 z54zQGznmkfh/QXnr/dPIpqqgO65I2D4rzzIr5H/JZ0N+c3LN0M0JoYBbH+dIVOndxIUi
	 WVxYOYGBEYHjTzFbe6ibnpc36UAF4YLiEZAy1fGDIdMHI0qUELm3JZPlW0PiUYQ5OG4ZO
	 wozKyRqDkxKYjY4E1FU2WqbxNiuJbPwPdGGKzaSuZ67HLB7BDEFQrpx7XRT3S7C3JAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sohu.com;
	spf=pass smtp.mailfrom=sohu.com;
	dkim=pass header.d=sohu.com header.i=@sohu.com header.a=rsa-sha256 header.s=mail header.b=yOxPq62U;
	arc=none smtp.remote-ip=116.130.217.65
Received: from smtp217-65.mail.sohu.com (smtp217-65.mail.sohu.com [116.130.217.65])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA860606A31F
	for <kbd@lists.linux.dev>; Fri, 25 Dec 2026 17:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA860606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sohu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sohu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sohu.com header.i=@sohu.com header.a=rsa-sha256 header.s=mail header.b=yOxPq62U
Received: from f3a653e1a15d (unknown [144.255.87.107])
	by smtp217-65.mail.sohu.com (Postfix) with ESMTPA id 4jwt3Q5rRwz6vbp
	for <kbd@lists.linux.dev>; Sat, 26 Dec 2026 01:27:46 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sohu.com; s=mail;
	t=1798219666; bh=kz1EEIAnh+ArmHMTGZT4HBIs+6Owk3b69I8pbvEpf90=;
	h=Date:From:To:Subject:From;
	b=yOxPq62UAp+uRbMx8PvEcPHPNw37yvjDlEQcOCRIdOo9pz26Dsu9//vN+9zhCpHNT
	 rqPFkBQnpRxS3lOm1cGlz0XbyA8q/PFvyXOzqRtXlCGiVQL9YmeKOcON0BSfQ10N1y
	 LLh+40A8RgtnQ1hQ2jqLTaf8spM4GGL5fGuJoH7s=
Date: Sat, 26 Dec 2026 01:27:45 +0800 (CST)
From: 13465686061@sohu.com
To: kbd@lists.linux.dev
Message-ID: <1944839768.7676.1798219665910@f3a653e1a15d>
Subject: A lightweight solution for integrating multi-language support into
 the kbd project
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
X-Sohu-Gateway: 1
X-Sohu-Antispam-Language: 0
X-Sohu-Antispam-Score: 0.01

Hello KBD. I recently followed your project kbd on GitHub. As a keyboard toolset for Linux users, it has accumulated a lot of activity in the community and is especially useful for end users.

 I am translate.js  The author of , this is an MIT protocol open source JavaScript translation plug-in that allows your project documents or interfaces to support automatic switching of multiple languages. You only need to add two lines of code to achieve fully automatic translation of hundreds of languages, and it is completely free and does not affect the original structure. If you consider making the threshold for using kbd lower in the future, such as helping non-English users get started faster, it may become a lightweight supplementary capability.

 translate.js  It is completely open source. You can directly search xnx3/translate on GitHub to find it. You can also ask me how to quickly access it at any time.


----------
Email management powered by https://github.com/xnx3/bizbot
