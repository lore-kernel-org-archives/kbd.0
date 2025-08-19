Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D32228489E
	for <kbd@lists.linux.dev>; Tue, 19 Aug 2025 19:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=212.227.17.21
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755633210; cv=none; b=PwuizbzySstynA7KTf+ml2OPIt24RWWWUXa4a+nTJar0mS5AR+jzb4/y1BkU22LfUiLvlx/RsvbDXPt1q68l7pMk1rTKKt7o+U3TcuZYRfmNSt8Lm/68xBb4uKLn5MjhEAGYHDXYRQZH3rDxOGzXj11BzYztGDdptwGgMqGVMxY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755633210; c=relaxed/simple;
	bh=e/pZ4ENc3coWxVi1s0q40Ft1RwSOm9RJ6kiG12srSB8=;
	h=Content-Type:From:Mime-Version:Subject:Date:Message-Id:References:
	 Cc:In-Reply-To:To; b=lNa32unOul2hzJgCmRz9ER0UIu4j3gHsmj8RXJQ1ijtpy0fsOlMVHRAo8YBoSb8C6Ig7y/+CgmLx2ZX3kC6YHs/+3so+5a5mUAWkg/calI9FLDvTFkCJYahpf/yaimei7eTJIlBJUmP+o1Gtrw6NEO+RtV/6gl1WWFundKAO2CQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch; spf=pass smtp.mailfrom=gmx.ch; dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b=IGRKJ6US; arc=none smtp.client-ip=212.227.17.21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.ch header.i=matthias.von-arx@gmx.ch header.b="IGRKJ6US"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.ch;
	s=s31663417; t=1755633201; x=1756238001; i=matthias.von-arx@gmx.ch;
	bh=rQQShxDp93vSvoowbyexHRfHvcvRlC3I9j+wLoyWFrw=;
	h=X-UI-Sender-Class:Content-Type:Content-Transfer-Encoding:From:
	 Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:To:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=IGRKJ6US36T3l6Z7hcRwSRSYf2UAju5rJKvKUZ8g5y/IQFxtKJj5o9nLPrrdi2U1
	 YeR7er4fpL4A8ZRsyd2+Kb6DzokjvwN4zMPswKeuXs/rpBRGcc6A4VhIYkDZL+xDv
	 RUlCuIel3LVL2F8+e/AVB0Ed7ItwZJzKhxyucWOcVJ08qt7rWaFhwQbDr2Fplffoh
	 QPxN6RUhNLfi4K/X6uEwlUtxp2Ke+aF5dbjuivfV3muuzLeEfhaGpTO09y2OferBj
	 PIquYMgcqSNOL/K4ZYHjr9T6L3QkPQsox6/z1yvshCV/V6Nbo2X6Jm6r4LOHNdhaY
	 1Hj525nm3+dsPRwyhg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from smtpclient.apple ([85.195.228.163]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MEFzx-1uerbh3u9l-004ATx; Tue, 19
 Aug 2025 21:53:20 +0200
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Matthias von Arx <matthias.von-arx@gmx.ch>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] kbd: Add console keymap for Mac swiss german keyboards
Date: Tue, 19 Aug 2025 21:53:10 +0200
Message-Id: <3629EE57-7948-4BA1-83A4-701A90B3F82C@gmx.ch>
References: <aKSIGMhz2QKJ0AtI@example.org>
Cc: kbd@lists.linux.dev
In-Reply-To: <aKSIGMhz2QKJ0AtI@example.org>
To: Alexey Gladkov <legion@kernel.org>
X-Mailer: iPhone Mail (22F76)
X-Provags-ID: V03:K1:nT119biUVcxpOWD2j6A/siTuMzc2MeLJWN+T935TggYJShsvU/l
 7gRfGbFncDmVN9vrGV5kvFMweXWmEIMVgTRwh89S/eIvbleH/B6ih1qUH/qyydtVBUJeut9
 +3ORhkSeaDfOP4XUDeQOKOLhtM0QbgH0KC7SEnqH4WpPwID4a/VHyY9BtQRON0HwRMTbLHE
 xjXH9oTD5sTxh5DPAkOQg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:FCfX2+PQ4Dg=;6gc7d3KuYNCGVz3jW37E+xaAFyM
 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
 qDve554WDkPZj8B+XSdO2fsTXh1i

Hi,

Yes! I will send a v2 with this line removed.

Greetings Matthias

> On 19 Aug 2025, at 16:20, Alexey Gladkov <legion@kernel.org> wrote:
>=20
> =EF=BB=BFOn Mon, Aug 18, 2025 at 11:15:08PM +0200, Matthias von Arx wrote:=

