Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:subject:message-id:references:mime-version
 :content-disposition:in-reply-to;
 bh=Zy39qRoCqVdSGDw64pD1ww+fq9CSp26awjC5/rOo5RI=;
 b=pFaqa0GZ012nTnjXNLlBA2rglYp1yqX5ww7sqolkGqpo5FadKtzkX2KJn9oXluw4HI
 8LEYPzQn53ruPQctIAGWIQ7NJjyFIUEo+hn/rO/4Nw6RQS5K7BheQEklVXOKEQy5eEHs
 E+UFHKdTpFhvHvenrREkIQpjBHSPJykDPVQqVpG+dR0zFCAnLX4p9Ij5+NmhpzIozn3k
 2rUP6pyskVBbZRQ/fMqn0ldZRzeN30sUmfoGjb0URlkHu8LJyd0IYD48IbZjI+ppJgIK
 RrdaeQDyfFfBPd40ZXRL/rIEQZJD9BhdBvCamdL/qH4dtzPBp6qwt+Y55rHoY997CeWv
 KXyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=Zy39qRoCqVdSGDw64pD1ww+fq9CSp26awjC5/rOo5RI=;
 b=f+1F1E+wmy7SYh0Bkc8idTOk7qqL1BlLgWc12X4ON2gQwBKBKel2StMekEqVXJdU/j
 9VyB8D9V8VBxcOyovI4qaNFXUQdK5guutKXDY+54LcaDJc6AKrl5j6bOvl4kftjMKxFw
 JHHoSt7XkcrtQS4s7HGy6dH2WFviJUQ30KZ/8cEC1SEGE2azmiTlsGbt6JxVWydcOwj4
 cVlYnQa0s68/xlvLRMe+FhYsz5sYcp1eLYcjiBVjkMLz82SysOjTlVtQJltJRAKO8LpM
 N9rQFguIUjQQus81yPaQb73YePgs5XiyLPpYtob14rvg0LRhRRh/FyUNL2lhE0qB44X7
 nLJQ==
X-Gm-Message-State: AOAM530GDEP+v92dlD+5s6z7eY9mek5v4c/6Cz7E4DEIvhXA/1zVBa9L
 hERO4tfwxSSUjhk4CTT0CQ6CjDNpgmg=
X-Google-Smtp-Source: ABdhPJy2qyuj/lZA5vlPVSyiqcXG2ZHO0d+PwIrgdrn51UsxwPzvXzXwb6WP9CilbFFTD50gkxDWPA==
X-Received: by 2002:a1c:1f4a:: with SMTP id f71mr8321942wmf.101.1616255943077; 
 Sat, 20 Mar 2021 08:59:03 -0700 (PDT)
Date: Sat, 20 Mar 2021 16:58:59 +0100
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20210320155859.6kf3voqe2z5dkrc5@example.org>
References: <CACnij5edOguVuJiYFvvFhfot1SCOAkegxg3gK+kfi7fW4ZDKHA@mail.gmail.com>
 <20210320092852.ydqqinnqfhuo3k5j@example.org>
 <a0492864-ff77-4638-91e3-2b0d5518388c@www.fastmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a0492864-ff77-4638-91e3-2b0d5518388c@www.fastmail.com>
Subject: Re: [kbd] U+f000 and above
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
X-List-Received-Date: Sat, 20 Mar 2021 15:59:05 -0000

On Sat, Mar 20, 2021 at 09:31:41AM -0400, Random832 wrote:
> On Sat, Mar 20, 2021, at 05:28, Alexey Gladkov wrote:
> > The keymap you are trying to load is not valid. The linux kernel cannot
> > handle keysym greater than 0xf000. You need to fix this and then the
> > keymap will load.
> 
> What exactly is the correct way to define a keyboard that uses
> characters in the valid Unicode range above U+F900?

Where is no way to use keysym above U+F000.

-- 
Rgrds, legion


