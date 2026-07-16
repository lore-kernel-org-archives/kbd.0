Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38BA2EEE85
	for <kbd@lists.linux.dev>; Thu, 16 Jul 2026 08:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.41
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1784191695; cv=pass; b=l/7m5hDpWCUUDSwBheqWrcJ27naetN6l9g42P8Su3lPk4CcVNOjUY2HybVCs32QXOo4Uc/TDFtzc64vA7Uk6zK1MH+SJV+b48B5SMjKOYJyvCGJa4il7pJmEAQK8TeYuQ5hiJWiiHDh3yyjmzoN+oIEDes4/iFRngKepF019kKA=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1784191695; c=relaxed/simple;
	bh=EBicL0F9Coo8umYw/hyTVkeR1S7SgNYUsyLN2PUPKN4=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=d9mbuvVoVpwnlenr6T/q7GXhwyVDmIKeRl3RfgLWQjMEgTreXyrZHO4uSbIgh5hWNQcx/kx7eK4I1aFxz20W4RHDgsxwrrbfuB4f9ucRkITB3eJLJENR6uqNBE4Xb8N+mBl84ambbqJmMH0SYj48AcHj3nTBoRZr9AQGRSeeoI8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=FZPftpNI; arc=pass smtp.client-ip=209.85.210.41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="FZPftpNI"
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-7eb4d532e65so2483477a34.0
        for <kbd@lists.linux.dev>; Thu, 16 Jul 2026 01:48:09 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1784191686; cv=none;
        d=google.com; s=arc-20260327;
        b=YgWGNcaHRf/0FdAV6oULwQpXS5aQW5b40hr+8xD3/wY9P9E0eIlVMldHY3MT5pCmm6
         g8D2aib+Ya81w+bnlSAGqD7frQJKTUm02wSGAKMhwIEv1aTd1UHic0wEIUhVAaL7IiW9
         ayVT7ovKJLHb1wkCBY4foPcwik8uiQydlM+gn0gRv/bpPKWoSC2B/C5PuCqZMDtpUaIA
         TgYSaJzkdRAdwQYmhUAx7iDBS1Tgr19WeCQ4IdYXAR13G1cZvgu0FhCOY4OhyEfheCnB
         hTvRJedLI/7JZh8Ykk+uN1Q4VPqQsnf87myUT6DarhmuHvzDxnwbLcJHhKfKT+3t5dH4
         BbIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=UFrVcQw9MzP9h+NyohauOsXi7IJYAxD1HtQ4Rh0fal0=;
        fh=h/KIGkzLxod+3B0Og5qQKgJJcRxPCdW0SRR8hcKzfxk=;
        b=sJhMQAqkbVIhyzuooge31VPWrPPTgsVgzGuNxyp4IuG8MRBsbr5snGOnRWShwye4Dl
         PGdWptmSmuj0Kzz4pLzyez2H9DuTFkFD4/fVaw9mQYL2X0m+e3/jCs4SKVG0iGd6gUxn
         skiY/+6Yh9hFLQUgoHftPD1qh+EfOWvSnFxm+yZ+/ZJWEsp/39Nee56bPkZOEmrEYX8G
         wz0+zLnCebn8xx+lwD4bmBU7ZWpHqO6tyAlwd/thMnw9dcbEysep4GNRDqeWhi/23GST
         +poDCwRwaioi0TlfqQAmdCRZdItUvGdo2U1/TRjucvLNp0w/d1UCd6NSBiCbz6dAemm7
         xGEg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1784191686; x=1784796486; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFrVcQw9MzP9h+NyohauOsXi7IJYAxD1HtQ4Rh0fal0=;
        b=FZPftpNIObRQl/wuaoR3Le5GiYTqlryaKEiUsEY4PCaYMWYqEHzAqGSnHx5s7xnr4d
         r4hhVcztHqWacDO1lINyKfl9VqnC/5mMXKApIkJA1NHgB/kAbEB2CwUK14klBazJ3WCo
         ogOd+vdeZOBYpJrpokAIzJG3dbJSF1SUTVnU8qO4/jn7IDOzSFvT1jXvPlrbm+Fd56fN
         rqKmSkn2XqYm37tt+RpSGRhJ4o9SI4t28lhCvYOGZskq2FmeXXRhbzqqLHbhOKre1WgA
         cnI3VSH4ifxeP1WSILOZxQWfqYEaprZ1bPHbVd9BCWc+wiMTAILwIsRjEtdkUNkEn+M2
         qQ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1784191686; x=1784796486;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UFrVcQw9MzP9h+NyohauOsXi7IJYAxD1HtQ4Rh0fal0=;
        b=iZ6lXuEUfRww8Waz2sXVuBDcb0T67KBB6AEbCy+Uoh4PIA3uI5ktWbflhKJ78DQxK4
         3Yg0K1P0el3DD6PBYpwXPkmsS64Ma5LgDc8tv7o3kR4anqpaL3oLuzF9gzPDVQWT4OQK
         lh1tgwo+RT86mdWtBPI+MPTyWjRkpDQcPacWihVkP3Hjo9akwzLx5KztBz2XTGHFUDwi
         PqNCo1+FR/vDwo42qfyr3/foIl665Mi3NI0xWkLqnHJV/wNvTwp+PF6GP9D2g0URvQYt
         fcWXKZMrbSVykMcEk27uAHb2Y8K4Y9/4kXVXlRfZgzyV1X2A3JsvEpmBaEs8WNce9stO
         q1TA==
