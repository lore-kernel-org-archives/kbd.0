Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687355544; x=1689947544;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=fSY5YiGM1k4SeS+JfFEyBrzwJ2A9beTq146rrkoIUtU=;
 b=NzQDfUhgxzFjClJGKUXCGHxmOLxXSd/P5lM49Nv2By2L4y61cdYxofntt9l5XAb8si
 jU3yG4iCRj2LJmuqyBDm34OGLkABlQU/eidQQaXMRPZZT/qRzfUpL7HisoNQPPIZc+p2
 v/bUUsfyYFdshLtI3Gr9q1tGJa0VQ0qCJZS/i/LaWQGo+P6jWTRPjqD5Qxl3M/8h8b+7
 FMHi4rEQtCIQMVX6kwI6RtxHImxXLE8e2W8t6T2TWKzH3edBYVZosCAsal1EwKpc23Fd
 mx9mCHAIOPSMttEGqh5BT8Skifij3DrcYr6zw1CJQt4trEEdejKwtQf945WvkNm+PbYQ
 j4QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687355544; x=1689947544;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fSY5YiGM1k4SeS+JfFEyBrzwJ2A9beTq146rrkoIUtU=;
 b=bUeRQlQOl01EMr3uhyW7TrYtEARqhxZAR+deGVYzt3GwhRiFnq6z3b6xjlwIC4mkjP
 FhfWp2MGDsXqV5JeFgnaxcN5xCvum2WC4LVawYqVlLHmmfN3Y6lL+ds8KkyFKJjEr5Vu
 X9fuJBIY+pXj2u0NGbfWs+zBFdtD/2XLJi7NVQyq0cRYoAz+DgjWarlx2SbGMKk1J0Eh
 gscbl3ctM3eRLsr3HUU3KfpHKMn7V+1e5P/mNGJpK5kc9TEWwJaj95nrdKumQe7E4QR8
 NFtfbESVAw/gsjWjAt2x7+46HgSm6Fd8TYRMZ3owGVwXMG8zWBI2sFaNTHQPeRWpPEio
 qyhQ==
X-Gm-Message-State: AC+VfDxTw9L2cNbyf67PSrWKTlZjo7g/OGwHO2rWLL7vqkQZbIY7+lak
 uIoItWXI/vvAjpOsKkco87voLBfastQ=
X-Google-Smtp-Source: ACHHUZ6JLmsj+o182F9n5Q3bC2aH4YYp3f32M2g+Pn3o3FCejqL+BvUi0oj3VzKJktD8qxMJl7eg1A==
X-Received: by 2002:adf:ee88:0:b0:30e:55ae:c69d with SMTP id
 b8-20020adfee88000000b0030e55aec69dmr9134217wro.45.1687355544322; 
 Wed, 21 Jun 2023 06:52:24 -0700 (PDT)
Date: Wed, 21 Jun 2023 15:52:19 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <ZJMAkx18nXsMCEUF@example.org>
References: <NYLm92H--7-9@tuta.io>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <NYLm92H--7-9@tuta.io>
Subject: Re: [kbd] OpenRC - scrambled early boot messages on console with
 kbd-2.6.0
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
X-List-Received-Date: Wed, 21 Jun 2023 13:52:27 -0000

On Tue, Jun 20, 2023 at 05:10:56AM +0200, stratus@tuta.io wrote:
> Further details here:
> https://forum.artixlinux.org/index.php/topic,5585.msg35174
> 
> It seems to originate from this commit:
> https://github.com/legionus/kbd/commit/179c45f191b2d1db934ff7f9ea0df202411a78c1

Indeed, this is very similar to the problem that I have already reported:

https://github.com/legionus/kbd/issues/94

As far as I understand, when adding support for tall fonts, a regression
was made in saving the font to a file.

-- 
Rgrds, legion


