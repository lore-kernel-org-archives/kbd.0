Return-Path: <audobra@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:subject:message-id:mime-version:content-disposition
 :content-transfer-encoding;
 bh=ep4QgsxdMJfH4Wap40tsZUcIrmVrErbpbsleNZZf8Po=;
 b=hzpgVOrmhQZXD5wg/7+5KVyAAMeYMneZHUcGh62CVj/4ITVQ3rsTpAR0em1OxR9X3d
 DIfMhhpLiP6alzTbjlxCEd1tJGaivM2v1gkzLfepIRwKN3vU0BU+6abHDh1MPw5tDfhG
 Yg+DTRPNg9Q0/eniJ+Feu+ASOQv1xmNd9ZUGoBwC/h7fmgftfUrlwUXtFg37voS8XKC7
 zXAnKhxACloq/DwvOGOelbOzGxCoN5i6RfkpT/u0yDCLX1wJpWZ28LYtvsh8SJY5bwg3
 bRT9MuVFXYaPkZFUqxrYxE7CKE8dtUnS3De9o3tLfn3AqsdaKGejQggzE+1oZUHjihSr
 znpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:mime-version
 :content-disposition:content-transfer-encoding;
 bh=ep4QgsxdMJfH4Wap40tsZUcIrmVrErbpbsleNZZf8Po=;
 b=a9igQE1vml4dQRP7su+coMTJrHpgqxMHNYwq8SQgtUjMO7urUhYbpsFtIY+NzYEbLi
 sm2mXr4Wn4h4jXREsvt9IZUGUzntZYeht5etKdH2P/WMkWIK1IYjpVObjU/QCls/ydwu
 DP0iUtn45QAdzYTJs6KFP5dGkQhvgzhcq4u94Qc28Ww9QQ+WvJgTrvfIb35atT/ESRMy
 132xWzdNJu2abX5B+eg5dH6Ch4xHg5uJs3uWfFJH5jof6CXvzLiqUtAcB/rpU2i9SWkf
 gU7voGSi/bOQOkUHNLUWDABPa9OF62XgVM3mt9Ty5pcdqZIVXlPgCn682j7Xtyk6752O
 NJhA==
X-Gm-Message-State: AOAM532NYJOKOZIBEL8DXWIN09r3N38oB0d3TRfosF7AlGUJabi+QSO5
 h3I598zTJYM63AbCtJ8ru6oabOY6xJY=
X-Google-Smtp-Source: ABdhPJyS4IAFA1BLpvYLaLtOdIJliK9W3Lbq/nIqp5Zi/KN8QNaCNF83EJeWIwz+REEqcSvUdM5/+Q==
X-Received: by 2002:a5d:6581:: with SMTP id q1mr10880289wru.360.1589646012276; 
 Sat, 16 May 2020 09:20:12 -0700 (PDT)
Date: Sat, 16 May 2020 18:20:09 +0200
From: DGSJ <audobra@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20200516162009.GA8332@i7>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Subject: [kbd] Plus instead acute accent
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
X-List-Received-Date: Sat, 16 May 2020 16:20:18 -0000

Hello:
I'm working in a customized Linux distro for Raspberry Pi 3 B+, in 64-bit
architecture, with a Raspbrerry kernel, version 5.6.4-v8+.

I'm using to control the terminal kbd-2.2.0, cross-compiled from source, 
and Graft as package manager.

I'm having a problem with Spanish acute accents in vowels. If you try to
write an acute accented vowel, for example á, this is what yo see in the
screen:

$> +a

It is to say, the dead key is not working, and moreover, instead of the
acute accent, the plus symbol is displayed.

There are other symptoms of the misconfiguration:
key    ´¨{    displays    +*~
key    `^[    displays    '(circumflex s)º
key    +*     displays    [{
key    }ç     displays    ]}

Fortunately ñ and Ñ work fine ;-), and the rest of the keys are ok.

Here are some details about the console and the keyboard.

- Console.
It is an interactive login shell invoked after boot with agetty, I mean
it is not a GUI console. The framebuffer supports graphics. 

Regarding the environmental and console variables:
LANG=es_ES.ISO-8859-15@euro
TERM=Linux
FONT=lat0-16

- Keyboard
According to 'kbd_mode' the keyboard is set in Unicode mode (UTF-8), the map
is es ('loadkeys es').

Well, I think I've missed something to make the accents or the deadkeys work.

Any help will be welcomed. Thank you in advance for your cooperation.

-------------------------
Daniel Gutiérrez


