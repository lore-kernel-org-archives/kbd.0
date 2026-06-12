Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461B017A2EA
	for <kbd@lists.linux.dev>; Fri, 12 Jun 2026 01:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.156
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781228941; cv=none; b=lN4B7YnDvVtAxolXSCr7Mb2iGGqnBFkFvtG1ZSZ6pgcWjUcOp2BK5eHnE4OfJIDXv+XDVNhwYKeEHNirzPipS4W94LN3mGHVAKBHYjjoH3nsdeLmONCzwi3rtHhg/RY/d4WGhM9VrCo2sG05lgJQYa9URha6nJhgxIOYYJVhVgk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781228941; c=relaxed/simple;
	bh=rwm0AbFGHA7G9wrayLXEl9rA2aWGuNC9Ing1cyU0gSs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=LYv22bpXojzl34Cb68V368ovjMAssSJcgUh2+q2okzCnrwAvrMUleTETX4AL4kJT2tmnT/WK1BAP6cZSXMizWM3offR37cKISdt52RdHBQ9SzgWlHfJLOjDBtdtub45tFkV8JiljhZEXnw7nmidnylhKXTAMYjs9gXOC9x8dq/4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=txiEt0Xj; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=Mmg8AO9Q; arc=none smtp.client-ip=103.168.172.156
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="txiEt0Xj";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="Mmg8AO9Q"
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6932E14000E4;
	Thu, 11 Jun 2026 21:48:58 -0400 (EDT)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Thu, 11 Jun 2026 21:48:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1781228938; x=1781315338; bh=5mUZoRXr8+TGOf9Lj9d++
	UNbUqXZWBq9ez6MjDNb1AA=; b=txiEt0XjgVWSIgUhEG5e8QkdX+SjrkIEEi6ta
	S49PZ4qUX+b4kiZPygkhV0aY8cU17LzpuXXxKY+1RU0kiAVa/KUGwyjExyDSVw7E
	uEZVAXzWsVum0OHtSi00AK5Nq/xHWlhlik27aQQP71AZLa2AKs4AHv4HjfQIytUY
	e6+ZgAkstRP9pnZoZzIvenlQing3N2dYwDrKNkqZ1tPDG6Psq0IAechDgY/lmyxn
	PypWksAiPy8oxuimsxkr/v105t9mXnHDENHwcswmwGrbhebEjBTC/0gkp8dd3qx0
	ewYmvrN0uf4wU2prfA12bPjtGGPREOwLSNpNiD5wULYnNJQDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1781228938; x=1781315338; bh=5mUZoRXr8+TGOf9Lj9d++UNbUqXZWBq9ez6
	MjDNb1AA=; b=Mmg8AO9QgjDOomRfW5g09/LnBGnJgyldYnpChsHp9cRlpsaHCym
	FAuLGHOkGXK6AOZb28YYC0K1FxF2S3QRhAOY3voxz9Nz938AhTdsJnI8lMoUMfCc
	45dPFXnq5arPoDfEJM/6qoscZP2IjzQBHTwGnz+2UxATA9F80LACA1hkvwGEyTrG
	kofQvmLufD1B0YWp5FkyV4AGbwJ0VNgIfc3tE0NXwyGmZpAiE6/Vmg8jei8RdJWf
	3MwiTGGLB2JJeb0sfe5iqY3nTGUKgTuZJRnxTzMfGAuVBvFs7t3dXPCY5x+IsHt8
	BDK8cB+hUtpS7kmPZYwNePcUiyXC97jBGfQ==
X-ME-Sender: <xms:imUrarn_IGkmyNTP--R7LckZRFtN4c-fPWphodlb1ugxeunFNUtPlw>
    <xme:imUrak237G03mzrY18laPKFIdCPpLr-TCe00MscWyn3rsL36Jk5R14M9Lyj3oFenh
    6ZZXnHPFGPvHEF_sZKihjBLxm6bKukOG6NBC5TYumPcNr76D2uvxa0k>
X-ME-Received: <xmr:imUravQvvm85b-Z9g3IHKpU4joLpTyTubCKVwk581OOICz77okapDew3y2lUsu9-r-l9qTaDYx1ug6EdZrCRX099YjGeMPtzs6snbqTUm30EVl4>
X-ME-Proxy-Cause: dmFkZTFUGHAsJ7aHRgFzdnTkccB5CR/UFLESYEkzhk/DgFiPnyb3uHajtWk274pa/czgiw
    rM42bi+Q7ouxtOO6xMEnxPz74W6zpEs3uBOG1ysdynW4QnI7TsVVhMHXl2Det5doOfBoP7
    39f1Jv7GhcFwQbg2P4z97VcsDMTQlmfzQVP/m6Q0SP/0By+EHU3l8pZaKDBoTLtphnxp1K
    T/HwEAQLY+981cuLgb6t9lLPdwGLzGWOqudjIFzzm555tsZbxZKtw1dtJj7vAqreMzFaR8
    BmN2tt71UqaEfTI3hd5gyHMrkajyVjx/4l/qTotBKhK/usiMw6towoXjhccb9Ihp98rkE+
    2fov3KIXDaTk0o8Wy1S784I2aIjdUq13Mj7J58q6cStHMt6nLIEPVm82AtU4EX/1cUcrzE
    r/MfDVMewsfP3Q5B2p7jttTAJNNxu8VeUdzpx8u7MlUDoINgbiUJLny3gXOnCpOlN3qlo2
    aVwHOlQyTQ8elua4Pb5bxo8/u5dTxEEWJd5hUOs1feUyo5DUMYNxNqciRHPoST1DSbTs7Q
    wjSXwBSphZSdb5WFqFWiEfSAcbC6DLnRW1jhbdXmV/TTcLzaFMzNpX7QoVoVtX4HqV13fQ
    kIZfSdgmTSyQ9XzitgE3eruNrWXhxrRMwQefXFLlYqsp1+RNLeavsUPk5ENQ
