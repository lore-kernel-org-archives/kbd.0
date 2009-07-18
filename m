Return-Path: <roman.kyrylych@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=uBnnoG+oRCqey2AfKDZZDMnNiQ6T8pCfNV8sLOIcXrg=;
	b=wptvdwZVSzy1S2JPdQgzReRMSTT/R3/V7pT2yF7yigCNB3Po0n/AK4TAiLDexgvNmz
	UTzMd5MXlsG5ZiL37CqwbV5bwEmikRJmZxT+gJ8l3OXu7eBphujbZPOelVAXC0WAkXk4
	XeiLZz7ZSyZkmj9uVfvxNReZXwdSZMJR3V69M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=uJMWxRE/vifQ8oN1+te4Sra4nBTM2yZW2bdyDMy6yLpZHoCFxC42oTu5V5fNPDLp7w
	iiI91yUpHzYDOxMV/6CCKvdc4fgPF+oMPxz6O7L06HO1NiEpgvqLl5uBM0Ys4B4KwyVd
	Nqjlk+F9XAwuCZWLWBp4BLbAZWB9pRG9EeHYI=
MIME-Version: 1.0
In-Reply-To: <47DDA684.7030509@gmail.com>
References: <577f15290803151142r48ac25cdr3449f3f7bc9a8ad2@mail.gmail.com> 
	<47DC3F78.4030509@gmail.com> <47DDA684.7030509@gmail.com>
From: Roman Kyrylych <roman.kyrylych@gmail.com>
Date: Sat, 18 Jul 2009 20:20:59 +0300
Message-ID: <577f15290907181020k46499dacwd4dcdb38fe0d683@mail.gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [kbd] duplicate filenames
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
X-List-Received-Date: Sat, 18 Jul 2009 17:21:37 -0000

On Mon, Mar 17, 2008 at 02:00, Alexey Gladkov<gladkov.alexey@gmail.com> wro=
te:
> Alexey Gladkov wrote:
>>>
>>> Please apply the patch attached below.
>>
>> I shall follow the naming policy when I will add new keymaps.
>>
>> Something like this: <keyboard_type>-<lang>[-<switch>].map

I think <lang>[-<keyboard_type>][-<switch>].map is better.
While dvorak-fr looks fine because there is dvorak map already,
with -l and -r variants, but cz & cz-qwertz look more logical (IMHO)
than cz & qwertz-cz.

> This is not solution. This is workaround.
> I will think how fix it.

Is there any progress? At least the workaround eliminates problems
(for example see http://bugs.archlinux.org/task/13837)

We (Arch Linux) do this when building the kbd package:
mv data/keymaps/i386/qwertz/cz{,-qwertz}.map
mv data/keymaps/i386/olpc/es{,-olpc}.map
mv data/keymaps/i386/olpc/pt{,-olpc}.map
mv data/keymaps/i386/dvorak/no{,-dvorak}.map
mv data/keymaps/i386/fgGIod/trf{,-fgGIod}.map

--=20
Roman Kyrylych (=D0=A0=D0=BE=D0=BC=D0=B0=D0=BD =D0=9A=D0=B8=D1=80=D0=B8=D0=
=BB=D0=B8=D1=87)

