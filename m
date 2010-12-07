Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.8 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4CFDF9F6.9060307@gmail.com>
Date: Tue, 07 Dec 2010 12:10:14 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.9pre) Gecko/20100817 Lightning/1.0b2pre
	Thunderbird/3.1.3pre
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <AANLkTik9aDTnuoBYfC_GS8ZgnnQ_VM3-ZyUwq2-G7MoD@mail.gmail.com>	<AANLkTikiNufqoUk49kXNugo6sqPXGR9HpsYhotccZjNj@mail.gmail.com>	<4CFD4E2A.3060102@gmail.com>
	<AANLkTinVE8cLjP9u2HynESEzctob1mj9F1Sx1xmaqapU@mail.gmail.com>
In-Reply-To: <AANLkTinVE8cLjP9u2HynESEzctob1mj9F1Sx1xmaqapU@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] [SOLVED] compose as usual for iso8859-1 in br-abnt2 in
 UTF-8 in slackware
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
X-List-Received-Date: Tue, 07 Dec 2010 09:10:24 -0000

07.12.2010 06:15, Weber K. wrote:
> Hi!
> 
> I found out what was wrong!
> 
> 1) In lilo.conf: append=vt.default_utf8=1
> 2) In /etc/profile.d/lang.sh changed LANG=pt_BR.UTF-8
> 3) In /etc/rc.d/rc.font changed setfont -v lat1-16.psfu.gz
> 
> 4) In /etc/rc.d/rc.keymap changed:
> kbd_mode -a
> /usr/bin/loadkeys br-abnt2
> kbd_mode -u

This problem is similar:

http://bugs.gentoo.org/show_bug.cgi?id=324351

-- 
Rgrds, legion


