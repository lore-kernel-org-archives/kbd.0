Return-Path: <ruben10post@yahoo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.de; s=s2048;
 t=1642102747; bh=YpxCROvkglALqFSshCmBFaGoqPGPMLq7FV5j9wu++LI=;
 h=Subject:To:References:From:Cc:Date:In-Reply-To:From:Subject:Reply-To;
 b=r5zZD2LLDfByVDBJHzJR2nEg/z3lGVl9kAUSgGXAz0XD51XYQ9YLmLlHRs5uZb4IzYitXmcUxXdxHQ6nmQZ5XjgIGY+yiAGGxf41CEuyqkkANVqWXg4md/3/4538ZSZcJL94HQConO0PlLB3aR0/nDNHqSrZEU+ubiZa5+FEJlsE2eUlCGn8QVF0d2bQw+0LcMV1b7WuLs8NVVR8yTqMbZC4RYjOg8dji8DAiOrucnmaSIK0SQyP7/2Dz9yktQ5wBmaboHRHOPK4PL4aan0z+9qlE2c1hwKxBOK+DHRsDA9juxouqeiryWXCXLjEmpL3lEqQLN53vCZO7TUNzl3j4w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1642102747; bh=BarO/GrzZQEvN43KJOSxABc8kLmU9vsIN5TPMj2reaH=;
 h=X-Sonic-MF:Subject:To:From:Date:From:Subject;
 b=Fa8dNjFmcJlGXZBlUKM/xteGF4Ucc1bO1XpCFmRu4SOkfkWdxpqXi31rUVgJ5wvieeJWinAlPM0457bVvNdqtrJEwkMiipdcg21mTsOqhkPRUWxmkaW1Wjz6W955CDJqk/aRWzWiTKck4GDcDHBkNNCe16PKQH/dP/+sIAk/d6MOOhnfQw8jR0Ys9/mzSMIutGKqqOuLVWVk4bfCfEt1Ab8CvGQqvlpKC2XcUBQKOlYG/mY9BvsLioRuiFeu4ACc0E14HVgdXNUmT5PGgwwTjDNe09Ob8R07w6MNH3zjL9s7bW/MXKwE1CHpsZ5CujWu8oj13M8wstfuSOsg1AGdgA==
X-YMail-OSG: Ta2h8isVM1lUq1jD4CNSLqycgnIHt3wmzzgckWv2GnIKCWpj67DVaq9MKmzUOqs
 dwM65_gDRgU9evfkmTVDnNZ.zVopxptJ1CzCVLXFe2rSE6zyZkDYICkkx1EPtDobVEV8WOBVmLPR
 KNfyrgrpKJT5uIDjJBXOLwwo8dFLFhnNv5Byp8E8bEgwk0Nwjqyf_9SnuWWq9ddr7qRSi8RxNpcH
 OTQPBn8b_.cBmeYdWhl5mtkL6LQ_RwMh13seQKVUh.XY8ZYcDigaZdcPaEG7Za48jpsOFkIFi1p8
 PQao5iQP4kD8j_sfu1dAM78m1N.DSKnqZxGWqXDJzKcBcDeLteW4TrCTXkSeKU5cn6Kl_LppfhFG
 Ih3yUe75UaAx7v5ayXduWztUyL1PzxkCeC5Yw8EvV2kXJr7naWdIl33XFALAN9vhwHNSx7JW52vS
 UFVDECBtmb2zoc_2MnO_RMMKThq_GNN1Ib3qZ8loAkHw1ttzwF0LY5HN7PKz9VAKD0V3p5.Zcuf7
 bMZkdqa_NYroptS3qOmv26s.23lq4zae_vQ_f1TwS59mThEv.bhM4xknc7NmBUcbYLYOw9HiNfNh
 xyEUZ9CI5P0O2XmMVJfQOm_SF2h3OmdaVuiU6bTznfeqMgSZf.xid2AuwJpMOGoeNouIj0a7JwP.
 1KtvB2632vX0CIuIXYwE2rFWLQmyW5DOnvR1WHaqwr6QFWqAv52ODiVgG236wKSnjhbARvcpbRX.
 tBPOYF33YejCHsk98q7nF1swysTRTuEgsVHFBPm6bY7dmHYBIHpW_yt3TQQLcSiaeXR4V7t1YvUS
 MkU7N6Ro3QVAk3RVvMeJPt2JU6mkQ3Dkt.hMe_MMRlAcPgg1y8veCkB7STbwElszg5bxQV047nU0
 y.Z6tE4nyIRUx12aW0m82MBtOtfoZzpcI0llPaQDthf1oSiRaQf8WoD8NJc_v9SA3VX5b9sWwkfT
 O5BYrjq4iaaTTS5z5V3QBUGl6tXhuv9xeHroOAo3y3zxOuhviOQpMdK7_AXA1TKmJOQkz5XDbfnl
 3E6zEqbKui2yja3T1b75xYwsW1u2CHMY0yo83IOwuNuRTYw0lAVdCmULQpeW1snRxiRMGPV9KEJi
 75lSr4ijpjyg6ctTRFqzzLRXhQwUJw2U40WTR3ZOuI.HcAKayi8dScQQW8lOvXD.wJV9UM4djsrk
 W8z8yD76YjBDYB_fb9gtr77mhrOTEiXp0n83qu44Za4CO0ZaLRphI_F9o7TIRJHfH5wdXRERFnQ3
 gHLf6ILNZpYtR1_RIQ5uMJqcUvFUm9YJWbJXb_H1MSyna9I2TbGcvv6EghaTREtqTwY4iG8lQchs
 oGBeQEvVeguM27eLBmfdOximVc5VXE8jV0XxiYmmpS0wB5LWwRH2Ggrps6PG0OaYkzuYzW1.SZYg
 K9Seens4sSJ77zItVtFYcmUvnLATRkJnA_A.autAlwmURIqmp8nLynKxVHQjXy1LHSLANoLDI3uD
 1hKto.CTmLDYrxgHD47yJPFl2io_fFfmdyurrH6YKDLxbZPz_cFrvbbNS7ntJSNi8NTLi9S1c6y1
 RGho2cwZLXkL_HiT0d3I3de3ie2M6YH9sk0cmDN.4PAaAxe24_uNAjtLH7T3SZ3UHmjH1ZDXRVY3
 C5dOXEQcMNbn8vlPigkCq_8KxVC6SbHmFLpB2mtUXV0m4J2M_G2FlaYmrnXRwsxlS4H78_2NXOxz
 JKPeu0PYiYiW1E0gQuUkDbvjxsJGFIB.IFCDqtAOXvcXJxfp6eMV_UNc_Jx_wHtxucx1grp69HUH
 MHfL5F7JPJxAC31Wgms13GMADk8SlbpZhNUFgRQjkpc34HzUmH1hi_oidTx6_UmXvziIPQQTnmSG
 9Q6NqIlcxPwQqJFLfe7ReQfpzH2PYCnoaHg9ACxxonVKpu4WFOD.yLxFMoTLbMnwmB8HZW7.abZV
 moy6GR816S6fXQEdJoS_Prx12gUBxOEAbsc6SaQvU0I5tgfTjSgcPsFEFUIMwiEBIrDb7ThnBB0o
 Oll4DYwaeCrou9z.s82SLlHZC8pp7qVhXlxTpw_F7SFFPmibG3lGeARVqbkVOdBNz8uIJZ0qnlSI
 tMmrk74hIth1BQ1QVLq3O2NlLvhGkBLvqbrsryBXxtkXZwoeKpFMdJB3FhvNHDlF8QRIxd5PP26t
 ICTU3hPv6.cffsumZC5qRW5KQXr9PiRGtcUCXvF3vrGA3dL7A5zwGu2ciHSguw0YVmApT3pgUu8j
 9NmFexIYRPVkEh.FXpkAZzn6fQsIS2YQM44wv0NSy4Ho9ELlngEG9kFsmVLPrrhAF_hrA6FeYMwO
 XuixcoSFXMA7yTVB0yOzDPLAc
