Return-Path: <rrandresf@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:subject:date:message-id:mime-version;
 bh=5NPjX2akYnp+ZnrC41m29TlNlJVsqz+o8UKxaLVoIUE=;
 b=dkWCjOLPYgD4aU45RmwdJLymRZuqwoxdazsV9Z+jlK3Xs+XTogRoIrJVVz/2nr5sp0
 /2ARc/BhRMDnRBzfnWM4QYmSAO/LESY6fOUkC0+kjPTLtA8ZOq5EEaJ3LElMT8SzfmH7
 Az8KLPSfF0wYirSwlqg+p3HBOyEUVsnIueF1tjFOWmjTVg5CU94p5KzOhH9N+4pLUE2Q
 H9V8RxvjlQp+Aor8UrQOQeeZotPJrSChYqmZ0JSGdkUFzzSEPTouJEuWblX79QgZ9+Bp
 guh+Jwk1p/EZiC6Udls7iWYJy0s2lRGpcNW/Uj0tlKKBlm0Vlxpaw6VccbmGVp83x8K8
 mDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:subject:date:message-id:mime-version;
 bh=5NPjX2akYnp+ZnrC41m29TlNlJVsqz+o8UKxaLVoIUE=;
 b=i4XXeAbDRgDYtoxtWIF2uDHzIoxhqe3Ms1hExzk/JOqan9qdbV1GgzNuIMmoQc0E/p
 1aWdIPAUPBHt9RcFfjd87q5ZHGOZH3Ks969Puu8ohdQ4foJq4TTTu4nu/Dcw/IIyHbVf
 1z3SNLK8HBe46tKZENhVxFB82dsE6k1k8peOF0SgzcympzuCWN2EeEJ7CPtzI2LY1a6l
 0GW93YE0VJkOiS78ZN1kWQf43HpVZx5NmP39NRXyii9IWZpddm19VOrN87iKcy/yK/pM
 ortDyXwRAbS40rwwKQ0cNUCwtOPw2LRfbduSqsxtSl2spCcBIQKL6c3+GOpt3bMHzTwr
 Ouzw==
X-Gm-Message-State: ALQs6tAVm/onPnCtDYJCUj6qt32LPHqVJoBH/sYku5DqO4nWT9ambvrk
 P3RNEBW1nn1hWF1GYM/znNJr/A==
X-Google-Smtp-Source: AIpwx49tRmrWr5T24rNYSVVwdZrHpAuiauauBnbnVYqnEHZ+XeAQqo11cz/THRgt20x7o3qlqIX7Kw==
X-Received: by 10.176.16.218 with SMTP id x26mr7786837uab.54.1524232432934;
 Fri, 20 Apr 2018 06:53:52 -0700 (PDT)
From: rrandresf@gmail.com (=?utf-8?Q?Andr=C3=A9s_Ram=C3=ADrez?=)
To: kbd@lists.altlinux.org
Date: Fri, 20 Apr 2018 13:53:47 +0000
Message-ID: <86604mx9uc.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain
X-Mailman-Approved-At: Fri, 20 Apr 2018 17:11:53 +0300
Subject: [kbd] kbd 2.0.4 issues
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
X-List-Received-Date: Fri, 20 Apr 2018 13:53:59 -0000

I have just downgraded kbd. Because with 2.0.4 I am having issues on the
virtual consoles when i do:
nocaps
--8<---------------cut here---------------start------------->8---
alias nocaps=' dumpkeys | sed "s/\s*58\s*=\s*Caps_Lock/ 58 = Control/" | sudo loadkeys'
--8<---------------cut here---------------end--------------->8---

and also when i do:
modelm
--8<---------------cut here---------------start------------->8---
alias modelm='sudo loadkeys dvorak; dumpkeys | sed "/\s*100\s*=\s*AltGr.*/,/keycode\s*101\s*=\s*Break/{//!d}" | sed "s/\s*100\s*=\s*AltGr.*/ 100 = Alt/" | sudo loadkeys'
--8<---------------cut here---------------end--------------->8---

Is that a know issue?

AR