>> Add swiss german Mac keyboard layout with Mac-specific adaptations.
>>=20
>> Signed-off-by: Matthias von Arx <matthias.von-arx@gmx.ch>
>> ---
>> data/keymaps/i386/qwertz/sg-mac.map | 172 ++++++++++++++++++++++++++++
>> 1 file changed, 172 insertions(+)
>> create mode 100644 data/keymaps/i386/qwertz/sg-mac.map
>>=20
>> diff --git a/data/keymaps/i386/qwertz/sg-mac.map b/data/keymaps/i386/qwer=
tz/sg-mac.map
>> new file mode 100644
>> index 0000000..f94c0e4
>> --- /dev/null
>> +++ b/data/keymaps/i386/qwertz/sg-mac.map
>> @@ -0,0 +1,172 @@
>> +# Swiss German keyboard layout for Mac
>> +
>> +keymaps 0-2,4-6,8,12
>> +include "qwertz-layout"
>> +include "linux-with-alt-and-altgr"
>> +    plain keycode  83 =3D KP_Period
>=20
> Is this a cut-n-paste error? Why is it here?
>=20
>> +strings as usual
>> +
>> +keycode   1 =3D Escape           Escape
>> +    alt     keycode   1 =3D Meta_Escape
>> +keycode   2 =3D one              plus             plusminus
>> +    alt     keycode   2 =3D Meta_one
>> +keycode   3 =3D two              quotedbl         quotedbl
>> +    control keycode   3 =3D nul
>> +    alt     keycode   3 =3D Meta_two
>> +keycode   4 =3D three            asterisk         numbersign
>> +    control keycode   4 =3D Escape
>> +    alt     keycode   4 =3D Meta_three
>> +keycode   5 =3D four             ccedilla         Ccedilla
>> +    control keycode   5 =3D Control_backslash
>> +    alt     keycode   5 =3D Meta_four
>> +keycode   6 =3D five             percent          bracketleft
>> +    control keycode   6 =3D Control_bracketright
>> +    alt     keycode   6 =3D Meta_five
>> +keycode   7 =3D six              ampersand        bracketright
>> +    control keycode   7 =3D Control_asciicircum
>> +    alt     keycode   7 =3D Meta_six
>> +keycode   8 =3D seven            slash            bar
>> +    control keycode   8 =3D Control_underscore
>> +    alt     keycode   8 =3D Meta_seven
>> +keycode   9 =3D eight            parenleft        braceleft
>> +    control keycode   9 =3D Delete
>> +    alt     keycode   9 =3D Meta_eight
>> +keycode  10 =3D nine             parenright       braceright
>> +    alt     keycode  10 =3D Meta_nine
>> +keycode  11 =3D zero             equal
>> +    alt     keycode  11 =3D Meta_zero
>> +keycode  12 =3D apostrophe       question         dead_acute
>> +    control keycode  12 =3D Control_underscore
>> +    alt     keycode  12 =3D Meta_minus
>> +keycode  13 =3D dead_circumflex  dead_grave       dead_tilde
>> +    alt     keycode  13 =3D Meta_equal
>> +keycode  14 =3D Delete           Delete
>> +    alt     keycode  14 =3D Meta_Delete
>> +keycode  15 =3D Tab              Meta_Tab
>> +    alt     keycode  15 =3D Meta_Tab
>> +
>> +keycode  16 =3D q                Q
>> +    control keycode  16 =3D Control_q
>> +    alt     keycode  16 =3D Meta_q
>> +keycode  17 =3D w                W
>> +    control keycode  17 =3D Control_w
>> +    alt     keycode  17 =3D Meta_w
>> +keycode  18 =3D e                E                currency
>> +    control keycode  18 =3D Control_e
>> +    alt     keycode  18 =3D Meta_e
>> +keycode  19 =3D r                R
>> +    control keycode  19 =3D Control_r
>> +    alt     keycode  19 =3D Meta_r
>> +keycode  20 =3D t                T
>> +    control keycode  20 =3D Control_t
>> +    alt     keycode  20 =3D Meta_t
>> +keycode  21 =3D z                Z
>> +    control keycode  21 =3D Control_z
>> +    alt     keycode  21 =3D Meta_z
>> +keycode  22 =3D u                U                degree
>> +    control keycode  22 =3D Control_u
>> +    alt     keycode  22 =3D Meta_u
>> +keycode  23 =3D i                I
>> +    control keycode  23 =3D Control_i
>> +    alt     keycode  23 =3D Meta_i
>> +keycode  24 =3D o                O
>> +    control keycode  24 =3D Control_o
>> +    alt     keycode  24 =3D Meta_o
>> +keycode  25 =3D p                P
>> +    control keycode  25 =3D Control_p
>> +    alt     keycode  25 =3D Meta_p
>> +
>> +keycode  26 =3D udiaeresis       egrave           section
>> +    altgr   keycode  26 =3D section
>> +    control keycode  26 =3D Escape
>> +    alt     keycode  26 =3D Meta_udiaeresis
>> +keycode  27 =3D dead_diaeresis   exclam           bracketright
>> +    control keycode  27 =3D Control_bracketright
>> +    alt     keycode  27 =3D Meta_bracketright
>> +keycode  28 =3D Return
>> +    alt     keycode  28 =3D Meta_Control_m
>> +keycode  29 =3D Control
>> +
>> +keycode  30 =3D a                A
>> +    control keycode  30 =3D Control_a
>> +    alt     keycode  30 =3D Meta_a
>> +keycode  31 =3D s                S                ssharp
>> +    control keycode  31 =3D Control_s
>> +    alt     keycode  31 =3D Meta_s
>> +keycode  32 =3D d                D
>> +    control keycode  32 =3D Control_d
>> +    alt     keycode  32 =3D Meta_d
>> +keycode  33 =3D f                F
>> +    control keycode  33 =3D Control_f
>> +    alt     keycode  33 =3D Meta_f
>> +keycode  34 =3D g                G                at
>> +    control keycode  34 =3D Control_g
>> +    alt     keycode  34 =3D Meta_g
>> +keycode  35 =3D h                H
>> +    control keycode  35 =3D Control_h
>> +    alt     keycode  35 =3D Meta_h
>> +keycode  36 =3D j                J
>> +    control keycode  36 =3D Control_j
>> +    alt     keycode  36 =3D Meta_j
>> +keycode  37 =3D k                K
>> +    control keycode  37 =3D Control_k
>> +    alt     keycode  37 =3D Meta_k
>> +keycode  38 =3D l                L
>> +    control keycode  38 =3D Control_l
>> +    alt     keycode  38 =3D Meta_l
>> +
>> +keycode  39 =3D odiaeresis       eacute           cent
>> +    alt     keycode  39 =3D Meta_odiaeresis
>> +keycode  40 =3D adiaeresis       agrave           ae
>> +    altgr   keycode  40 =3D ae
>> +    control keycode  40 =3D Control_g
>> +    alt     keycode  40 =3D Meta_adiaeresis
>> +keycode  41 =3D section          degree           backslash
>> +    control keycode  41 =3D nul
>> +    alt     keycode  41 =3D Meta_grave
>> +keycode  42 =3D Shift
>> +keycode  43 =3D dollar           sterling         pilcrow
>> +    altgr   keycode  43 =3D pilcrow
>> +    control keycode  43 =3D Control_backslash
>> +    alt     keycode  43 =3D Meta_backslash
>> +
>> +keycode  44 =3D y                Y
>> +    control keycode  44 =3D Control_y
>> +    alt     keycode  44 =3D Meta_y
>> +keycode  45 =3D x                X
>> +    control keycode  45 =3D Control_x
>> +    alt     keycode  45 =3D Meta_x
>> +keycode  46 =3D c                C                copyright
>> +    control keycode  46 =3D Control_c
>> +    alt     keycode  46 =3D Meta_c
>> +keycode  47 =3D v                V
>> +    control keycode  47 =3D Control_v
>> +    alt     keycode  47 =3D Meta_v
>> +keycode  48 =3D b                B
>> +    control keycode  48 =3D Control_b
>> +    alt     keycode  48 =3D Meta_b
>> +keycode  49 =3D n                N                dead_tilde
>> +    altgr   keycode  49 =3D dead_tilde
>> +    control keycode  49 =3D Control_n
>> +    alt     keycode  49 =3D Meta_n
>> +keycode  50 =3D m                M                mu
>> +    control keycode  50 =3D Control_m
>> +    alt     keycode  50 =3D Meta_m
>> +
>> +keycode  51 =3D comma            semicolon
>> +    alt     keycode  51 =3D Meta_comma
>> +keycode  52 =3D period           colon
>> +    alt     keycode  52 =3D Meta_period
>> +keycode  53 =3D minus            underscore
>> +    control keycode  53 =3D Delete
>> +    alt     keycode  53 =3D Meta_slash
>> +    shift control keycode  53 =3D Control_underscore
>> +keycode  54 =3D Shift
>> +keycode  56 =3D Alt
>> +keycode  57 =3D space            space
>> +    control keycode  57 =3D nul
>> +    alt     keycode  57 =3D Meta_space
>> +keycode  58 =3D Caps_Lock
>> +keycode  86 =3D less             greater          backslash
>> +    alt     keycode  86 =3D Meta_less
>> +keycode  97 =3D Control
>> --
>> 2.50.1
>>=20
>>=20
>=20
> --
> Rgrds, legion
>=20