X-Sonic-MF: <ruben10post@yahoo.de>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
References: <288cad40-8cbb-33af-85a5-3ee651eed3f1.ref@yahoo.de>
 <288cad40-8cbb-33af-85a5-3ee651eed3f1@yahoo.de>
 <20220106132749.j3vh7bkpwaikulkr@example.org>
From: "R. Diez" <rdiezmail-temp2@yahoo.de>
Message-ID: <9e0e63f5-f571-b218-259f-bd1632aa5ff4@yahoo.de>
Date: Thu, 13 Jan 2022 20:39:00 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
In-Reply-To: <20220106132749.j3vh7bkpwaikulkr@example.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.19551
 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] Characters '<', '>' etc. with German layout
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
X-List-Received-Date: Thu, 13 Jan 2022 19:39:11 -0000


 > [...]
 > How did you configure the keymap in the console?

I didn't. I installed Ubuntu MATE with the GUI installer. O8-)


 > Since you mentioned ubuntu, I can assume that you have the console-setup
 > package installed. Is it so ?

Yes, it is apparently installed by default on Ubuntu MATE systems. Or at least I didn't install it manually.


 > If so, can you show me content of /etc/default/keyboard ?

Unfortunately, that is the laptop I use while on holidays, and I am back from holiday. 8-(

I'll post the file contents the next time around.

I do not expect to see anything fancy there. It is not a file that I have ever touched.

I have another IBM ThinkPad laptop with Ubuntu MATE too, which works fine with the "Generic 105-key PC (intl.)". But I changed the keyboard to "Lenovo 
(previously IBM)", "IBM Space Saver", as the outcome should be the same as with the other laptop.

These are the contents of that file:

--------8<--------8<--------8<--------

$ cat /etc/default/keyboard

# KEYBOARD CONFIGURATION FILE

# Consult the keyboard(5) manual page.

XKBMODEL="pc105"
XKBLAYOUT="gb"
XKBVARIANT=""
XKBOPTIONS=""

BACKSPACE="guess"

--------8<--------8<--------8<--------

Now that is unexpected. The keyboard is set in Ubuntu MATE to "IBM Space Saver", but nevertheless, that file says it is still "pc105". And I have 
rebooted the laptop at least once since the keyboard change.


 > If you use console-setup then it's better to ask a package maintainers.

What package maintainer should that be? The Ubuntu MATE project will probably tell me that's an Ubuntu thing, Ubuntu will say that it is a Debian 
thing, Debian will say it's an X-Server and/or kbd thing...

I keep thinking that I cannot be the only guy with such keyboard issues on a ThinkPad.

But say that I have another laptop brand. What would you tell a user that wants to change the character some key generates? Does that depend on 
whether the user runs Fedora or Debian? Does that depend on the desktop environment (KDE/GNOME/...)? Is that different for X, for a text console 
inside X, or for a text mode console?

I just read the following in file /usr/share/doc/keyboard-configuration/README.Debian (on my Ubuntu MATE system):

"In Debian the default keyboard layout is shared between the console
and X.  It is specified in /etc/default/keyboard."

That gives me hope that there is a way to change such key characters globally for both X and the text console.

But I am afraid of running "dpkg-reconfigure keyboard-configuration" etc. The keyboard layout seems to be working fine on this laptop, including 
switching between Spanish and German layouts. If I run such a command, will it break the keyboard on my MATE Desktop?

Thanks for your help,
   rdiez

