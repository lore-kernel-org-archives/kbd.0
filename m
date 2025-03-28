Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D5AE545
	for <kbd@lists.linux.dev>; Fri, 28 Mar 2025 19:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.208.46
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1743189849; cv=none; b=mN8+x6jAbODriA9CSi+oy8CpaCbfd4p8Up1hPEjvoBgHNFw2HxEQ2d6Xu+9LmLKjN/0m7OXIRbpcz3ifqz46NAiv8Pl6ZtqtK+QVVjftA/NjG+fPvGa2ScLgCh4jBf1CY5Zb14dJgfSzrOOrV4ftYQyG2jsT/zsvSznCrUkPjDc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1743189849; c=relaxed/simple;
	bh=i5mrptTEA4rWWovJuX0fq5Lz49iEzBUS7Ob5tFu4+VU=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=hgGWEzWSOCr3c2kBmr/6BjJYVVI+w3D51DxLKDHUi6ycT5xhpPwwldDzVCcAAAgkuDWAWjaoNmq7YrS/BWF0sG9myKkyrBGyTzkDbmmT7uWPxIjr5Cz3/eAetred0ybNXwqcggAnjyru2PzOtV6hD2jIO/QVYyBi7z2v1dtJunk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=HebIpJU9; arc=none smtp.client-ip=209.85.208.46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="HebIpJU9"
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-5e535e6739bso4117682a12.1
        for <kbd@lists.linux.dev>; Fri, 28 Mar 2025 12:24:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1743189846; x=1743794646; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=TzZMHVtOQ2mrRx9mXVtKyQgiMkeVANdsw+rLR8LVhxI=;
        b=HebIpJU9kgqa4o+p5+UGpqOxLZsPR0cXqBZrAFytA3L/hBhQ2BFoaHVSUmCzjPu4ae
         9kguTZarU3ZhGUQ14BMYSHmywAklebkOO8ff2DfwL9PJq1nWQy3HEfpULWdqWjlfkwog
         YCgZrvLLeJADql+yhwPRdPFZUSiOQcRxGFn2Uov3Nmc6oGbm+jhYpNcKwJTQOra06AZg
         i99jXriyr7YYBauMKIC3Iy8I0IqVZtFYXrTa0H+fnSGy0+qW0CCgWmXPLsIL4x1KesYS
         P2CUdG/HZujJ7ONWFlRmRcOA4UqSI/Crd3tKdzpPFtkUoRARJiPdOOaws4PW88R6Keuw
         aPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1743189846; x=1743794646;
        h=cc:to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=TzZMHVtOQ2mrRx9mXVtKyQgiMkeVANdsw+rLR8LVhxI=;
        b=p0g5nsKa5Ft0I1oI1vb9uT/N2melqEhuXMFJIaX36SY9PdZa8sn2V3GRb4S/I/lREI
         YxpKI4bO75X84YisruMo4X3BgcdA/EMJRARbgXSILx3LizN6S99nye20K3NPSimkoelE
         Jhxz6VsiQFiC9WTku4zf7l+gvDuRiTPbOTPj75YHB/YnLK2tL1HTUbL9RR27Lb+dtlgC
         dZ7m4jLifbpmpDH+ra+Of8EaKdWoDjWz/1adSOShPqhTL+ji6oeV0vUeXHmx42o11sfA
         W+l24JX5v2rZjYpPpD8doUYLv+1rdk0MupVWaul214P54eYxai8GafbuTO/z2XyE3Df8
         WXTg==
X-Gm-Message-State: AOJu0Yz8XzcNWmYfVIB+Nol9Cicd93uy1wjDjAqJoQuv0ROmcO5uS3vE
	ytKLHf2iYyRE/BgyneO6C8ToCCOSMQ0kTAIDgwJT478Yf3oWTX/PU7z4aGay26ingLNoQcTCJzT
	tvhXYWd5uU22UXVaHjSSgQZstTslxjnK1wZc=
X-Gm-Gg: ASbGncsYlV/dR6zwfe8jsYv4t00QjJqTxtFF46P7oXxAuE2/02utprWlFJakgMW/h+j
	QAUwJFtCaa8eHpn+IkN7JGFRq1owv8WpSfq0VXUm4UZEnRv+wT4MtzSb+mR6VNzZedHeqrbQBxj
	HsH18OdOEgew7NAU/q+W/6ND37xJFPs4bNkgNnkSFiQ9rQeE9eCKGfJsu567U=
