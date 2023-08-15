Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692105392; x=1692710192;
 h=content-disposition:mime-version:message-id:subject:to:from:date
 :from:to:cc:subject:date:message-id:reply-to;
 bh=OdmCXV+x/mKpucz2w4GS/cs63VgFax1pTWWt161tTwU=;
 b=fs/R9je961pNABh6JaglhGPmdq90ZYJznSiBz0Y5D3bm6LPKyvUM4O0m2sPFbmwuvN
 6/2WUT37RUPxgcMPK4KyvJRYxZ+Dwtnb9+c7f4jiulO8V81uQjkPD3BEkbbtU0HCKHqn
 kyMhiSvF+cK5lDgkxBV0N4tMjizu1nMY0IUNLUHEmXaOstwJWHg/wneP2OuaNF1OoEWa
 /AxI3ts4hq9Ee944QfvzXm0ke8+zPAN0UvJ61kwvmw5FPdmA7sEpDKT86iW8VIILPX30
 yPwInjqDtAmppcHc4eESfzKCozds1ad9jqnmt1Sz1guZ6Hl2E+b5yqGHS+dJ77KLaKvD
 kDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692105392; x=1692710192;
 h=content-disposition:mime-version:message-id:subject:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OdmCXV+x/mKpucz2w4GS/cs63VgFax1pTWWt161tTwU=;
 b=CSr8gKJdl32sfQGUGBl4ej0jAv+fTrARvGeXSbsd48nZJ1ZkAjZ+pQR7MrmptsraRZ
 P7qvop1huXuPMJ06eJpsaB6vIBxFVAltqvgHbCS/NMwDa/S2NFx7aeYXxZ3qYTNLkPUw
 oIEfaMwxzV1ICthe0PZ05JAz8CF6nxiu9dIkuGGneaU0a8Y17gKwIFajPhKesn15Nnw7
 l1tixgs11ei+3QDZE4Luz0C3SssdnjqQit+mt8Pj1sZ3hB6lTU7hUAVg4TI+vqUzllbO
 a72khN2VTtOgNHHqpF/ZSLZa+1QZs4MQCJiRWDIcss+QYnB3cUaHcAAX5hmSfZYOwiu9
 i/og==
X-Gm-Message-State: AOJu0Yx5Wze5VsY0EGQcpVN12s7fEQ1xSH9qVK737SHSYLzgnNxo6Xb8
 yH8OVj+lECU7lMURpVbGlmR7S4DyXoA=
X-Google-Smtp-Source: AGHT+IFUD03ZKoBDuK26/iwryKEZ2fBsC8ezFgpPdty032Hr1ulK3FLHzexK2IzhDZf48qCy/NcFAg==
X-Received: by 2002:a2e:9c12:0:b0:2b6:e958:d03 with SMTP id
 s18-20020a2e9c12000000b002b6e9580d03mr9026586lji.30.1692105391964; 
 Tue, 15 Aug 2023 06:16:31 -0700 (PDT)
Date: Tue, 15 Aug 2023 15:16:27 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <ZNt6q3R+e0QIGjGX@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.6.2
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
X-List-Received-Date: Tue, 15 Aug 2023 13:16:35 -0000

kbd 2.6.2 Release Notes
-------------------------

The kbd-2.6.2 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.2.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.2.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.2.tar.sign


Changes
-------

loadkeys:
* Don't look for keymap in the current directory.
   
keymaps:
* Add colemak mod-dh keymaps.


Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.

-- 
Rgrds, legion


