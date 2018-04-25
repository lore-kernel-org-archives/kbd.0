Return-Path: <rrandresf@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:in-reply-to:organization:references:date
 :message-id:mime-version;
 bh=YDDlVC2ZxuargIfDSdjcNecQ1iRhmNKONw3gJMdTIcY=;
 b=EnnXMsa8QZh6wuXI84H425qlfEdbggJSoi4/hQhwjv8FOqMrBSwUFURlnkV0xxXDp9
 z6YTooryObOqjKjVQC4IbMO+04B8GtySU+SiEiWoB8kDsH7Kj6auxdeDjDjXv2AIZ1UB
 iHWbw/LKhxVCCQO65pb/czWp7yHpfmLInBvvFjHfbVyLlf6jaRKdMe/6dkM6M86ljJtY
 RiKPks0JAJ/dbbKRxVGbvnBAN1v67osyO/44SHLBtmLf0eKYyKI8QpOfu3+g5zvGUzIo
 fxUx2vDhkG4vQtl6QVwe7wUWet6UMtYy2HjtKwuTy87G9cdx5u6buAseuBIlR7kZmR8L
 gHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:organization
 :references:date:message-id:mime-version;
 bh=YDDlVC2ZxuargIfDSdjcNecQ1iRhmNKONw3gJMdTIcY=;
 b=I4dGYx0FvitlW14PRSgkc7E3mUGsXdeHIPTQNEZAfVJMJOPANyd8yN80mRmY3cR35k
 Zjp1s6FmWOoBCQXG9OY8b3rrGctjfyNnex2rZrjIYyjWW15sV21mAh0+QjBLF1j/RYcR
 Yj+BaO006R33XDegbq4c/ieAE7IBkEVNgYjG+rIlrl+XjendxBvX1YMmQPJObLARFPhY
 zyuTmtMIKQBI1EBWU8eCDWtw6o0OBDmlBwAp2zZACKsjK50zV8RpQUx4HRvoSmeo2xWh
 9XiZHbeXpfcrgFiAtmhOPYgfry8r0yfokVDHioIzhFPOKmwpNsQxUatbAzRwz7Cl1oSz
 DeqQ==
X-Gm-Message-State: ALQs6tCT5h0vbvC9HNcFCLLFQk/cO+cM09Mut+cWOLENjpcr15eMt5qL
 7hrwqzgFNM7PnJ7LgzVQQ5iGrw==
X-Google-Smtp-Source: AB8JxZrqM4By3w1q/XI2Rvuee6r+iytg59ILvOq6myal0nLG8s56tOKIl0BxMDf9TezSQWjqeVJ17w==
X-Received: by 10.176.49.150 with SMTP id d22mr2252813uan.51.1524685726503;
 Wed, 25 Apr 2018 12:48:46 -0700 (PDT)
From: =?utf-8?Q?andr=C3=A9s_ram=C3=ADrez?= <rrandresf@gmail.com>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
In-Reply-To: <20180425190414.GD4066@comp-core-i7-2640m-0182e6>
Organization: bien.comun.org
References: <86604mx9uc.fsf@gmail.com>
 <20180425145358.GC4066@comp-core-i7-2640m-0182e6>
 <86po2nuxav.fsf@gmail.com>
 <20180425190414.GD4066@comp-core-i7-2640m-0182e6>
X-Attribution: INKA
Date: Wed, 25 Apr 2018 19:48:24 +0000
Message-ID: <86in8fxe2f.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain
X-Mailman-Approved-At: Wed, 25 Apr 2018 23:21:34 +0300
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] kbd 2.0.4 issues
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
X-List-Received-Date: Wed, 25 Apr 2018 19:48:50 -0000

Hi Alexey.
> This commit should fix the problem:
> 
> https://github.com/legionus/kbd/commit/7e665ed238d01917e40430680b1181c668772756
> 
> Can you check it ?

It is working properly.

Thanks. BR

