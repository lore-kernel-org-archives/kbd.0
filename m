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
 bh=2o0FDzLGdkdb2gdlDAVA6YxUWFGs52b81cSdFJwGbiE=;
 b=h7L8My4phMRU5/P/Yf/hB8CQwbZwzYRTMTocYppqIOhVUp00U0tQ6UbOvccP2UXgBv
 42b7XnCtoioyzk13RX55SPtWfKlQX4Kjzyc7e+htmFY4+LI1xs5vRaBL3NV7hYxkTDov
 UhoDZX4gN+/vyf815v+6kmfj4VoLPe2DSURK3RVq0j7gKY/cB8Upc6jTg1VaH422WO5P
 e+PCdA4Wtb+0hogmtNYCpN8fDv5/iflyYhJNa3seBNs303YguqV3vDmt0y97oXQ4d7Ku
 tZn7A56Jx3z6BHGtrT5C5sJxeGkdEjiHurmXLtkOz3h+79s8SqNlv9oTmLOQWBXW/vQ8
 4IGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:subject:message-id:mime-version
 :content-disposition:content-transfer-encoding;
 bh=2o0FDzLGdkdb2gdlDAVA6YxUWFGs52b81cSdFJwGbiE=;
 b=Aq6Bd14xDrewuMrVI50wDzklj5pr+uby1syzVyYjrEiIaOy05GCjQJzLFAWnCT4up2
 POMlq1O+35JT18KOtsleHG6fCK2iy+ZYlqNIhoqSsxPSEwhcm6MkdIbvwGv/SUCzmYU8
 VhdQdtr2RCtnu1JSxSkMpfPMCW+b7DyG5nD+8O2S6UDg+n3QBcnmD1yGeT7tScsVPbMV
 9dqaDeAgDoxH3Dqub6W5vqJdUuGQW7aGSbFy3afByEkGmt54YMJujNjAeH6Y9PYSNx3G
 PUHYNTpTZ21bm6rU2AY1EanUMdMIEkwetOGMZDKzaz5zCP4UNL5rF2oh0QZ1IMgg2E3U
 nkPw==
X-Gm-Message-State: AOAM531LyMkTa18IbQZyd61yGS3PQ+2b1jRfg9iLVscukShfwR/t29Qt
 MQUtvjLksk4AELupeQF1lc5TyMxswY4=
X-Google-Smtp-Source: ABdhPJzsLY4rySUytpyhZi0hxRdV+OL9janyxtxE6aCS9K9Y5AdK+KIsHFU9AP7dvh+Kwma1ZBo/yg==
X-Received: by 2002:a5d:5041:0:b0:203:ecc8:47de with SMTP id
 h1-20020a5d5041000000b00203ecc847demr19527714wrt.240.1647948603907; 
 Tue, 22 Mar 2022 04:30:03 -0700 (PDT)
Date: Tue, 22 Mar 2022 12:29:59 +0100
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20220322112959.z25e7neujdlhncv4@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Subject: [kbd] [ANNOUNCE] kbd-2.5-rc1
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
X-List-Received-Date: Tue, 22 Mar 2022 11:30:07 -0000

kbd 2.5-rc1 Release Notes
-------------------------

The kbd-2.5-rc1 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5-rc1.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5-rc1.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5-rc1.tar.sign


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
* i386/qwerty/ie.map: Add Irish keyboard map.
* i386/neo/3l.map: Add 3l keymap.
* i386/qwerty/it.map: Add braces to IT keyboard map.
* pt-latin1.map: Add Euro at Portuguese keyboards.
* fa.map: drop high codepoint character that chokes loadkeys.
* i386/neo: use Delete instead of Backspace.


Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.


Changelog
---------

Adam Williamson (1):
      fa.map: drop high codepoint character that chokes loadkeys

Alexey Gladkov (25):
      use upstream license file
      use https for link to homepage
      fix POSIX conformance
      fix some issues in scripts identified using shellcheck
      fix typos
      Add Gitlab CI
      Github-CI
      Add CONTRIBUTING.md
      man: dumpkeys: Remove enumeration of options from SYNOPSIS
      man: dumpkeys: Document a few missing options
      man: loadkeys: Remove enumeration of options from SYNOPSIS
      keymap: Fix typo in comment
      Add Euro at Portuguese keyboards
      Incorrect acentuation pt-latin9
      Merge branch 'github-pull-68'
      Merge branch 'github-pull-67'
      CI: Fix tests after pt-latin9 change
      kfont: Add kfont_free()
      kfont: Тake the verbose parameter into account when logging messages
      Make libkfont public library
      Fix dependencies in the libkeymap.pc
      Update general info in README and CONTRIBUTING
      Update and sort .gitignore
      Update github actions
      v2.5-rc1

Alexey Sakovets (1):
      Help command should print '-c' (lowercase) instead of '-C' (uppercase) for "the console device to be used" option.

Andre Schmidt (1):
      Add hexadecimal file support for setvtrgb.

Anisse Astier (1):
      src/libkeymap: better error message on unsupported unicode value

Cian Donovan (1):
      Add Irish keyboard map

Fabian Vogt (1):
      libkfont: Initialize kfont_context->options

Jack Rosenthal (1):
      keymaps: Add 3l keymap

Tommaso Bonvicini (1):
      Added braces to IT keyboard map

Valentin Herrmann (1):
      data/keymaps/i386/neo: use Delete instead of Backspace

Vitezslav Crhonek (6):
      setfont: propagate error exit code
      libkeymap: check get_sym() return value
      libkbdfile: fix memory leak
      libkbdfile: make sure there is space for terminating null byte
      libkeymap: fix memory leak
      libkfont: fix memory leak

ahmogit (1):
      Document -f option, per Issue #65

-- 
Rgrds, legion


