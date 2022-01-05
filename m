Return-Path: <ruben10post@yahoo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.de; s=s2048;
 t=1641397762; bh=qFcHxD+RHu6kyrkOSxjuknHhZnttIZH50y+urR5mmjU=;
 h=From:Subject:To:Date:References:From:Subject:Reply-To;
 b=DIGn5zuqF1hBqEHuh7rl3X3xHg+xafEMK0xqCyyuShxjJFDrtK28lHAe5Me4YGYCqTb445Cz/q0tfzAvzbCVm3snjyRneTfhl/jOex8tnSlm2Y0bhAVTP9Q73Z8aPbIacQeCXkrHiIMBaAZ+r81GRZ/VgWdgDCiV4OKURmgJ+6cDSvNdSvdhNDLnDIt8MwFlFCmMogwJrOyDmgP1GK50RWTNGYVdn8fzl5hM9xnvTGWSvM+jAIBCNp+TfkoZg2ITZAOebOb+PjWEztnDCOdk1V7AS8lCn8yGlcYBQTXSn8NeZQo/YqGXSgXOst+PovqZTRkgAiW8z1xOSbbAmIrGKg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1641397762; bh=wJEtC5jbUhW3e5XVPzOELONzLoGJw5HMNHu6ntQoTSa=;
 h=X-Sonic-MF:From:Subject:To:Date:From:Subject;
 b=bXKYQRc2lGZcq2V5zzkU9EvC3Fwc/6cvHSVyd4SSVpUEMZfEvaSm76wOcgrkby0ZjKi3wdGZr5Cvgx0dHIYtA4SdKHrmB2ohsudYJKEfiAuchGLJAs34NdaLmjZ8YUXjEPTgVJvgoiwQFE5I1r72pAaeTq5s66OnP3EKR/DSYFsW5hmwu5FppB65rre2j34ZyhA0JnqtWUxWQ/mtOeOfLlT6LxOISSaRm5osYJOoyC/WaKkh38btAf51+VjGlaoXDDgH1jUhVDMER/EfME4YZJgJ6/pu6WjTjrpapEz9FOnNwusrKXx76n09UtvpQ4kHPiMzV4KmltPe/RJNNNHSDA==