X-ME-Proxy: <xmx:imUrauvr2Wfm9jzeE42FWOb53vpCsLE8IpUxaq8Hia6D0aJtRtq6pg>
    <xmx:imUrasYSKTIvASbVva9GUkuSDn1cfm62J5iZ-9bmDrzbQ13_GPTM5w>
    <xmx:imUrarvNeuK6aNELrHvRe4SzatMz5GslYBAgErsW_wEceifmUr23cA>
    <xmx:imUramFNGHF3utYk-lB3rbWkygeXl_04QpKB108gsb-hoPdsWyYn7g>
    <xmx:imUrakWOd_iWsMfyg1HQTnc3FU_PWvdkQjz7D2VmkNioOUa0v6gacwa3>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 11 Jun 2026 21:48:58 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id 94FCF167E1CB;
	Thu, 11 Jun 2026 21:48:57 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH 0/3] support for the kernel 7.1 modifier-aware KT_CSI keysym type
Date: Thu, 11 Jun 2026 21:48:54 -0400
Message-ID: <20260612014857.1668427-1-nico@fluxnic.net>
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
slot per combination. These changes are in Linus's tree and part of
the 7.1 release.

This series adds the userspace counterpart:

Patch 1 teaches libkeymap the Csi_* keysym names (Csi_Home, Csi_End,
Csi_Delete, Csi_Insert, Csi_PgUp, Csi_PgDn, Csi_F1..Csi_F20, matching
the kernel UAPI values) and documents modifier-aware keys in
keymaps(5).

Patch 2 adds a contrib script (with optional systemd unit) that
reconciles the "linux" terminfo entry with the loaded keymap: F1-F5
in CSI form and Backtab as ESC [ Z are not what the stock terminfo
entry expects. The script rebuilds an /etc/terminfo override from the
distribution's pristine entry and tags it with a marker so it never
touches an administrator-provided override.

Patch 3 converts the shared i386 keymap include files to the new
keysyms. Legacy copies of the include files are preserved for systems
running older kernels. On a pre-7.1 kernel the new keysyms load
without effect on Unicode-mode consoles, so function and navigation
keys would be inert there; the legacy includes retain the historical
behavior.

Tested with make check, and the terminfo script exercised live
(keymap loading, override creation/idempotence/removal, restoration)
on Fedora 43.

Nicolas Pitre (3):
  libkeymap: add support for KT_CSI keysym type
  Add kbd-terminfo-fixup script and systemd service
  keymaps: convert include files to use CSI keysyms

 .gitignore                                    |   1 +
 Makefile.am                                   |  16 ++
 configure.ac                                  |  18 ++
 contrib/kbd-terminfo-fixup                    | 222 ++++++++++++++++++
 contrib/kbd-terminfo-fixup.service.in         |  13 +
 .../i386/include/linux-keys-bare-legacy.inc   | 170 ++++++++++++++
 data/keymaps/i386/include/linux-keys-bare.inc |  76 ++----
 .../i386/include/linux-keys-extd-legacy.inc   |  37 +++
 data/keymaps/i386/include/linux-keys-extd.inc |  23 +-
 .../linux-with-modeshift-altgr-legacy.inc     | 101 ++++++++
 .../include/linux-with-modeshift-altgr.inc    |  52 ++--
 docs/man/man5/keymaps.5                       |  77 ++++++
 src/libkeymap/ksyms.c                         |   3 +-
 src/libkeymap/syms.ktyp.h                     |  39 +++
 tests/data/keymap0-summary.txt                |  26 ++
 15 files changed, 770 insertions(+), 104 deletions(-)
 create mode 100755 contrib/kbd-terminfo-fixup
 create mode 100644 contrib/kbd-terminfo-fixup.service.in
 create mode 100644 data/keymaps/i386/include/linux-keys-bare-legacy.inc
 create mode 100644 data/keymaps/i386/include/linux-keys-extd-legacy.inc
 create mode 100644 data/keymaps/i386/include/linux-with-modeshift-altgr-legacy.inc

-- 
2.54.0

