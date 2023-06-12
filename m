Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1686574616; x=1689166616;
 h=content-disposition:mime-version:message-id:subject:to:from:date
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ypcFNdrHWa4Yyr+bwiki/xyXiaM9v+5hpC5Bm1t2jcY=;
 b=eYLXyNn1v7LBisg9W00q/XVPnP7eFamoDd42MFQwoxzDWLF0p51WiA97VW0R1dyXVA
 eoWK4eubdeMfNTlIIrpDyrfo0uAIMi4h2m4rN2U752jY3dvylJTiHYh+d236CgtAx6jz
 I12t1SppT50axm10wh8Zsqv66Pvx4NXyr54E/XOQcfWzV+1bObhQhSMMWaDYR6WgeAE/
 UuJKjwfmCSKAbJbYXHWXLNgoKOCg6Ci45MelEG19LpDtiL/JPHWiM49F7QEaQ43SQpeI
 o59NnJgPTv+agHJwh3VbLyq53HvT90jWr3A275xJlomvuZgihRT+TqD7yzL9WT/n3W6v
 2yUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686574616; x=1689166616;
 h=content-disposition:mime-version:message-id:subject:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=ypcFNdrHWa4Yyr+bwiki/xyXiaM9v+5hpC5Bm1t2jcY=;
 b=kremSWbmHePzfBxAhfLfl5fJ5cebL57ZDXx/5ZW5vEz8UZFoAtdrTmcIp8CxzGvp5L
 GMzEfDLQ8KJD2o/b93fuNej92lTo3feh0BzA7S7FZPYxyvyhCER7k+QJwf7WUKeacloO
 QXrFGTr7Jk06J+0Lf/IxCwWKg73kdOtXda2KBn+xEcUfbbYZrEGKhmzocczjE1HmfOua
 gRIbMOU5D8XwJczYBC130zQ5X4lRf6LyCz9Mrf0/JfCkbpr7qrd4K2ag6vhBokeBL30L
 I/TDn2AU1qJ8FBXdK5n5+lEOrWIQesq8SIrMSOqQIFNYy7F31eNprKVvJf2TgDlvuvGG
 ELFA==
X-Gm-Message-State: AC+VfDxzHC6NL84DwSBseGtJ0erxv9vgvrWIJJZSAMFpotcsLasrAo7J
 QN/xqafuFiBrDkfLXolnqFhhx1l8ZRY=
X-Google-Smtp-Source: ACHHUZ4pU8phzNPsR6pGwuEcleThXkr7I9d4L+E0siXkMgVRxAXvxZuN8/kT6noOFyUnSjv0PEiO7g==
X-Received: by 2002:adf:e28f:0:b0:2f4:4e1a:bea2 with SMTP id
 v15-20020adfe28f000000b002f44e1abea2mr5152091wri.59.1686574616200; 
 Mon, 12 Jun 2023 05:56:56 -0700 (PDT)
Date: Mon, 12 Jun 2023 14:56:50 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <ZIcWEsPbcTjT03/n@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.6.0
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.12
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/options/kbd>,
 <mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
 <mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Jun 2023 12:56:59 -0000

kbd 2.6.0 Release Notes
-------------------------

The kbd-2.6.0 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.0.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.0.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.0.tar.sign


Changes
-------

libkfont:
* Leverage KD_FONT_OP_GET/SET_TALL font operations. The new
  KD_FONT_OP_GET/SET_TALL font operations allow to load fonts taller
  than 32 pixels by dropping the VGA-specific vertical pitch limitation
  (requires kernel 6.2 or later).
* Use threadsafe strtok_r.
* Increase soname version.

setvtrgb:
* Fix read from pipe. The pipe is not rewindable, but we don't really
  need to rewind() but we need to unread one character.

keymaps:
* i386/dvorak/dvorak-de.map: Add dvorak-de.map from console-data.
* i386/qwerty/is-latin1.map: the circumflex should also be available in
  its original level-3 position.
* i386/qwerty/la-latin1.map: Convert the characters expressed in Latin-1
  to the named constants, to ease up transition to Unicode.
* pine/en.map: New version of pinephone keyboard map file.

unimaps:
* Add mapping for U+25CF. The unicode maps in font files like
  eurlatgr.psfu and cp850-8x16.psfu have an entry for U+25CF, but the
  plaintext unimap files do not.

tests:
* Use strace to track syscalls. Now strace is powerful enough to show
  ioctls specific to console configuration.

po:
* Update translations (from translationproject.org).

Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.


-- 
Rgrds, legion


