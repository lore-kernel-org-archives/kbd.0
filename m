Received: from joooj.vinc17.net (joooj.vinc17.net [155.133.131.76])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96252354AE3
	for <kbd@lists.linux.dev>; Wed, 16 Sep 2026 02:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=155.133.131.76
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1789525585; cv=none; b=Qny7qpr+VnCr/X/Kc7C7h8RBbCWfVKhn3+GHw8LazMmK94hF5U9cdSfbUF/AapFbxWPVYJF4o0BkNHP4jcI0Sf4IUy2t+eIOJ2RFUS3RJ3KL8D9De+sPoU5UZBu7nnhONp+V6pEa3NKWyKk8N39CwGx4O+UfeGy2jEla/pUbnDk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1789525585; c=relaxed/simple;
	bh=oDFmRMy2W+DOCZBJ7MrLYZe/1n9mxjl6PqUoOb+IUIA=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=P3WMqQeQv8Ug4g7ceT7nAadacfG+LnMSEmCqB2ou+vtK+izHNDieidRDoCIqxVCpw8XLzDfB/ewj0Jb1XC7Kf65m6WfbPc2IiRa1bKBGupkApk9GiaWY/cXhyW6OdR6LMspGjR62HDS5o1y/EjqjJe+USagTJeiSovjpvpp5cWw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vinc17.net; spf=pass smtp.mailfrom=vinc17.net; arc=none smtp.client-ip=155.133.131.76
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vinc17.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinc17.net
Received: from smtp-qaa.vinc17.net (135.197.67.86.rev.sfr.net [86.67.197.135])
	by joooj.vinc17.net (Postfix) with ESMTPSA id 9377C616;
	Wed, 16 Sep 2026 04:23:30 +0200 (CEST)
Received: by qaa.vinc17.org (Postfix, from userid 1000)
	id 54ACACA4B3E; Wed, 16 Sep 2026 04:23:30 +0200 (CEST)
Date: Wed, 16 Sep 2026 04:23:30 +0200
From: Vincent Lefevre <vincent@vinc17.net>
To: kbd@lists.linux.dev
Subject: "showkey -s" prints incorrect scan codes
Message-ID: <20260916022330.GA731654@qaa.vinc17.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Mailer-Info: https://www.vinc17.net/mutt/
User-Agent: Mutt/2.4.2+43 (ecf9b675) vl-188789 (2026-09-06)

Under Debian/unstable (package kbd 2.9.0-1), "showkey -s" prints
completely incorrect scan codes, and doesn't even print anything
for the Fn key (while evtest does).

This is apparently a known bug:
  https://wiki.archlinux.org/title/Keyboard_input

Except from this wiki, I couldn't find any mention of this bug,
so this was rather surprising.

-- 
Vincent Lefèvre <vincent@vinc17.net> - Web: <https://www.vinc17.net/>
100% accessible validated (X)HTML - Blog: <https://www.vinc17.net/blog/>
Work: CR INRIA - computer arithmetic / Pascaline project (LIP, ENS-Lyon)
