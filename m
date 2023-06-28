Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687948419; x=1690540419;
 h=content-disposition:mime-version:message-id:subject:to:from:date
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wHoQkIjzPmWaNfHMQmK5KKKr9yU6y1efIb2TAWD+85g=;
 b=RErYKwLpM7K1hmZeUCIGyr23nNJHk1xLXGkdYUQPdMUL8m9Tin91htfaH9P+aFBDXn
 0onXLynKPxqIm28v21aAEuZS53UNpYY/BS1ZvMDHeAD41Xn1jvOzeBlyxPjhdBwsEEXr
 aA5ECbDYOAsSXMrFefCkWB/oserRnKMY9hk0gKk5DXxEuSRSOznykLtck++X9hcmu3Gd
 ATe2veJnYeBChIkWfpkhmtHuubW7E1LQ/gq0r+7yrv89Gmxn0TyWheSoNC6UjE91pWMG
 JBn+/peMtO8aqMqO77cY2JffEYZKjO0YZkblssSPsUjw/3e4592GXdPG3fxs0cBBOdCb
 wZFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687948419; x=1690540419;
 h=content-disposition:mime-version:message-id:subject:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=wHoQkIjzPmWaNfHMQmK5KKKr9yU6y1efIb2TAWD+85g=;
 b=eyq6YNJvEAsw5Q3LeZfGyUICDxao/PUpYMsdcpUdqmXNWi2ULzu/aZizS5Aa2o9AGl
 53op6IQMbjsZvWMYv86yyZM1MRpRaVu+b/jI6Cl8WY1mVtJBtnLoN30syx94qbvSgIzt
 qZ1CbFpYIlWsyLLGUmeJ09UBSIN07bBDJm7eygLdDtfVJvvNe+pLcpJKr5/hhAOew4b4
 yavwhppaHUvR7r+JJIAA3tVAaCvr7oHjsoRI2vajGJtzDNLZR/w5D+vDh7kxoK66Q/yP
 BmJvFrfnVdEV8jfgzi1GrTvXBllHjrSAzO9sLYECu6evcl3jPh0g/TgsUsCQAcdCma/i
 ourQ==
X-Gm-Message-State: AC+VfDxqj9x3E1rWLY4XnZ7nBfxSwUyYGu6t2vvN9eTqXE4lLdKP8t1+
 bEbBGcyzYh+uSOB/q1WlKy5ztLhpvT4=
X-Google-Smtp-Source: ACHHUZ4ungWNc3ujFIfyMhJWpdjTnnrsZ8aPZ1Q0NPkNoNhz5LK48Vp+KGVxZrWIilhyiVTz9TcdIQ==
X-Received: by 2002:a17:907:169e:b0:991:d9cb:247d with SMTP id
 hc30-20020a170907169e00b00991d9cb247dmr7565722ejc.57.1687948419520; 
 Wed, 28 Jun 2023 03:33:39 -0700 (PDT)
Date: Wed, 28 Jun 2023 12:33:33 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <ZJwMfSmdL7BMNODE@example.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.6.1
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
X-List-Received-Date: Wed, 28 Jun 2023 10:33:42 -0000

kbd 2.6.1 Release Notes
-------------------------

The kbd-2.6.1 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.1.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.1.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.1.tar.sign


Changes
-------

libkfont:
* Fix font saving from linux kernel if KD_FONT_OP_GET_TALL is available.
* Respect font height when writing psf2 header.

keymaps:
* Create new 'mac-fr' layout for contemporary French Macs.


Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.

-- 
Rgrds, legion


