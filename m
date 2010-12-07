Return-Path: <weberkai@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	RCVD_IN_DNSWL_LOW,SPF_PASS autolearn=no version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=q1YJH7GEhetIZnBnEjxFAGAyyddbyGeBPPgmOsK3tJw=;
	b=L6g0DfIsOj0xx5xsnzEdu6xNzwLFZC7IPAZanmx6jXRIOSglRqMhukp0vQMRQg9tyX
	/NICAhxTQfSnF6sYUKaKVIDWS10Zs+1QXUeJxcswugQo4WFpw+XNO4DX0btyWjMJkJRx
	NPWFNY4mdDduYjyMMbPnzi/k1EXJ+/V7eC4KE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=wA1QyPhTkZBftLTRNZ3eabNZBNOLxdgYdZmI5J1qvRvGSOoe92Drlyd+ujqVKDdKZ2
	uXTMF02dRp3AbynBDCYIR7aGpTfse3xBKjVHhcXSu978JtZMCPDh77Koerg3bc1foONI
	7tsEwaXjhf+6hdsqiFdkgp3Aw6sHt1/791/aw=
MIME-Version: 1.0
Sender: weberkai@gmail.com
In-Reply-To: <4CFD4E2A.3060102@gmail.com>
References: <AANLkTik9aDTnuoBYfC_GS8ZgnnQ_VM3-ZyUwq2-G7MoD@mail.gmail.com>
	<AANLkTikiNufqoUk49kXNugo6sqPXGR9HpsYhotccZjNj@mail.gmail.com>
	<4CFD4E2A.3060102@gmail.com>
Date: Tue, 7 Dec 2010 01:15:41 -0200
X-Google-Sender-Auth: DduizNPBeFOFqiYfc-LiZVUCBhc
Message-ID: <AANLkTinVE8cLjP9u2HynESEzctob1mj9F1Sx1xmaqapU@mail.gmail.com>
From: "Weber K." <weberkai@yahoo.com.br>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Tue, 07 Dec 2010 03:15:47 -0000

Hi!

I found out what was wrong!

1) In lilo.conf: append=vt.default_utf8=1
2) In /etc/profile.d/lang.sh changed LANG=pt_BR.UTF-8
3) In /etc/rc.d/rc.font changed setfont -v lat1-16.psfu.gz

4) In /etc/rc.d/rc.keymap changed:
kbd_mode -a
/usr/bin/loadkeys br-abnt2
kbd_mode -u

Now its working in UTF-8!!

Thank you very much!

Best regards!
Weber K.

2010/12/6, Alexey Gladkov <gladkov.alexey@gmail.com>:
> 06.12.2010 23:07, Weber K. wrote:
>> Hi!
>>
>> One aditional info:
>>
>> If I configure like this:
>>
>> 1) In lilo.conf: append=vt.default_utf8=0
>> 2) In /etc/profile.d/lang.sh changed LANG=pt_BR.ISO8859-1
>> 3) In /etc/rc.d/rc.font changed setfont -v lat1-16.psfu.gz
>> 4) In /etc/rc.d/rc.keymap changed /usr/bin/loadkeys br-abnt2
>>
>> Then everything works fine! Only with UTF-8 the compose dont work.
>
> I think this is regression in the 1.15.1.
>
> --
> Rgrds, legion
>
> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd
>

