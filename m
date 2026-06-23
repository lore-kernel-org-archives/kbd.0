Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74221269D18
	for <kbd@lists.linux.dev>; Tue, 23 Jun 2026 22:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.147
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782254942; cv=none; b=i428E2AIt1DRno7HRU0jmWWF9NS0l8PkwnbNh1+58Yr9v3+aXIx9IIJwuzQPn0G1O/M9w7xJMCSM3RMpM9oBDsvexozd4zFGnB6f5SvrovmsN0TyPhlAYJA6XVOOWgWHu3ZyDPEv/ZtRKi1Xrdbi+U3T2q2E3GFNFzyhLYVcVqQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782254942; c=relaxed/simple;
	bh=qJuMOYKtwO+m934mGNp0QteH+zm25xgz/9lgWr5W5cw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=TgMf3K3wRs1+XOHYcnAvqY/J0VkoxhAOyyM6PH9KTECdnbM3tZAECngQSgWkoDm1LJLzZR72rJcFLA0YrsEIar7YAbiXyF8IGlQ/9d3iTKHlnhnJmeQK6a1f39ck7KYtfsYj12Rv8hLplzRCZVNywQgAdiQS4dyc2YttpftXKCU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=dvBiAwe0; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=hNCSY5CY; arc=none smtp.client-ip=103.168.172.147
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="dvBiAwe0";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="hNCSY5CY"
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id B229DEC0318;
	Tue, 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 23 Jun 2026 18:48:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1782254939; x=1782341339; bh=d3/JFKS4u7vIiIYzhHBBc
	FPF+eXRDUiFMLlBOvolCFg=; b=dvBiAwe0P5lusgctAaNSWURTvCmt4P+qnG/WB
	E2Jczo56K90epuRHnpt/ajmUoJ6Jah36EDdNYtnHSbi3a/h8nQ9gEvAV2yDzAtN3
	e3Ga+SpHlmJRFWYi0BO//IvzYBV5jQN8+TTngj6ngyn/Xnao5cTz8sOiEh7Ig+/W
	M+dTHEZCJ0kxvzvx95TYdZdEF5TSQIBgkCH4Rjp6C/I2ol2YuqZdvKJQ8BH8AD5N
	CS7sm1G1c8Fi3S8oMKl/DZGhc98scCWwcB4BYnp/kYH114gQwIXrWSsSgcIwX0+s
	B24xKaR7PaIPAiY7dvzTSFLaJpcXljIeybYI0Abk9o4MKsj7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1782254939; x=1782341339; bh=d3/JFKS4u7vIiIYzhHBBcFPF+eXRDUiFMLl
	BOvolCFg=; b=hNCSY5CYaBMEomoa+ZyOaMUVRzgREBETadabibtqLqUul0rIf++
	PQtqyib605bIRTtKYO71hqBi+KF3MaV0dgGpbXA+v36njJXDoe1l4R7c/bF1Y/ln
	gmYTQu03KhwrYzpTXLCLkTEZd2FOuuXTa9ec/61ObN01F+d2M1nuSJfj3bxp8GyD
	FTguo+MqRaWYncoVe7y2z/5XCAnzUs2wvSuOsylCUxuQDNC97vuJWoLsP55Pz9c7
	n24HVUhPembyji2cB7mk+aFttWrVKBGjoYB7Kk2puwXAc4KPJsCm1phdp97EFaoa
	2f8oAsPCqDKFIxN5dQQVvwAeYG3Pm6tfxQw==
X-ME-Sender: <xms:Ww07atG9FzFQKKqTe1zZ--DmLCl71RBtcfb8vLAVQsSDXrWG4BuA1w>
    <xme:Ww07aoU35U4L2r-yx_dbNjWr9LWyxSWzr6zyfiZ1D8-upJ5O6qpvBVQVXCGSzZ9fF
    ga9TFhP-mTg9wVpee5z3rR-ln89d9F43ma2l5yWQv0PcLTv3JjOByA>
X-ME-Received: <xmr:Ww07aswXX0DxWkjIoY4UTN4qg21PkfSY_CWE7Kx1uMMEO3IgRH_0YfAAHwwFCzBEpBeJZ-vPvDn0l5oDKKdIMDEZIWcdWCBJuByRzdulGo2ePTo>
X-ME-Proxy-Cause: dmFkZTFafv8Uiuxi7c1eDYamrolGFO41XdjwfYazAcZdwTRh5xV9wPXUgNSJi+VEujYn08
    OJ/xAcv1In7ylImFTf5+pOGmq5q+6Qxv+/k6sjGlpvU737FRiZIK7H47CZ8eFmKuMa56un
    7XhP1nwmbvl+cRcoJy9YDP5+8VEro9GS+R/ODtmzL4w1n6GpcsoeRyIX8/KnT4aXmp+O36
    7ub9sdsbxtVDbWVY1txKUHWdimPQGOKJ8bDa8mfridEpDxIzQpOVdxVV50rDJsyZ2KCvYZ
    0iMIlfKCNOhUE3TBisUNp65N9Go4IIXzboVcpYvnRKDMSnJ3uSnOFFBMiU73xQOD5yNYn2
    PsCl3lBFHWSwyGqOmzBAVrSnRg/wFwmTCU+mY5e5HXsNGb6L+yYr3uww670pR1jiWypziB
    n4FrjI1pGs8B84h3B8p8InvVW/+N/DE+E/yLqQCUBnG+QNtJWyrXNECZLAYdAp/bZudg8V
    1JZOFgUIiblnVfwftwgjOtlxGSlLyHeVFKUO57bUlTflBS+YwEGjlghTYjShFS8XK3p7LV
    LA2Ftd6brSd/6eFTuB5f2Zk/WfSC+2l/CFFu7GSeTn1xeJXh9ZrbPEvzhKGjRkSwTDhE2V
    Al+Ztv8EhhFeAO0hjfk1HHEHFkWQFnRP5edRe7zkp+HiGTq9BDtGtMny0XiQ
