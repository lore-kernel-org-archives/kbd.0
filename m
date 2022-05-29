Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to;
 bh=y1yMu2+n3ZYneIWmEBprSt7Rjcw3dqkePZgNPMYioXI=;
 b=ZrvD5PeSYPJeawZOeBAUjTcDnNFrR42V0cOAUfFUyx5RGmrq44ize282JyWSz4I/uA
 hZ13ZDqutdO8ucXViVzpQCwGW1VQId2zZM/rNmY/EbW1U4Gp95vqhbb/vRtsc5YjGuTB
 QVlIa/0WOoyohJLMg2GZtSWdnfX+c8ecEGilifiTRurUaO+NvVl275LtZ3wH/0VFU5db
 lw190uib5+FPUz3S0OROVQ+L++LNjlunPplf/Gs3UxUDn3PNrdaKj9A9ns2jF21Wl9Qi
 4+9WGDMskzpW5MKVKrwZWmWMU3Y175HaK793OQXRMHMWrLOE4RGl/87blsdoqEAf/f26
 rxJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=y1yMu2+n3ZYneIWmEBprSt7Rjcw3dqkePZgNPMYioXI=;
 b=zIEB1rVZddUwRgTpSJKiFCZI4nRu8bEIMCnuJbM6Ojdq8mrABp6C92Gqm0XylNocUG
 KH6rYXCu2DX5z+xwur7dRfjI6FQJTXnHevCkk1Rk0D8lgYedVnW+Atje1BbnO0rCbOxS
 t5wnEmC36tFwFTdgXKOQuQZDn/W/xQ3NWHSIA4OhE++wTdNAVxDQRvmpgsGCSh0VH+FF
 yAoopvQu7VkOnnKM/XudEut3WOHAmU3FA4e5Wb3N69hF6msJBj/vxuUlgX7r0In/v3ig
 4qu50LFdq7bYa8LZI9OYSgClrUUvf0tOWYiaQIPca2fhvDYH/3FSOzjB/vlkkJPBWiRw
 DHgQ==
X-Gm-Message-State: AOAM531QVDSeVoGyYzj3bnzeFqdSpCVQqPiVerKvNHuU5IBNM904LeC6
 aKhIYP862+jyA4G7jV74UzNvwW/Ifis=
X-Google-Smtp-Source: ABdhPJxFI7GvDz+aEnayYgz5LEkztN6RJaocMuhd9EklMYM1MxZ5H2EswyG3dtBnObY50RfyqKyqfg==
X-Received: by 2002:a05:620a:2888:b0:699:bb36:40b2 with SMTP id
 j8-20020a05620a288800b00699bb3640b2mr33964031qkp.135.1653821022071; 
 Sun, 29 May 2022 03:43:42 -0700 (PDT)
Date: Sun, 29 May 2022 12:43:35 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: pthom44@live.com.au
Message-ID: <20220529104335.3tjbc43kmxiy5wu2@example.org>
References: <SYBP282MB23822FF4083EA4671C275EBEF7D49@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
 <20220528154057.2zva3pnrusnlcgdz@example.org>
 <SYBP282MB2382C0C81F4095C6FECAC69FF7DA9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SYBP282MB2382C0C81F4095C6FECAC69FF7DA9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] PPKB map file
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
X-List-Received-Date: Sun, 29 May 2022 10:43:56 -0000

On Sun, May 29, 2022 at 01:46:01PM +1000, pthom44@live.com.au wrote:
> Hi Legion,
> 
> I have made some quick adjustments to remove some comments that I left.
> 
> That is a good idea, I did update the name to reflect english qwerty layout.
> Would that be a suitable name? The file location you mentioned sounds
> suitable to me as well.

If you assume that there can be not only qwerty keymaps, then it is better
to make it a subdirectory, as it is done in i386.

In this case, I suggest calling kbd/data/pine/qwerty/en.map

-- 
Rgrds, legion


