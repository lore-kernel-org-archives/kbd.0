Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:content-transfer-encoding:in-reply-to;
 bh=UvenfxXkZ4AHOyd/FKxKp+gF5SQ1AbAKjb6L9Wny6JQ=;
 b=mNxdNY6BBQOTIhNsK7QA/zes1Ov/HxfvCTJw0hY1F39OwIDjdAsvaIyEJF2sQHaroV
 gd0odvKwylZzV70Ym68kK+Nt1MkCJWa7/aAgOtZQYxRgKO3i1fMZ6vltsAvPVDdOY916
 kXmcf1pigBX42ddx1WjDIGtvu90tT5UBViYyjM9BhdKXL7w1K92NDhi+UofssjEAJate
 HEDn/t0IrCZpFANyihUz9Yanr5Fvd8BwAh4jTz3jVrmBZzeym7dHbuyfzJNg0zMldSL4
 TUhvbvBJOsRsv6MnCvBkh2pQc1NSOGmi396L5x2DdLU2SiW9gSdGDHY1AWAfCJZcnf4t
 ocYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:content-transfer-encoding
 :in-reply-to;
 bh=UvenfxXkZ4AHOyd/FKxKp+gF5SQ1AbAKjb6L9Wny6JQ=;
 b=s0sZVIVRp/3hGjtoYmY6V/+LDF4eaPIH4Jh3UpiVoo/XXTFJE094GsEgINu8cSPCGD
 JGYq+Aoecfsl7CIL5YMUdcGrlpoyrFRRw1wdQNsavQ3LZhYnUhEWjDbzbq8wY4HVzVZR
 YWK50cIVRi2XMD5TpAaUV8UHIdHq+vy0L9cNc+ICLht4SY/KuqqW9sp2ImZEhRV7NOpR
 Q/6ngekGPbKEWLPO5Bpa6bfEj83rOJvdIgxMcwnZfLKs1nYfwQLz2sbCanETeelV4y8k
 8mcf0XYX0guw5vO3LEJPSRI3WgiVBHPAZBu/hqiY7GBxNpi33A1e6t+wr+uIGuD4rKsb
 abqg==
X-Gm-Message-State: AOAM532WAmnn0Q4r82ER6bKElYdOYoU00rfhGLQH3gZPMOHrcPQW46vq
 zBMrINr5K5mA0re/9nh54kU=
X-Google-Smtp-Source: ABdhPJw/fCR29LFt2IfeT4ZgJaaz3yFYGh0bv1Ar3D92HltiiAi+VHYOQqn9GlSpPegCFLd2UJYe7g==
X-Received: by 2002:adf:fe84:: with SMTP id l4mr7778113wrr.377.1642865127438; 
 Sat, 22 Jan 2022 07:25:27 -0800 (PST)
Date: Sat, 22 Jan 2022 16:25:22 +0100
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Rahil Bhimjiani <rahil3108@gmail.com>
Message-ID: <20220122152522.2vk6rskxp6og3w4p@example.org>
References: <CABRGcNqyPjk9EJ2eS+987DvAfDPDHrXGXJo2v2C0Ya6p-uL0Lg@mail.gmail.com>
 <CABRGcNrHtt5whnA8cKZLHq9PkDU5xv-TUyVUzQvb2ZJh7eTTGQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABRGcNrHtt5whnA8cKZLHq9PkDU5xv-TUyVUzQvb2ZJh7eTTGQ@mail.gmail.com>
Cc: kbd@lists.altlinux.org
Subject: Re: [kbd] rename colemak map file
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
X-List-Received-Date: Sat, 22 Jan 2022 15:25:30 -0000

On Sat, Jan 22, 2022 at 06:19:36AM +0530, Rahil Bhimjiani wrote:
> currently it's named "en-latin9", requesting it to rename it to "colemak"
> as most distributions are shipping with systemd and its command 'localectl
> list-keymaps' shows map file name (en-latin9) resulting into no search
> result for colemak users.

The problem is in the localectl utility. Тhe utility must correctly parse
the path to the keymap and correctly generate the output for the user.

-- 
Rgrds, legion