X-ME-Proxy: <xmx:Ww07auOyyNd6OgmhBDyflaAnrHI9fRpt8C3pVikE-NHjkd5UmwZh9g>
    <xmx:Ww07al6aNt7H2jJLdHZIXlwxSJxQym0YT0ddgHr3racUjA4pqpB0tA>
    <xmx:Ww07anMZMBw81Tb2yW0ariBTdjShNQt-bHb-i18qg-eF8sKVsj65fA>
    <xmx:Ww07arna8EIWm5hZspKgSNeoG9sACDKckGrB8J3H-ZZ8sFMuTFRyAQ>
    <xmx:Ww07at1t8g3RykTMWOmZUneVfPSzU7rOR3hmqd_Lw3buEbpr7n6vEgmN>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id AFDFF169AD6E;
	Tue, 23 Jun 2026 18:48:58 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH v2 0/3] support for the kernel 7.1 modifier-aware KT_CSI keysym type
Date: Tue, 23 Jun 2026 18:48:55 -0400
Message-ID: <20260623224858.3249421-1-nico@fluxnic.net>
X-Mailer: git-send-email 2.54.0
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Linux kernel 7.1 introduces modifier-aware escape sequence generation
for the console keyboard:

  4af70f151671 ("vt: add modifier support to cursor keys")
  5cba06c71c71 ("vt: add KT_CSI keysym type for modifier-aware CSI sequences")
  c1d2deb6492f ("vt: add fallback to plain map for modifier-aware key types")

The new KT_CSI keysym type produces xterm-style CSI tilde sequences
(ESC [ n ~, or ESC [ n ; mod ~ when Shift/Alt/Control are held) with
the modifier state encoded at runtime. A single plain map entry covers
all modifier combinations, instead of consuming a func_table string
slot per combination.

This series adds the userspace counterpart:

Patch 1 teaches libkeymap the Csi_* keysym names (Csi_Home, Csi_End,
Csi_Delete, Csi_Insert, Csi_PgUp, Csi_PgDn, Csi_F1..Csi_F20, matching
the kernel UAPI values) and documents modifier-aware keys in
keymaps(5).

Patch 2 adds a contrib script (with optional systemd unit) that
reconciles the "linux" terminfo entry with the loaded keymap: F1-F5
in CSI form and Backtab as ESC [ Z are not what the stock terminfo
entry expects.

Patch 3 keeps the default keymaps on their traditional bindings and
adds an opt-in overlay (linux-keys-csi.inc) that switches the function
and navigation keys to the Csi_* keysyms. The boot script applies it
only when the running kernel supports KT_CSI, so nothing changes on
older kernels.

Changes since v1 (addressing Alexey's review):

 - Patch 1: bump NR_TYPES in summary.c so KT_CSI appears in
   "dumpkeys --long-info".

 - Patch 3: reworked from an in-place conversion (which broke pre-7.1
   systems) into the opt-in overlay described above.

v1: https://lore.kernel.org/kbd/20260612014857.1668427-1-nico@fluxnic.net

Tested with make check, a staged "make install" (overlay installs and
resolves by name), and the terminfo script exercised live on Fedora 43.

Nicolas Pitre (3):
  libkeymap: add support for KT_CSI keysym type
  Add kbd-terminfo-fixup script and systemd service
  keymaps: add opt-in CSI overlay and load it when the kernel supports
    it

 .gitignore                                   |   1 +
 Makefile.am                                  |  16 +
 configure.ac                                 |  18 ++
 contrib/kbd-terminfo-fixup                   | 303 +++++++++++++++++++
 contrib/kbd-terminfo-fixup.service.in        |  13 +
 data/keymaps/i386/include/linux-keys-csi.inc |  83 +++++
 docs/man/man5/keymaps.5                      |  77 +++++
 src/libkeymap/ksyms.c                        |   3 +-
 src/libkeymap/summary.c                      |   2 +-
 src/libkeymap/syms.ktyp.h                    |  39 +++
 tests/data/keymap0-summary.txt               |  26 ++
 11 files changed, 579 insertions(+), 2 deletions(-)
 create mode 100755 contrib/kbd-terminfo-fixup
 create mode 100644 contrib/kbd-terminfo-fixup.service.in
 create mode 100644 data/keymaps/i386/include/linux-keys-csi.inc

-- 
2.54.0

