Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=date:from:to:subject:message-id:mime-version:content-disposition;
 bh=5X4meb8nndbSCv4nIErMWzKciaqCaV3ihN1aPYJjOsw=;
 b=h2fXPDoADbzdRArpTmWdwcjyQWaa3lpAmwoNfHN+i7JXvOXrkq7t+4VWv4aKMtNKwb
 aDBdbSd4q6eqhQzE04j7d3clo6uqQoKorsAO7GjeqMShGnpEBAWT6cgVMOjChTzwhWkt
 V90CiWpgvKIZApgjJ5dE4Hdp/iFPVmAwxOQonufu3zn3q+9OLkk3duU91+4Bx+ON3O0I
 FHDBnAUHzjkWzLHyNn2HNUHe0jqRp5NWKEhOzJRGvZapZIVmywfsWvEG2hLc/iVtypkr
 UxWyOQeS5S3r2xCJG1B7TyfC3ClxWeS5XA7vZvJAeWCCC9ulvKYLAiwMOfRyNXJnoUoG
 kuJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:subject:message-id:mime-version
 :content-disposition;
 bh=5X4meb8nndbSCv4nIErMWzKciaqCaV3ihN1aPYJjOsw=;
 b=GXysNvFVb4SakACbtI+CtsJ1NxJbwtW1dr6kCw8wUuxpaYGIc+wKWSQQIqgKIJF7SX
 RFqKQ94Uv3sTgcyzdp9nkbHFUdv+VDnsKLFxZBBRVaoepXpD9PXBy++Fs/xeVN9MGpQ4
 jVApDDVKtdPugDs8bywPOg+mshUsOWogIOrfN2StRU3wFwb3mG3+pwk0/7jeV5HbNoK9
 wF1X8rgXRJM/eABP/pdVoVI2/bhBAduiYlhdksjdLbS2p9J6VgsLHsv9aNfVcqb8HPcC
 tkp7Tx9LxjV7nFgWwd1V7mbkfkC9iRBhN0Ii5Ur3cPytMBUvQoF6JcOsb1fkKdd6C7DU
 4+Vw==
X-Gm-Message-State: AJIora9zkXmXKuAVFEtnJG+ESOlHCjRqrmTQpPv2HSOJASp72sUYVWWp
 gSsyTH2RqxlJm1gIwXjnwINPvCmATRs=
X-Google-Smtp-Source: AGRyM1sxk5pIiNZZGHhshzdM5LDNvIPT1J8rAir1BtRlQtCiJwkQbcMfXBupYmt1gdKmJTPIc/0TOQ==
X-Received: by 2002:a05:600c:3505:b0:39c:93d4:5eec with SMTP id
 h5-20020a05600c350500b0039c93d45eecmr5825451wmq.179.1655398119016; 
 Thu, 16 Jun 2022 09:48:39 -0700 (PDT)
Date: Thu, 16 Jun 2022 18:48:34 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <Yqte4rQPPAguNJ70@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.5.1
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
X-List-Received-Date: Thu, 16 Jun 2022 16:48:42 -0000

kbd 2.5.1 Release Notes
-------------------------

The kbd-2.5.1 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5.1.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5.1.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.5.1.tar.sign


Changes
-------

keymaps:
* Fix pt-latin1 failing to load due to euro2 include.

tests:
* The tests do not depend on the data in srcdir/data.


Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.

-- 
Rgrds, legion