X-Google-Smtp-Source: AGHT+IHHv7pDuQUIhYh8TfwZubSQosu8qHYoTGM9doS+R0v+ofJnuYQrRpi46Ci+uHEDN/Tjl0zZqOf5ud/qQT9gb3s=
X-Received: by 2002:a05:6402:5201:b0:5ee:497:d4f3 with SMTP id
 4fb4d7f45d1cf-5ee0497d6eemr219679a12.33.1743189845746; Fri, 28 Mar 2025
 12:24:05 -0700 (PDT)
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Maxence <maxencelupion@gmail.com>
Date: Fri, 28 Mar 2025 20:23:54 +0100
X-Gm-Features: AQ5f1JpERZCm8WSds01XKG2PmZukeX9KYNZ_InREDYLnMx3MwMAqt0AWXgenw0A
Message-ID: <CAJRFJRHn0LJuWv0huAj3j1pmKZhrKbR6KgM136ppMQ0bBj79=w@mail.gmail.com>
Subject: [PATCH] Add new i386 azerty afnor keymap
To: kbd@lists.linux.dev
Cc: "noelopez@free.fr" <noelopez@free.fr>
Content-Type: multipart/mixed; boundary="00000000000088665206316c03ad"

--00000000000088665206316c03ad
Content-Type: multipart/alternative; boundary="00000000000088664f06316c03ab"

--00000000000088664f06316c03ab
Content-Type: text/plain; charset="UTF-8"

Hello,

Here's a new patch adding azerty afnor keymap. We have checked against the
X11 keymap version.
All keys have been implemented, except shift altgr h for dead_belowmacron,
being unavailable.

Have a good day,

Maxence LUPION

--00000000000088664f06316c03ab
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>Hello,</div><div><br></div><div>Here=
&#39;s a new patch adding azerty afnor keymap. We have checked against the =
X11 keymap version.</div><div>All keys have been implemented, except shift =
altgr h for dead_belowmacron, being unavailable.</div><div><br></div><div>H=
ave a good day,</div><div><br></div><div>Maxence LUPION</div></div></div>

--00000000000088664f06316c03ab--
--00000000000088665206316c03ad
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-Add-new-i386-azerty-afnor-keymap.patch"
Content-Disposition: attachment; 
	filename="0001-Add-new-i386-azerty-afnor-keymap.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m8t655fe0>
X-Attachment-Id: f_m8t655fe0

