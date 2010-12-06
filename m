Return-Path: <weberkai@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	RCVD_IN_DNSWL_LOW,SPF_PASS autolearn=no version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=c4LyaQqgRGBxCqInU0sNMGDQkrVZaqN/ScztXixog3s=;
	b=e4yRQUJF5qJzLM3d2/YQdpP1ovKwg1p1zY80jv9Isgvs9LxrQ1D1nR8N9gSjes17R8
	mAR0lFdbYjjUkczyZjzg9JuEV5akOPTOcXvKfJe4bhfGfCP7dNOTqS7Rj/IVrUY0KH4F
	999z6o4OK0vpigExQifLwxo+bWYH2xNhEJlh0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=fCXjR78gEcuGL5tjinJXrMjRWxiZ+d8N1kBfFc7PidkB0cRspcrhvr+awBSttf753T
	p2QG2DYTmsR4kT8L3QA2PmfGfpt6ATa2zsMbgdro0H8Xk2KyqueFBO0YyPSCnr42VwbD
	b+yq1JvIpXQ2loBEOQu9baJsquvwI51dvWvb8=
MIME-Version: 1.0
Sender: weberkai@gmail.com
In-Reply-To: <AANLkTik9aDTnuoBYfC_GS8ZgnnQ_VM3-ZyUwq2-G7MoD@mail.gmail.com>
References: <AANLkTik9aDTnuoBYfC_GS8ZgnnQ_VM3-ZyUwq2-G7MoD@mail.gmail.com>
Date: Mon, 6 Dec 2010 18:07:52 -0200
X-Google-Sender-Auth: qzfJMCgFiHwPLpOf_-t_yZ5rcZo
Message-ID: <AANLkTikiNufqoUk49kXNugo6sqPXGR9HpsYhotccZjNj@mail.gmail.com>
From: "Weber K." <weberkai@yahoo.com.br>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=ISO-8859-1
Subject: Re: [kbd] [BUG] compose as usual for iso8859-1 in br-abnt2 in UTF-8
	in slackware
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
X-List-Received-Date: Mon, 06 Dec 2010 20:07:58 -0000

Hi!

One aditional info:

If I configure like this:

1) In lilo.conf: append=vt.default_utf8=0
2) In /etc/profile.d/lang.sh changed LANG=pt_BR.ISO8859-1
3) In /etc/rc.d/rc.font changed setfont -v lat1-16.psfu.gz
4) In /etc/rc.d/rc.keymap changed /usr/bin/loadkeys br-abnt2

Then everything works fine! Only with UTF-8 the compose dont work.

Best regards,
Weber K.

2010/12/5, Weber K. <weberkai@yahoo.com.br>:
> Hi!
>
> I was afraid of this... Well, Lets try... Did it the Slackware way:
>
> --
> cp /mnt/slack131/source/a/kbd/ ~/kbd -r
> cd ~/kbd
> git clone http://git.altlinux.org/people/legion/packages/kbd.git
> kbd-current
> cd kbd-current
> ./autogen.sh
> cd ..
> tar jxvf kbd-current.tar.bz2 kbd-current
> mv kbd-current.tar.bz2 sources
> vi kbd.SlackBuild (changed VERSION=current)
> ./kbd.SlackBuild
> removepkg kbd-1.15.2-i486-1.txz
> installpkg /tmp/kbd-current-i486-1.txz
> reboot
> loadkeys br-abnt2 (loads fine, but it cant compose)
>
> The contents of /mnt/slack131/source/a/kbd/ is the same of
> http://slackware.mirrors.tds.net/pub/slackware/slackware-13.1/source/a/kbd/
>
> --
> Bug confirmed... How can I help debugging it?
>
> Best regards,
> Weber
>
> 2010/12/4, Alexey Gladkov <gladkov.alexey@gmail.com>:
>> 04.12.2010 21:22, Weber K. wrote:
>>> Please I need some help:
>>> Its already fixed in current? How can I participate in solving it?
>>
>> Can you try the current HEAD ?
>>
>> http://git.altlinux.org/people/legion/packages/kbd.git
>>
>> --
>> Rgrds, legion
>>
>> _______________________________________________
>> kbd mailing list
>> kbd@lists.altlinux.org
>> https://lists.altlinux.org/mailman/listinfo/kbd
>>
>

