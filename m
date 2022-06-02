Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM,LOTS_OF_MONEY autolearn=ham
 autolearn_force=no version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=date:from:to:subject:message-id:mime-version:content-disposition
 :content-transfer-encoding;
 bh=zKaTDkJkgz0DwxB+CMBaMO4xrBBRStymkjcGMOaseHM=;
 b=h/+SIeKMFOwJ+CfRiN5ZSlfNcb0/zT1EAhlSi2IGV2Wlu0VrNy6of/vI/+yUd27wYI
 2J6FbAUzQiSCzGjj6QowHEQsA8Xsm4H8c7N2olfOGohuKr4HbVj9x+0pWYSF7rvuHMwy
 wywR+nJHlqxOJfU0cTQ/tjLXnm4DKYUZ5Ygz1F2lX7Kv12mMkyLbIWXzZ1KjDieEJW97
 3CNxzMqI+UhPx4q1cifwQpBsNDTiaTN5I86jNpyu3H6VzJd6WQtRxt29xe6ypp8r2VDy
 jkm2mEeZ+7sNLbHfWRlBLSUIMf0DQglarete1G4FAz5PDtDeAJK1H0dgYllzX4KhCr96
 fILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:subject:message-id:mime-version
 :content-disposition:content-transfer-encoding;
 bh=zKaTDkJkgz0DwxB+CMBaMO4xrBBRStymkjcGMOaseHM=;
 b=RBuEbjiwkDgCAnEsHLdAx0s0SI3JGexsgceE3fRw1OuEUgm5tUPT5cU5w3hgEXC4jy
 SiXjFNvbhXSRO85MzB/Z0GmUqJM9ichdcVO7kxf2FWLcwI00UQn+Au+1x+2mtoN08AFa
 ONofm/dLKEGdG4Iqn594pPSMTm6aQhYCofsfoC/H3sKegGAGVzBXPMaTyJf96IiO2e5G
 EX26QUy14hWLj0kkYQlnn/vnJgfoNY3Rs6oqG1Mryh277Z8oTVeLrQrjqWW2Ogtdgyk+
 nrTxj0PqK/zCLXUVIhN6UpGljv7deWvCGk46Z2tLzDp0REV6h9RkOH+aAwzViyqsFjSE
 jHbg==
X-Gm-Message-State: AOAM532gsHFaDjFso4awlinGwDUtask4ozMS/do4TxoNDra+ztdut5L/
 JgWHx4cO5JVVNZsodhBZdVUX5GgXLek=
X-Google-Smtp-Source: ABdhPJzLvRPK2VqNhHeZ7olhGrBjuQI0a1WqAJ8jWRW3QuQEC+qzrZWNgnXqfZZd1XRMJBOiWE8q4w==
X-Received: by 2002:a5d:6b8a:0:b0:20f:f515:98d6 with SMTP id
 n10-20020a5d6b8a000000b0020ff51598d6mr3892563wrx.527.1654181855511; 
 Thu, 02 Jun 2022 07:57:35 -0700 (PDT)
Date: Thu, 2 Jun 2022 16:57:30 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20220602145730.zkzdt34tktkexhsx@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Subject: [kbd] [ANNOUNCE] kbd-2.5.0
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
X-List-Received-Date: Thu, 02 Jun 2022 14:57:38 -0000

kbd 2.5.0 Release Notes
-------------------------

The kbd-2.5.0 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5.0.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5.0.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5.0.tar.sign


Changes
-------

libkfont:
* Make libkfont public library.
* Add kfont_free().
* Initialize kfont_context->options.
* Тake the verbose parameter into account when logging messages.

libkeymap:
* Better error message on unsupported unicode value.

setvtrgb:
* Add hexadecimal file support.

keymaps:
* fa.map: drop high codepoint character that chokes loadkeys.
* i386/neo/3l.map: Add 3l keymap.
* i386/neo: use Delete instead of Backspace.
* i386/qwerty/ie.map: Add Irish keyboard map.
* i386/qwerty/it.map: Add braces to IT keyboard map.
* pine/en.map: Keymap for PinePhone keyboard.
* pt-latin1.map: Add Euro at Portuguese keyboards.

docs:
* Fix typos.

po:
* Update translations (from translationproject.org).


Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.

-- 
Rgrds, legion


