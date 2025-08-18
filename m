Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA3021D59B
	for <kbd@lists.linux.dev>; Mon, 18 Aug 2025 21:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.17.22
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755551131; cv=none; b=AQHmECN2nXlz+e7eUxtMdjh7JhTyUOK7663lvnTre0XPiAFq0K4l5XP6JLF94CMf4SNN9xacYswieBb1g6fT0HjzAeTIeFkPnIxEYTBhMiBlYhZ7gamS1aqH5g4EUUaTnmsOTFVXsl/uO6aouS1ufy6FpZRjsgVZD7URf7iOOyk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755551131; c=relaxed/simple;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	h=Message-ID:Subject:From:To:Date:Content-Type:MIME-Version; b=RB5s1kA3gbXoo6pjjAPysdmOB013pP4c8ERctBGWSCiQ5MEwJH5nwzpuRESaU2VvH8rgfAkp3BbEWxCT4HnU66KZL2xtSBOczfsi9v+oUA5kJLs4rRSu7QUhhaQ97GO5BHRF/Con6GRFTtd8AKyHgdG9lVnhhETQzx24JVnjA7Q=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=m0t7WqcG; arc=none smtp.client-ip=212.227.17.22
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="m0t7WqcG"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1755551127; x=1756155927; i=matthias.von-arx@gmx.ch;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	h=X-UI-Sender-Class:Message-ID:Subject:From:To:Date:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=m0t7WqcG9Wh/JBMCrLE9XFj9wnBWUA+IYt+vpUCTLXYsxJh0vDkI7uq7MkoBz1aE
	 u4iM749YJG10tCLtDzNQ4sw6QooMSYad07ncUGkgjsdukNfi1FAAp8KKiatLzrORh
	 Jlp0hzVS/ka+33zhqfKk18peKDe3AZGOEg7wt87TGfUE8er+DGJPJGikQfHmJqpNV
	 Z8HfGCS3Wx4FDdUOdDzmUJ2ut+BXXPNcZRdE7DbrtdquDQZOX3JwAljYw+YXw2BtL
	 6TeoDGN1FdVhnZDts+cEm0uByB4vBNB2MTdSSFovxvjj0DTQR6ZLIS1/BQdNb+1xM
	 5WS4oyEsXuobIZebkA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [192.168.1.158] ([85.195.228.163]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N9dwj-1uSsja2WlZ-00zap0 for
 <kbd@lists.linux.dev>; Mon, 18 Aug 2025 23:05:27 +0200
Message-ID: <c84a6902909c65d9fde289e417dff0e8e9f62220.camel@gmx.ch>
Subject: subscribe
From: Matthias von Arx <matthias.von-arx@gmx.ch>
To: kbd@lists.linux.dev
Date: Mon, 18 Aug 2025 23:05:27 +0200
Autocrypt: addr=matthias.von-arx@gmx.ch; prefer-encrypt=mutual;
 keydata=mDMEZJy4gRYJKwYBBAHaRw8BAQdAiLYZsZGljC0cKpfVTNVy2mW6RDRPU9Tz+FWHiyHl7
 ZG0Kk1hdHRoaWFzIHZvbiBBcnggPG1hdHRoaWFzLnZvbi1hcnhAZ214LmNoPoiTBBMWCgA7AhsDBQ
 sJCAcCAiICBhUKCQgLAgQWAgMBAh4HAheAFiEEgHsFMKf7UMpnbPnDuMXA3I/SwdQFAmTN1ukACgk
 QuMXA3I/SwdQFJwD/eWT/mngKer3sZXmSwfVPx5S7+hO0kxbXC0JCVkInR7IBANRBoYXJ2Xzoeg0C
 pTbCXCxMiz/6FGidij5vMXI5BngHmDMEZJlM/BYJKwYBBAHaRw8BAQdAnEvIXASSDNx5DDFyObwWG
 jVxE8HlsJ1OuwYoAw4qH4S0Kk1hdHRoaWFzIHZvbiBBcnggPG1hdHRoaWFzLnZvbi1hcnhAZ214Lm
 NoPoiTBBMWCgA7AhsDBQsJCAcCAiICBhUKCQgLAgQWAgMBAh4HAheAFiEE6EPBT6k9uE9zZ1amf2g
 TGdZQ56UFAmSZTicACgkQf2gTGdZQ56W1ygEAi8eUGXAWKZ2P1MOF3uRH1zG8Sw3OtmdP6IUbo000
 b/IBAJ6jMeGqgqC7g4v5LLO1PkBtcCk37IOOXruS0MgIJ3cL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
User-Agent: Evolution 3.56.2 (3.56.2-1.fc42) 
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-Provags-ID: V03:K1:sSoF80bziPf5do1jukZ3bjST2XrNXjEumdMJWuAniLHqrwFUS+8
 /zMKleMqTQWoHgQGuGoX5lQZldbXRsd71hkegTU48oju5VbH+10bQden4xsXplkt8LYW3OQ
 vqYmS0LayWdgPp1AKNqa1kRS/K9I2VPzyFcoB2H8eaZMDxOvdfULlMJRM06Kjsqo6Iyd7JK
 IMaCWbg8TvU91mYvoTYiA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cRuFWDCKl1s=;m4xF9vafaAIJ/TyBWrrmXaY6ao/
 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


