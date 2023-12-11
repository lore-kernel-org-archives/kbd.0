Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85256208DF
	for <kbd@lists.linux.dev>; Mon, 11 Dec 2023 14:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="mslueYzb"
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-a1d2f89ddabso553594166b.1
        for <kbd@lists.linux.dev>; Mon, 11 Dec 2023 06:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1702305241; x=1702910041; darn=lists.linux.dev;
        h=content-disposition:mime-version:message-id:subject:to:from:date
         :from:to:cc:subject:date:message-id:reply-to;
        bh=O/nsZpTFetovOJ+D031X285IYKZiS6A6QSZGm1PLtr8=;
        b=mslueYzbMx2/baHyyWbESFx2o+TvGbyrwiSbkwndzeyPaU57n8k05WbmzM3b41WRlO
         uVWj3YjGZkBspHEU0M9uj9wPEncySGZSMv9Kbv4Y5+H04ah93MOixLRmMDRqpywYn4Da
         zAycwCWCc9V4HSBM0IyNYXU+V+iNVsV9f+EhUjp+Buwa1gywwK/J6R54zSJxGND+IB7F
         RZ9YhyyOe0FFm3gyDU97EGgxdycpH5a27xhXC/9SC0CLQ82p9KC8nceJV/QMtvEyT9Xo
         Vq92IDVWfdQyGU+VobmGHAsmm9UAwNDppW51ALZ0Ke6nXFwdOFVS2rXsni/I80GFaw8B
         GPuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1702305241; x=1702910041;
        h=content-disposition:mime-version:message-id:subject:to:from:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=O/nsZpTFetovOJ+D031X285IYKZiS6A6QSZGm1PLtr8=;
        b=IHkGQbF9c4dxdWIusaNGnd9WtY4b7AvK6MirjFF36vxMJI9sPfYOOPQWQD4uA/WszT
         ukhbrBNrTDshoWvKNAyQyW9mWlq7TTYg6+gqw+sd17JI6PTGNLHPXl5xk9LS7JLhOIHo
         +iQIBXKiVkPUlE/uza4pM5PqVAMeg/cCtH82YOari6U7PE7pa0MSo8fizDidGo0a8fzy
         7gynoKh6XgcKPMzswaAABwvxUkgLp4XKw3rGmkLdHtudCyQ1CFI52B+kFVKwmtssu9sb
         SpjWKzl9fb0S7KMPepC9BMuprso/9IcPy/JZ17RYo2fMLoSmOP0KqxuZYZ3u2dDtddGM
         VdVg==
X-Gm-Message-State: AOJu0YzQZO/w00dqX18ZSsSG+nb0vbaj/lnngwHz1T4ObPLWwFifK8Rj
	nBt7YetU48L/RyhqJhneaQixR0DuqV8=
X-Google-Smtp-Source: AGHT+IHKZ9k7FhJrrI2t1qq4ntfNOFdnrU9sMW316T0xc1c0jGmHSd+94HFw82N6LVJ+y89W8+if6g==
X-Received: by 2002:a17:906:100d:b0:a1f:8b0a:f09f with SMTP id 13-20020a170906100d00b00a1f8b0af09fmr1953275ejm.93.1702305240646;
        Mon, 11 Dec 2023 06:34:00 -0800 (PST)
Received: from example.org (ip-94-112-152-157.bb.vodafone.cz. [94.112.152.157])
        by smtp.gmail.com with ESMTPSA id z9-20020a170906d00900b009c5c5c2c5a4sm4908667ejy.219.2023.12.11.06.33.59
        for <kbd@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 11 Dec 2023 06:33:59 -0800 (PST)
Date: Mon, 11 Dec 2023 14:33:57 +0000
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: kbd@lists.linux.dev
Subject: [ANNOUNCE] kbd-2.6.4
Message-ID: <ZXcd1VL4svvELGkH@example.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

kbd 2.6.4 Release Notes
-----------------------

The kbd-2.6.4 is available at

https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.4.tar.gz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.4.tar.xz
https://mirrors.edge.kernel.org/pub/linux/utils/kbd/kbd-2.6.4.tar.sign


Changes
-------

libkeymap:
* More fixes to avoid looking for keymaps in the current directory.

build:
* Use `AX_ADD_FORTIFY_SOURCE` to avoid redefining `_FORTIFY_SOURCE`.


Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git

Feedback and bug reports, as always, are welcomed.

-- 
Rgrds, legion