RnJvbSA4ODE5YzMwNDUxNTdjYWJlZTEzNTkyMjQ1MzExZGI2Mjk4ZmFlMmRhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBtYXhlbmNlbHVwaW9uIDxtYXhlbmNlLmx1cGlvbkBlcGl0ZWNo
LmV1PgpEYXRlOiBGcmksIDI4IE1hciAyMDI1IDE4OjMyOjAyICswMTAwClN1YmplY3Q6IFtQQVRD
SF0gQWRkIG5ldyBpMzg2IGF6ZXJ0eSBhZm5vciBrZXltYXAKCktleW1hcCBpbXBsZW1lbnRhdGlv
biBjYW4gYmUgZm91bmQgaGVyZSBodHRwczovL25vcm1lLWF6ZXJ0eS5mci8KSW1wbGVtZW50ZWQg
ZnJvbSBodHRwczovL2dpdGh1Yi5jb20vRGp5cC9hemVydHlfYWZub3IvYmxvYi9tYXN0ZXIvRGlz
cG9zaXRpb24vZnJfYXplcnR5X2Fmbm9yCi0tLQogZGF0YS9rZXltYXBzL2kzODYvYXplcnR5L2Zy
LWFmbm9yLm1hcCB8IDE2MCArKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDE2MCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZGF0YS9rZXltYXBzL2kz
ODYvYXplcnR5L2ZyLWFmbm9yLm1hcAoKZGlmZiAtLWdpdCBhL2RhdGEva2V5bWFwcy9pMzg2L2F6
ZXJ0eS9mci1hZm5vci5tYXAgYi9kYXRhL2tleW1hcHMvaTM4Ni9hemVydHkvZnItYWZub3IubWFw
Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAuLjBiYzE0YjIKLS0tIC9kZXYvbnVs
bAorKysgYi9kYXRhL2tleW1hcHMvaTM4Ni9hemVydHkvZnItYWZub3IubWFwCkBAIC0wLDAgKzEs
MTYwIEBACisjIEFaRVJUWSBBRk5PUiAtIFRoZSBuZXcgYXplcnR5CisjIGh0dHBzOi8vbm9ybWUt
YXplcnR5LmZyLworIyBDb3B5cmlnaHQgwqkgMjAyNSBNYXhlbmNlIEx1cGlvbiA8bWF4ZW5jZWx1
cGlvbkBnbWFpbC5jb20+CisKK2luY2x1ZGUgImxpbnV4LXdpdGgtYWx0LWFuZC1hbHRnciIKK2lu
Y2x1ZGUgImF6ZXJ0eS1sYXlvdXQiCitrZXltYXBzIDAtMTUKKwora2V5Y29kZSAxID0gRXNjYXBl
IEVzY2FwZQora2V5Y29kZSAxNCA9IERlbGV0ZSBEZWxldGUKK2tleWNvZGUgMTUgPSBUYWIgVGFi
CitrZXljb2RlIDI4ID0gUmV0dXJuCitrZXljb2RlIDI5ID0gQ29udHJvbAora2V5Y29kZSA0MiA9
IFNoaWZ0CitrZXljb2RlIDU0ID0gU2hpZnQKK2tleWNvZGUgNTYgPSBBbHQKK2tleWNvZGUgNTgg
PSBDYXBzX0xvY2sKK2tleWNvZGUgOTcgPSBDb250cm9sCisKKyMgRmlyc3Qgcm93CisKK2tleWNv
ZGUgNDEgPSBhdCBudW1iZXJzaWduCisJQWx0R3Iga2V5Y29kZSA0MSA9IGRlYWRfYnJldmUKKwlT
aGlmdCBBbHRHciBrZXljb2RlIDQxID0gZGVhZF9pbnZlcnRlZGJyZXZlCitrZXljb2RlIDIgPSAr
YWdyYXZlIG9uZQorCUFsdEdyIGtleWNvZGUgMiA9IHNlY3Rpb24KKwlTaGlmdCBBbHRHciBrZXlj
b2RlIDIgPSArQWdyYXZlCitrZXljb2RlIDMgPSArZWFjdXRlIHR3bworCUFsdEdyIGtleWNvZGUg
MyA9IGRlYWRfYWN1dGUKKwlTaGlmdCBBbHRHciBrZXljb2RlIDMgPSArRWFjdXRlCitrZXljb2Rl
IDQgPSArZWdyYXZlIHRocmVlCisJQWx0R3Iga2V5Y29kZSA0ID0gZGVhZF9ncmF2ZQorCVNoaWZ0
IEFsdEdyIGtleWNvZGUgNCA9ICtFZ3JhdmUKK2tleWNvZGUgNSA9ICtlY2lyY3VtZmxleCBmb3Vy
CisJQWx0R3Iga2V5Y29kZSA1ID0gYW1wZXJzYW5kCisJU2hpZnQgQWx0R3Iga2V5Y29kZSA1ID0g
K0VjaXJjdW1mbGV4CitrZXljb2RlIDYgPSBwYXJlbmxlZnQgZml2ZQorCUFsdEdyIGtleWNvZGUg
NiA9IGJyYWNrZXRsZWZ0CisJU2hpZnQgQWx0R3Iga2V5Y29kZSA2ID0gZGVhZF9kb3VibGVhY3V0
ZQora2V5Y29kZSA3ID0gcGFyZW5yaWdodCArc2l4CisJQWx0R3Iga2V5Y29kZSA3ID0gYnJhY2tl
dHJpZ2h0CisJU2hpZnQgQWx0R3Iga2V5Y29kZSA3ID0gZGVhZF9kb3VibGVncmF2ZQora2V5Y29k
ZSA4ID0gVSsyMDE4IHNldmVuCisJQWx0IFNoaWZ0IGtleWNvZGUgOCA9IE1ldGFfc2V2ZW4KKwlB
bHRHciBrZXljb2RlIDggPSBkZWFkX21hY3Jvbgora2V5Y29kZSA5ID0gVSsyMDE5IGVpZ2h0CisJ
QWx0R3Iga2V5Y29kZSA5ID0gdW5kZXJzY29yZQorCVNoaWZ0IEFsdEdyIGtleWNvZGUgOSA9IGVt
ZGFzaAora2V5Y29kZSAxMCA9IGd1aWxsZW1vdGxlZnQgbmluZQorCUFsdEdyIGtleWNvZGUgMTAg
PSBVKzIwMUMKKwlTaGlmdCBBbHRHciBrZXljb2RlIDEwID0gVSsyMDM5CitrZXljb2RlIDExID0g
Z3VpbGxlbW90cmlnaHQgemVybworCUFsdEdyIGtleWNvZGUgMTEgPSBVKzIwMUQKKwlTaGlmdCBB
bHRHciBrZXljb2RlIDExID0gVSsyMDNBCitrZXljb2RlIDEyID0gYXBvc3Ryb3BoZSBxdW90ZWRi
bAorCUFsdEdyIGtleWNvZGUgMTIgPSBkZWdyZWUKKwlTaGlmdCBBbHRHciBrZXljb2RlIDEyID0g
ZGVhZF9hYm92ZXJpbmcKK2tleWNvZGUgMTMgPSBkZWFkX2NpcmN1bWZsZXgKKwlBbHRHciBrZXlj
b2RlIDEzID0gZGVhZF9kaWFlcmVzaXMKKwlTaGlmdCBBbHRHciBrZXljb2RlIDEzID0gZGVhZF9j
YXJvbgorCisjIFNlY29uZCByb3cKKwora2V5Y29kZSAxNiA9IGEKKwlBbHRHciBrZXljb2RlIDE2
ID0gYWUKKwlTaGlmdCBBbHRHciBrZXljb2RlIDE2ID0gQUUKK2tleWNvZGUgMTcgPSB6CisJQWx0
R3Iga2V5Y29kZSAxNyA9IHN0ZXJsaW5nCitrZXljb2RlIDE4ID0gZQorCUFsdEdyIGtleWNvZGUg
MTggPSBVKzIwQUMKK2tleWNvZGUgMTkgPSByCisJQWx0R3Iga2V5Y29kZSAxOSA9IHJlZ2lzdGVy
ZWQKK2tleWNvZGUgMjAgPSB0CisJQWx0R3Iga2V5Y29kZSAyMCA9IGJyYWNlbGVmdAorCVNoaWZ0
IEFsdEdyIGtleWNvZGUgMjAgPSB0cmFkZW1hcmsKK2tleWNvZGUgMjEgPSB5CisJQWx0R3Iga2V5
Y29kZSAyMSA9IGJyYWNlcmlnaHQKK2tleWNvZGUgMjIgPSB1CisJQWx0R3Iga2V5Y29kZSAyMiA9
ICt1Z3JhdmUKKwlTaGlmdCBBbHRHciBrZXljb2RlIDIyID0gK1VncmF2ZQora2V5Y29kZSAyMyA9
IGkKKwlBbHRHciBrZXljb2RlIDIzID0gZGVhZF9hYm92ZWRvdAorCVNoaWZ0IEFsdEdyIGtleWNv
ZGUgMjMgPSBkZWFkX2JlbG93ZG90CitrZXljb2RlIDI0ID0gbworCUFsdEdyIGtleWNvZGUgMjQg
PSArb2UKKwlTaGlmdCBBbHRHciBrZXljb2RlIDI0ID0gK09FCitrZXljb2RlIDI1ID0gcAorCUFs
dEdyIGtleWNvZGUgMjUgPSBwZXJjZW50CisJU2hpZnQgQWx0R3Iga2V5Y29kZSAyNSA9IHBlcm1p
bGxlCitrZXljb2RlIDI2ID0gbWludXMgZW5kYXNoCisJQWx0R3Iga2V5Y29kZSAyNiA9IFUrMjIx
MgorCVNoaWZ0IEFsdEdyIGtleWNvZGUgMjYgPSBVKzIwMTEKK2tleWNvZGUgMjcgPSBwbHVzIHBs
dXNtaW51cworCUFsdEdyIGtleWNvZGUgMjcgPSBkYWdnZXIKKwlTaGlmdCBBbHRHciBrZXljb2Rl
IDI3ID0gZG91YmxlZGFnZ2VyCisKKyMgVGhpcmQgcm93CisKK2tleWNvZGUgMzAgPSBxCisJQWx0
R3Iga2V5Y29kZSAzMCA9IFUrMDNCOAorCVNoaWZ0IEFsdEdyIGtleWNvZGUgMzAgPSBVKzAzOTgK
K2tleWNvZGUgMzEgPSBzCisJQWx0R3Iga2V5Y29kZSAzMSA9IHNzaGFycAorCVNoaWZ0IEFsdEdy
IGtleWNvZGUgMzEgPSBVKzFFOUUKK2tleWNvZGUgMzIgPSBkCisJQWx0R3Iga2V5Y29kZSAzMiA9
IGRvbGxhcgora2V5Y29kZSAzMyA9IGYKKwlBbHRHciBrZXljb2RlIDMzID0gZGVhZF9jdXJyZW5j
eQora2V5Y29kZSAzNCA9IGcKKwlBbHRHciBrZXljb2RlIDM0ID0gZGVhZF9ncmVlawora2V5Y29k
ZSAzNSA9IGgKKwkjIFNoaWZ0IEFsdEdyIGRlYWRfYmVsb3dtYWNyb24gbm90IGF2YWlsYWJsZQor
a2V5Y29kZSAzNiA9IGoKK2tleWNvZGUgMzcgPSBrCisJQWx0R3Iga2V5Y29kZSAzNyA9IGRlYWRf
c3Ryb2tlCitrZXljb2RlIDM4ID0gbAorCUFsdEdyIGtleWNvZGUgMzggPSBiYXIKK2tleWNvZGUg
MzkgPSBtCisJQWx0R3Iga2V5Y29kZSAzOSA9IFUrMjIxRQora2V5Y29kZSA0MCA9IHNsYXNoIGJh
Y2tzbGFzaAorCUFsdEdyIGtleWNvZGUgNDAgPSBkaXZpc2lvbgorCVNoaWZ0IEFsdEdyIGtleWNv
ZGUgNDAgPSBVKzIyMUEKK2tleWNvZGUgNDMgPSBhc3RlcmlzayBvbmVoYWxmCisJQWx0R3Iga2V5
Y29kZSA0MyA9IG11bHRpcGx5CisJU2hpZnQgQWx0R3Iga2V5Y29kZSA0MyA9IFUrMDBCQworCisj
IEZvdXJ0aCByb3cKKwora2V5Y29kZSA4NiA9IGxlc3MgZ3JlYXRlcgorCUFsdEdyIGtleWNvZGUg
ODYgPSBVKzIyNjQKKwlTaGlmdCBBbHRHciBrZXljb2RlIDg2ID0gVSsyMjY1CitrZXljb2RlIDQ0
ID0gdworCUFsdEdyIGtleWNvZGUgNDQgPSBVKzAyOTIKKwlTaGlmdCBBbHRHciBrZXljb2RlIDQ0
ID0gVSswMUI3CitrZXljb2RlIDQ1ID0geAorCUFsdEdyIGtleWNvZGUgNDUgPSBjb3B5cmlnaHQK
K2tleWNvZGUgNDYgPSBjCisJQWx0R3Iga2V5Y29kZSA0NiA9IFUrMDBFNworCVNoaWZ0IEFsdEdy
IGtleWNvZGUgNDYgPSBVKzAwQzcKK2tleWNvZGUgNDcgPSB2CisJQWx0R3Iga2V5Y29kZSA0NyA9
IGRlYWRfY2VkaWxsYQorCVNoaWZ0IEFsdEdyIGtleWNvZGUgNDcgPSBkZWFkX29nb25lawora2V5
Y29kZSA0OCA9IGIKKwlBbHRHciBrZXljb2RlIDQ4ID0gZGVhZF9zdHJva2UKK2tleWNvZGUgNDkg
PSBuCisJQWx0R3Iga2V5Y29kZSA0OSA9IGRlYWRfdGlsZGUKK2tleWNvZGUgNTAgPSBwZXJpb2Qg
cXVlc3Rpb24KKwlBbHRHciBrZXljb2RlIDUwID0gcXVlc3Rpb25kb3duCitrZXljb2RlIDUxID0g
Y29tbWEgZXhjbGFtCisJQWx0R3Iga2V5Y29kZSA1MSA9IGV4Y2xhbWRvd24KKwlTaGlmdCBBbHRH
ciBrZXljb2RlIDUxID0gZGVhZF9iZWxvd2NvbW1hCitrZXljb2RlIDUyID0gY29sb24gZWxsaXBz
aXMKKwlBbHRHciBrZXljb2RlIDUyID0gcGVyaW9kY2VudGVyZWQKK2tleWNvZGUgNTMgPSBzZW1p
Y29sb24gZXF1YWwKKwlBbHRHciBrZXljb2RlIDUzID0gVSsyMjQzCisJU2hpZnQgQWx0R3Iga2V5
Y29kZSA1MyA9IFUrMjI2MAorCisjIFNwYWNlYmFyCitrZXljb2RlIDU3ID0gc3BhY2Ugc3BhY2Ug
bm9icmVha3NwYWNlCisJU2hpZnQgQWx0R3Iga2V5Y29kZSA1NyA9IFUrMjAyZgotLSAKMi40OS4w
Cgo=
--00000000000088665206316c03ad--