X-YMail-OSG: _bqF.FIVM1mclVZn5fLQOJ84r6l0EYrqcu7Mwn1m8F44NHJfCSGh.XEVIkyyej0
 MFrZWD54z5kv39QFR6PkW3gG8GUW89nKU5AQPrYUvaav8ji8kWwh673Ly9q3wSDQQqEMX5xz.MxV
 LENQDA.v5rMHwomzLcwjsJdhWEfme3WZqeBTVI0lap2kE9N_VPGEfRc5c2G80N7bd4huv0GKXN46
 yOZhVFtjXlxrBAYXeKW_Wt54RWiTbyDt9chbU85iC57sYcJ_Hlp6Z6_4bTuPjojlaOD0cHJjimE1
 xJnei.E4XD8D5sLOy99Jn2n8zahcl3RWcHVyWR9bG.xi1rxc_BFXk0tNFfxbkMkhFK7A3mfXu85G
 N_eEk236OZ.yf1JIe_U0Fy_z5tkWy4GVT3Dh3GXu3oJUqISbZI7EH.iAAlv3zQ9rJ7bg7vYuEcVY
 1rGGGRlr._E13pGGFmra2GiCkhxeaZ8gOtbSI.dzZjd0rBNUBrFcDlEc_7NO7inQty4I9di7DPAR
 Heva.Ke_XkBGBFDUX78oAY7u1RG593pHdL65tXm.STSVDjP_R73b_DmDOzYZa5BXlJBtLACh7KYD
 STEEV5yzQIjK9SDBRVEMX6HqqPKqfH9IUc3O6UOQK0AevfWtW9Itp_8WWhY4Cxh9_uW3kmsYBLVl
 7Magg_FOg.a_hcaC8rjee6vIeMMK84X2BWapsE3u7fe1awAfQ90LeGU0jfVVknfN7vV.erezwDKJ
 tefKdclrzeHhdUq8ZEQTHqASRhzsmW4zvJ4N7ETvKQrRYHlnwvdfSuwStQP3pqLitWpOrbhA5fa8
 IjEOwdyI.fnmz56UeR7bQKT3yEF.S3Abs84a7Aa4J3prCpGXKfrGsOk0Z1X7WRg0tC.lm5Cf2UYh
 e1nN45i8UUBwFd03rcaC.zMw1dZYuPOyHiNm0hLJQFEJq8DYnVDEbxl_68JVhubMk9E3fxxatq4D
 iEMl5s_dS..iBIHdjlK0ErpufjGLoGrMhH2c_oqVts8kASScRUV6rwcXScsl8CUDVQDp0j4sW2Zq
 7TAnVEnHHIpmpLnwKdV6EsOs40lY4bypUvLe5cdlCRzeKy3.TrPfkhjvfwsf7lltvmG7mB7Jya0t
 3e7eFLeUUmGN0Ijh6CtsyOFzC0TcwGMUBsVlJMKcnf390mnjdD5_kwdj3T8wuuCO3bjCp2dHFquw
 OqcOanUfN1el7HmbvUlbJUHofjJKP2Lj2HIw8gwb4Pre4QOrJeSU7FNK9NRMLJ69fyEWxm0wIhxZ
 ijDBlBAphCnHG21cQdVFeljvgVCAM5P0HO5FKWj6v0.Iymc6MGqGVedMprMXx.7aedS7HqggGBAW
 kbmMjflmaZWGf6_mkgEe.mSeJv5YT9bOBgorpaOReTjYdsqaO6rpGv9zX5v5qrQ8Y1Srkuf04jVH
 bNOvBfsKLKCQNiMqYRm3W76u2st3wQwaMpFbVQ0334bIE8VxPshdnpoA9xDVR29PaegGiQaP.QZ3
 2FsMDVbVCdBQeu9QYrg5i7gaZlESUZE32QxSIX0048lENRxZyd75JFWMox0qqAOnHXYnuU8qssZt
 9HGHzNq0r4iarqvpQ4zHgAZlV1gcpAYJ7jzQIItNFarTj7NiQ5nlqLhf9LtsdhbndLXVBP24euMS
 FPeQcpdNISzvoO_ZMJZw0c7lkEcH.2LE6AArdQSMACuC2sO238fW91gpOcgtqHKUniVKTeRckuQr
 W4dHGQhDqqjtothzl8Zf7uOXnnmjgPYgD73u1vdgrx7OTJk2a5iBHoS2F.hvDnJLa9rohf2uRfTd
 V_IDyVgnDZDTsLvuwyIibLZn3uB8quckLwIZk1RYROo42pgU_jrN0A7DUe0_iAfkmngm0RGvhCxg
 lu80ym2s5PcPvTBJ3_flJx7pn2B2GhohTXeo_BemOsRA3RA_CKo9J5mBbgO1XJlHpIoovqmUItqI
 3Dg8icCAYQ87_kGM4ar_ni45fSbV8mEc2IYCLpxaAydIoSpuC2Z6xY7W4cMjSZiY4fHTyFtWZPPF
 7C6f5q2DypiplQBFWAjRd3oV6j_dqu.u3NWxdOnFvB4fif6DBweOJyduJH.CwWxsYRdPJdclkN2U
 IE8x06_PL3i.NBA8zvM9Qn4l.woMp3tLA9gG3WhjNorMoKqpQWcTzyEmTfGqcA9YlpRGU1R.tdCu
 FdjC1R86VpYGoKkHfQ3oNV5yJDvS0pMhbTOIypYog3m7NA9j3qz_FknOhhdXSZ.ULs7qQivZftQf
 J1J9mV6l.FyOW8Yp3fY_imLgyRr2AZ_FHsXzAJ0jax0UmLrcUTC7NHCKwVUumykZKBA9DdNM-
X-Sonic-MF: <ruben10post@yahoo.de>
From: "R. Diez" <rdiezmail-temp2@yahoo.de>
To: kbd@lists.altlinux.org
Message-ID: <288cad40-8cbb-33af-85a5-3ee651eed3f1@yahoo.de>
Date: Wed, 5 Jan 2022 16:49:20 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: quoted-printable
References: <288cad40-8cbb-33af-85a5-3ee651eed3f1.ref@yahoo.de>
X-Mailer: WebService/1.1.19551
 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo
Subject: [kbd] Characters '<', '>' etc. with German layout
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
X-List-Received-Date: Wed, 05 Jan 2022 15:49:26 -0000

Hi all:

I am using Ubuntu 20.04.4, with the MATE Desktop Environment, on a Lenovo=
 ThinkPad T440s laptop.

I believe that the right keyboard model for this laptop is a "Lenovo (pre=
viously IBM)", "IBM Space Saver".

On xkeycaps, I think the right model is "IBM", "ThinkPad 770".

I have 2 keyboard layouts installed: Spanish and German, and I am having =
difficulty typing some common ASCII characters like '<', '>', the pipe sy=
mbol '|', etc. That is very annoying when working on a shell console.

When using the Spanish layout, I can get '<' and '>' by holding the right=
 Alt key and one of the shift keys, and then pressing 'x' or 'z' (it may =
be 'y', because 'y' and 'z' and swapped on German keyboards).

However, when using the German layout, the same key combinations generate=
 some Unicode variant of '<' and '>', namely '=E2=80=B9' and '=E2=80=BA',=
 which the shell does not recognise as redirection indicators.

I haven't managed to type the pipe symbol ('|') yet with the German layou=
t, so I am constantly switching layouts.

Is there an easy way to fix these annoyances? Or do I have to learn how t=
o create my own keyboard layouts?

I am completely unfamiliar with Linux keyboard support. Is the kbd projec=
t the right place to ask at all?

Thanks in advance,
   rdiez