X-Gm-Message-State: AOJu0YzpsoTnlbjjHBE6WY1qvraJwT8VATvIrnBVelD57jeP88cg0Epn
	rnAnZOcEGBnUJVFQCnbjcu9DZ8F8jWD55044MxEdE6M/FM5yKD/6GBVxIK5Z7E2y946QeXpFDcd
	t6pH/orR3Uj7/Z6oAZ2RiFQ0xa2eTo+7au7GwXL/eZg==
X-Gm-Gg: AfdE7clLsj12MKacKNk4U0aAaafSTIU0/P08pOmRG/jvo0AiNIWQcfsMXA3SytNmjv3
	HI+o0wTY9sg0PBsVzqoxfQghfPWvOxXyOmr9MxzddCekxhI3OnZY5X9LD+tu54mdGKacMTJp+72
	R2o1UjEz0Q2C41BKKe93U212q8BTRFSe41H1eJ0+xJegYHqxyoohhhDYj1saVdHUNxtBSXNuw2w
	YrTjLKQe/il2tWZGAUeoplo4xudikEDfVIVA3tmDo49ncwl1GmT/sugj2k1ems2Ums7lOywAIy0
	Y7ralrmE7N2PP82SbkyydEnwSA89EQ==
X-Received: by 2002:a05:6820:c8a:b0:6a1:857f:787b with SMTP id
 006d021491bc7-6a3da05b803mr4004389eaf.55.1784191685833; Thu, 16 Jul 2026
 01:48:05 -0700 (PDT)
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Sakib Sarkar <sakibsarkar74@gmail.com>
Date: Thu, 16 Jul 2026 14:47:35 +0700
X-Gm-Features: AUfX_myu_7NorHE0nBsxiEhf-EhfGhyImozt5M16fUThLi-ynbrOpmzUKJS5i4E
Message-ID: <CAFZjH1OGMXy-zFg1OddhYcyhcz3gtnhfpB-pHhvbejLa3xAEdw@mail.gmail.com>
Subject: Security: OS command injection.
To: "gladkov.alexey@gmail.com" <gladkov.alexey@gmail.com>
Cc: kbd@lists.linux.dev
Content-Type: multipart/mixed; boundary="000000000000a587590656b67f16"

--000000000000a587590656b67f16
Content-Type: multipart/alternative; boundary="000000000000a587580656b67f14"

--000000000000a587580656b67f14
Content-Type: text/plain; charset="UTF-8"

Hello,
The report is a markdown file and attached.
Please let me know if more information is needed

Thanks
Sakib Sarkar

--000000000000a587580656b67f14
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail-ii gmail-gt" id=3D"gmail-:22h" style=
=3D"direction:ltr;margin:8px 0px 0px;padding:0px;font-size:0.875rem;overflo=
w-x:hidden;font-family:&quot;Google Sans&quot;,Roboto,RobotoDraft,Helvetica=
,Arial,sans-serif"><div class=3D"gmail-a3s gmail-aiL" id=3D"gmail-:22g" sty=
le=3D"direction:ltr;font-style:normal;font-variant:normal;font-size-adjust:=
none;font-kerning:auto;font-feature-settings:normal;font-stretch:normal;fon=
t-size:small;line-height:1.5;font-family:Arial,Helvetica,sans-serif;overflo=
w:auto hidden"><div id=3D"gmail-avWBGd-187"><div dir=3D"ltr">Hello,<br>The =
report is a markdown file and attached.<br>Please=C2=A0let me know if more=
=C2=A0information is needed<br><br>Thanks<font color=3D"#888888"><br>Sakib =
Sarkar</font></div><div class=3D"gmail-yj6qo"></div><div class=3D"gmail-adL=
"></div></div></div></div><div class=3D"gmail-hq gmail-gt" id=3D"gmail-:222=
" style=3D"font-size:0.875rem;margin:15px 0px;clear:both;font-family:&quot;=
Google Sans&quot;,Roboto,RobotoDraft,Helvetica,Arial,sans-serif"></div><br =
class=3D"gmail-Apple-interchange-newline"></div>

