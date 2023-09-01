Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E82CBE66
	for <kbd@lists.linux.dev>; Fri,  1 Sep 2023 14:11:52 +0000 (UTC)
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-76f1cc8022bso119006985a.3
        for <kbd@lists.linux.dev>; Fri, 01 Sep 2023 07:11:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1693577511; x=1694182311; darn=lists.linux.dev;
        h=content-disposition:mime-version:message-id:subject:to:from:date
         :from:to:cc:subject:date:message-id:reply-to;
        bh=uiA2wqk3nRSXRdhZywDzCQxMUeOpJfVmkUytwKxoUCw=;
        b=eQZYDLrdOyxSgLQyB7zLZVzf+8yBAStIe3zvPGwEpeWxVfq6/XAgl5pwkflVA+i5fJ
         qsMoaHbRvWPXikWXewJw2rl+S8DsD/9ZkDVZMnO6KE4S87WmZ2NAe3N5etmivZzLWL8p
         U08/teEJvK78C5jcadp9bkdwGIRBOxvEKcCbY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20221208; t=1693577511; x=1694182311;
        h=content-disposition:mime-version:message-id:subject:to:from:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=uiA2wqk3nRSXRdhZywDzCQxMUeOpJfVmkUytwKxoUCw=;
        b=cFQ4ix4Fs4uDwo+y0BTaPQgO8NFzqP+ZBwB2WbNei0dw/pRo6mVzPd3r0XmNy0izCt
         UgMJMbWQOpiJIYndJ6jK2ROXTm3tUBK2UskJljSINDTqQjkUUSNmvHjHFFOGOxfQSRZv
         BTSsNORPglFALdnPUddoS5Hd2ovjoIavlLSUdc7aNC78OogZ3gT9NIH73pULBVqkKgLN
         vRwUYgB6aI7mYFkviGyFJccSlCiJ+2y1kfZkqlkmpjthYkw9dLEoiEVeQtuD1GE0NOpl
         82sfPMNMjjje/dHzM0XTppkzF4Y8sZKqeSlkjLEuGrPI8gC238iykGd4vFsMLY/QP9lm
         vYSg==
X-Gm-Message-State: AOJu0YwyXix6Xc88gJMfl0VX+4dbS3+rW3BWOlfRU4NUx99sT3Gx+vE2
	GeoKwiAEoaJy2BnaJV69ewnUT+FC6rXyynPlK88=
X-Google-Smtp-Source: AGHT+IHDFmHx2wMPSj3qg9S01IcheGIy+qNqkgJZXHvEq1ZxgoErbMacNBZZPkeU9NZv0ayqYZXSQQ==
X-Received: by 2002:a05:620a:4712:b0:76d:a00b:84f8 with SMTP id bs18-20020a05620a471200b0076da00b84f8mr2990857qkb.57.1693577511645;
        Fri, 01 Sep 2023 07:11:51 -0700 (PDT)
Received: from meerkat.local ([209.226.106.246])
        by smtp.gmail.com with ESMTPSA id y22-20020ac87c96000000b00410538a2e74sm796173qtv.16.2023.09.01.07.11.50
        for <kbd@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Sep 2023 07:11:51 -0700 (PDT)
Date: Fri, 1 Sep 2023 10:11:42 -0400
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: kbd@lists.linux.dev
Subject: Test delivery to new list
Message-ID: <20230901-enlarging-elk-693139@meerkat>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hello:

This email tests delivery to the new list and verifies that the archive
continuity is preserved.

-K
