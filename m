Return-Path: <weberkai@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	RCVD_IN_DNSWL_LOW,SPF_PASS autolearn=no version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=9vXrgmz7GLgb8emZz/qvghgnl+ihTlmNAj7E3TAZlwI=;
	b=seRT0Ov2M+OFHl+8HlB4hsi6GqUjGLPS6VfScGBOKYuchyfP/ztlxc17Ao5TIyaMp7
	6ulhAlJ2LDm8z4IaExSkgMaqmehSrFPPc0aBfCJizds3eLn+ldN7IvIzT751eYOoQT7W
	vHveusEa4+cxJn1lm9lrkvFqXi63Zw3lA/2Ls=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=rbhYOXC39aS7NAyhwnY2ZNrWVO4dmcJd5hy6qn4DVg7YwOJdK0tcaK2ejIP8WuMMiP
	4e/kHB2gtmsnHJmi4giFirleW/ud20lzm2GLv2kAiHjlK+RsD/1FppMXmYX8/9GAOwd2
	KJqs0MsN7jjfM/VkwSldO7IunuZNa9Gg5c0vQ=
MIME-Version: 1.0
Sender: weberkai@gmail.com
Date: Sun, 5 Dec 2010 16:00:48 -0200
X-Google-Sender-Auth: fg-IiyBMOohQJGqmyoRFwwf0v_Y
Message-ID: <AANLkTik9aDTnuoBYfC_GS8ZgnnQ_VM3-ZyUwq2-G7MoD@mail.gmail.com>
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
X-List-Received-Date: Sun, 05 Dec 2010 18:00:54 -0000

Hi!

I was afraid of this... Well, Lets try... Did it the Slackware way:

--
cp /mnt/slack131/source/a/kbd/ ~/kbd -r
cd ~/kbd
git clone http://git.altlinux.org/people/legion/packages/kbd.git kbd-current
cd kbd-current
./autogen.sh
cd ..
tar jxvf kbd-current.tar.bz2 kbd-current
mv kbd-current.tar.bz2 sources
vi kbd.SlackBuild (changed VERSION=current)
./kbd.SlackBuild
removepkg kbd-1.15.2-i486-1.txz
installpkg /tmp/kbd-current-i486-1.txz
reboot
loadkeys br-abnt2 (loads fine, but it cant compose)

The contents of /mnt/slack131/source/a/kbd/ is the same of
http://slackware.mirrors.tds.net/pub/slackware/slackware-13.1/source/a/kbd/

--
Bug confirmed... How can I help debugging it?

Best regards,
Weber

2010/12/4, Alexey Gladkov <gladkov.alexey@gmail.com>:
> 04.12.2010 21:22, Weber K. wrote:
>> Please I need some help:
>> Its already fixed in current? How can I participate in solving it?
>
> Can you try the current HEAD ?
>
> http://git.altlinux.org/people/legion/packages/kbd.git
>
> --
> Rgrds, legion
>
> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd
>