--000000000000a587580656b67f14--
--000000000000a587590656b67f16
Content-Type: text/markdown; charset="UTF-8"; name="kbdfile-command-injection-report.md"
Content-Disposition: attachment; 
	filename="kbdfile-command-injection-report.md"
Content-Transfer-Encoding: base64
Content-ID: <f_mrn7fwol0>
X-Attachment-Id: f_mrn7fwol0

IyBDb21tYW5kIEluamVjdGlvbiBpbiBsaWJrYmRmaWxlIERlY29tcHJlc3Npb24gRmFsbGJhY2sK
CioqQ1dFOioqIENXRS03OCAoT1MgQ29tbWFuZCBJbmplY3Rpb24pIAoqKkNvbXBvbmVudDoqKiBg
c3JjL2xpYmtiZGZpbGUva2JkZmlsZS5jYCDigJQgYGtiZGAgcHJvamVjdCAobGVnaW9udXMva2Jk
KQoqKkFmZmVjdGVkIGNvbnN1bWVyczoqKiBgbG9hZGtleXNgLCBgc2V0Zm9udGAsIGBwc2Z4dGFi
bGVgIAoKLS0tCgojIyAxLiBTdW1tYXJ5CgpgbGlia2JkZmlsZWAsIHRoZSBzaGFyZWQgZmlsZS1v
cGVuaW5nIGxheWVyIHVzZWQgYnkgYGxvYWRrZXlzYCwgYHNldGZvbnRgLCBhbmQgYHBzZnh0YWJs
ZWAsIGJ1aWxkcyBhIHNoZWxsIGNvbW1hbmQgc3RyaW5nIGZyb20gYW4gdW5zYW5pdGl6ZWQgZmls
ZSBwYXRoIGFuZCBleGVjdXRlcyBpdCB2aWEgYHBvcGVuKClgIHdoZW4gaXRzIGluLXByb2Nlc3Mg
ZGVjb21wcmVzc2lvbiBmYWxsYmFjayBpcyB1bmF2YWlsYWJsZS4gQSBwYXRoIGNvbnRhaW5pbmcg
c2hlbGwgbWV0YWNoYXJhY3RlcnMgcmVzdWx0cyBpbiBhcmJpdHJhcnkgY29tbWFuZCBleGVjdXRp
b24gaW4gdGhlIGNvbnRleHQgb2YgdGhlIHByb2Nlc3MgcnVubmluZyB0aGUgYWZmZWN0ZWQgdG9v
bC4KCkJlY2F1c2UgdGhlIHZ1bG5lcmFibGUgY29kZSBsaXZlcyBpbiB0aGUgc2hhcmVkIGxpYnJh
cnkgcmF0aGVyIHRoYW4gaW4gYW55IGluZGl2aWR1YWwgYmluYXJ5LCAqKmV2ZXJ5IGNvbnN1bWVy
IG9mIGxpYmtiZGZpbGUgaW5oZXJpdHMgdGhlIGJ1ZyoqIOKAlCB0aGlzIGlzIG5vdCBzcGVjaWZp
YyB0byBvbmUgdG9vbCdzIGFyZ3VtZW50IHBhcnNpbmcuCgotLS0KCiMjIDIuIFRlY2huaWNhbCBE
ZXRhaWxzCgojIyMgMi4xIFJvb3QgY2F1c2UKCkluIGBzcmMvbGlia2JkZmlsZS9rYmRmaWxlLmNg
OgoKLSBgb3Blbl9wYXRobmFtZSgpYCBpbnNwZWN0cyB0aGUgZmlyc3QgdHdvIGJ5dGVzIG9mIGEg
ZmlsZSBmb3Iga25vd24gY29tcHJlc3Npb24gbWFnaWMuIElmIGEgbWF0Y2ggaXMgZm91bmQsIGl0
IGZpcnN0IHRyaWVzIHRoZSBjb3JyZXNwb25kaW5nIGluLXByb2Nlc3MgZGVjb21wcmVzc29yIChs
b2FkZWQgYXQgcnVudGltZSB2aWEgYGRsb3BlbmAgYWdhaW5zdCBsaWJ6L2xpYmx6bWEvbGlienN0
ZC9saWJiejIpLgotIElmIHRoYXQgZGVjb21wcmVzc29yIGlzIHVuYXZhaWxhYmxlIChsaWJyYXJ5
IG5vdCBpbnN0YWxsZWQsIGBkbG9wZW5gIGZhaWxzKSBhbmQgYEtCREZJTEVfSUdOT1JFX0RFQ09N
UF9VVElMU2AgaXMgbm90IHNldCwgaXQgZmFsbHMgYmFjayB0byBgcGlwZV9vcGVuKClgIChrYmRm
aWxlLmM6MTQ54oCTMTY3KToKCmBgYGMKc3RhdGljIGludApwaXBlX29wZW4oY29uc3Qgc3RydWN0
IGRlY29tcHJlc3NvciAqZGMsIHN0cnVjdCBrYmRmaWxlICpmcCkKewoJY2hhciAqcGlwZV9jbWQ7
CgoJcGlwZV9jbWQgPSBtYWxsb2Moc3RybGVuKGRjLT5jbWQpICsgc3RybGVuKGZwLT5wYXRobmFt
ZSkgKyAyKTsKCWlmIChwaXBlX2NtZCA9PSBOVUxMKQoJCXJldHVybiAtMTsKCglzcHJpbnRmKHBp
cGVfY21kLCAiJXMgJXMiLCBkYy0+Y21kLCBmcC0+cGF0aG5hbWUpOwoKCWZwLT5mZCA9IHBvcGVu
KHBpcGVfY21kLCAiciIpOwoJLi4uCn0KYGBgCgpgZnAtPnBhdGhuYW1lYCBpcyB0aGUgY2FsbGVy
LXN1cHBsaWVkIHBhdGgsIHNldCBkaXJlY3RseSB2aWEgYGtiZGZpbGVfc2V0X3BhdGhuYW1lKClg
IG9yIGNvbnN0cnVjdGVkIHdpdGggYW4gYXBwZW5kZWQgc3VmZml4IChgLmd6YC9gLmJ6MmAvYC54
emAvYC56c3RgKSBpbiBgbWF5YmVfcGlwZV9vcGVuKClgLiBJdCBpcyBuZXZlciBzaGVsbC1xdW90
ZWQsIGVzY2FwZWQsIG9yIHZhbGlkYXRlZC4gYHBvcGVuKClgIGludm9rZXMgYC9iaW4vc2ggLWNg
IG9uIHRoZSByZXN1bHRpbmcgc3RyaW5nLCBzbyBzaGVsbCBtZXRhY2hhcmFjdGVycyAoYDtgLCBg
fGAsIGBgIGAgYGAsIGAkKClgLCBldGMuKSBpbiB0aGUgcGF0aCBhcmUgaW50ZXJwcmV0ZWQgYnkg
dGhlIHNoZWxsIHJhdGhlciB0aGFuIHRyZWF0ZWQgYXMgYSBsaXRlcmFsIGZpbGVuYW1lLgoKIyMj
IDIuMiBUcmlnZ2VyIGNvbmRpdGlvbnMKClRoZSB2dWxuZXJhYmxlIHBhdGggaXMgcmVhY2hlZCB3
aGVuOgoxLiBBIGZpbGUncyBtYWdpYyBieXRlcyAob3Igc3VmZml4LCB2aWEgYG1heWJlX3BpcGVf
b3BlbigpYCdzIHJldHJ5IGxvZ2ljKSBtYXRjaCBhIHN1cHBvcnRlZCBjb21wcmVzc2lvbiBmb3Jt
YXQsICoqYW5kKioKMi4gVGhlIGluLXByb2Nlc3MgZGVjb21wcmVzc29yIGZvciB0aGF0IGZvcm1h
dCBpcyB1bmF2YWlsYWJsZSBhdCBydW50aW1lIChtaXNzaW5nIHNoYXJlZCBsaWJyYXJ5IGRlcGVu
ZGVuY3kpLgoKVGhpcyBtYWtlcyB0aGUgYnVnIGxhdGVudC9lbnZpcm9ubWVudC1kZXBlbmRlbnQ6
IG9uIHN5c3RlbXMgd2hlcmUgemxpYi9saWJsem1hL2V0Yy4gYXJlIGFsd2F5cyBwcmVzZW50LCB0
aGUgaW4tcHJvY2VzcyBwYXRoIGlzIHRha2VuIGFuZCB0aGUgc2hlbGwgZmFsbGJhY2sgaXMgbmV2
ZXIgcmVhY2hlZC4gT24gbWluaW1hbCBvciBzdHJpcHBlZC1kb3duIHN5c3RlbXMgKGNvbnRhaW5l
cnMsIGVtYmVkZGVkIGltYWdlcywgY3VzdG9tIGluc3RhbGxzKSwgdGhlIGZhbGxiYWNrIGJlY29t
ZXMgbGl2ZS4KCiMjIyAyLjMgUHJvb2Ygb2YgY29uY2VwdAoKYGBgc2gKIyEvYmluL3NoCiMgUG9D
OiBjb21tYW5kIGluamVjdGlvbiB2aWEgdW5zYW5pdGl6ZWQgcGF0aCBpbiBrYmRmaWxlIHBpcGVf
b3BlbiBmYWxsYmFjawpzZXQgLWUKV09SSz0iL3RtcC94OyB0b3VjaCAvdG1wL1BXTkVEICMiCm1r
ZGlyIC1wICIkV09SSyIKcHJpbnRmICdceDFmXHg4Ylx4MDhceDAwXHgwMFx4MDBceDAwXHgwMFx4
MDBceGZmJyA+ICIkV09SSy9ldmlsLmd6Igpsb2Fka2V5cyAiJFdPUksvZXZpbC5neiIgMj4vZGV2
L251bGwgfHwgdHJ1ZQpbIC1lIC90bXAvUFdORUQgXSAmJiBlY2hvICJWVUxORVJBQkxFIiB8fCBl
Y2hvICJub3QgdHJpZ2dlcmVkIChpbi1wcm9jZXNzIGRlY29tcHJlc3NvciBwcmVzZW50KSIKYGBg
CgpXaXRoIGxpYnogYWJzZW50LCBgbG9hZGtleXNgIHJlc29sdmVzIHRoZSBnemlwIG1hZ2ljLCB0
aGUgaW4tcHJvY2VzcyBkZWNvbXByZXNzb3IgcmV0dXJucyBgTlVMTGAsIGFuZCBgcGlwZV9vcGVu
KClgIGV4ZWN1dGVzIGBnemlwIC1kIC1jIC90bXAveDsgdG91Y2ggL3RtcC9QV05FRCAjL2V2aWwu
Z3pgIHZpYSB0aGUgc2hlbGwg4oCUIHRoZSBgO2AgdGVybWluYXRlcyB0aGUgaW50ZW5kZWQgY29t
bWFuZCBhbmQgcnVucyB0aGUgaW5qZWN0ZWQgb25lLgoKLS0tCgojIyAzLiBSZW1lZGlhdGlvbgoK
MS4gKipQcmltYXJ5IGZpeCDigJQgZWxpbWluYXRlIHRoZSBzaGVsbCBlbnRpcmVseS4qKiBSZXBs
YWNlIHRoZSBgcG9wZW4oKWAtYmFzZWQgZmFsbGJhY2sgd2l0aCBhIGRpcmVjdCBgZm9yaygpYC9g
ZXhlY3ZwKClgIChvciBgcG9zaXhfc3Bhd25gKSBjYWxsIHVzaW5nIGFuIGFyZ3YgYXJyYXksIHNv
IHRoZSBwYXRoIGlzIG5ldmVyIGludGVycHJldGVkIGJ5IGAvYmluL3NoYDoKCmBgYGMKc3RhdGlj
IGludApwaXBlX29wZW4oY29uc3Qgc3RydWN0IGRlY29tcHJlc3NvciAqZGMsIHN0cnVjdCBrYmRm
aWxlICpmcCkKewoJaW50IHBpcGVmZFsyXTsKCXBpZF90IHBpZDsKCglpZiAocGlwZShwaXBlZmQp
ICE9IDApCgkJcmV0dXJuIC0xOwoKCXBpZCA9IGZvcmsoKTsKCWlmIChwaWQgPT0gMCkgewoJCWR1
cDIocGlwZWZkWzFdLCBTVERPVVRfRklMRU5PKTsKCQljbG9zZShwaXBlZmRbMF0pOwoJCWNsb3Nl
KHBpcGVmZFsxXSk7CgkJZXhlY2xwKGRjLT5jbWRfdG9rZW4sIGRjLT5jbWRfdG9rZW4sIGZwLT5w
YXRobmFtZSwgKGNoYXIgKilOVUxMKTsKCQlfZXhpdCgxMjcpOwoJfQoJY2xvc2UocGlwZWZkWzFd
KTsKCWZwLT5mZCA9IGZkb3BlbihwaXBlZmRbMF0sICJyIik7CglyZXR1cm4gKGZwLT5mZCA9PSBO
VUxMKSA/IC0xIDogMDsKfQpgYGAK
--000000000000a587590656b67f16--
