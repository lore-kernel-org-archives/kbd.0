Return-Path: <ruben10post@yahoo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.de; s=s2048;
 t=1640361679; bh=W2uXeUmjH2PklD/B2HYptgWvOJei5ZzooDBWHdyxGhs=;
 h=From:To:Subject:Date:References:From:Subject:Reply-To;
 b=OGOPaB0RReuNxCPiqlVJJTpfhsCy0lD2v5iq1c4M55UtDZv894ky49BCBJgEbXNiN1nuDS0Vx7SFzGSVki/SVsUA30B8UJs882Y934z3MITr8h96yUxJ1bgUIJS2mCeZ4Cb9rHhXZDyGtXnOiOIAXmt7p/75Uw1F5LB8iBT9Mgjr7FT886YL1lbDNWw8oCwsguxTq8Qf7wFVFgyShz+oQyRch1MMpvoS1gsw6j4FsbVMNMtPMMO7O6VLqJEKpfAv4lrZxBEPg1GFp7rKPnGAsftSMaNxPJXUP3E1DIZMeRIw1AQZAFoy2t2RBScwLuWYEmr8/1N8sWCf23lQJgZWdw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1640361679; bh=eeQWSWWrM6ihxVcZNzqsDmHJwB6WDeJG7TWbxKKdKIV=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject;
 b=nHB7BL0F7FId0fUQEVx+c+7yhBQiaTgrPz4ACANw8FfdKjZD8T8WplWf1Xaa0zohCqrx9teSypW3ZgeMVE/63se99GvSYf+Nfbl7Ets2ZurDqmHFfHjETNUvZHEuhJROOEw65OPDaM/dMD6dna3/AWsejJPNxMEeCMlX5SAJQOnjMcri0cntGlcnppkvuV8s5cithlCBbi26mpe1o8hwj7v2TpHgy0CDff/GSljxKVDO5Sws83s7TTu0JwqywPpPueVHyN4DKmxJzjTdbt+PoxCboev7U/6k5hcoFqDL+EqkS03wfHdSC2TINQ+Q067FcXX1Kj/Bf+0ykz1ooBN7qg==
X-YMail-OSG: VcLXgqQVM1ksKp3dn7AbUuoR_2Osi9Dz.mAPi4FplRKJLvDIv2WRKJsMqJdeC5m
 LmyOuK0VhW3xko21UWVqkh89qGu_D0fkKOuOHMPUpGuvy3KTT1157aayMVw97oYepGOC5eNGHmoX
 HrxCxv6yqPstrB9P3K1f30LDqdooBpeDSzxs31BOrHoKK6NykIrzUEXHmzRuTSjpQYvY0Lmn6NKf
 rSB2oy8uT3SH0ZVchFJltUL7DuSic2s_MbSER4j1rmHVYhotByKlURWc5Ak87Y_A_zUeEqbMPgEt
 JwYcDccVH47ZQ92X8zZvt2MnOJJmTId.NJiljqF_38Fg4nZ4jE6GnXBH8u35wlA8Tvvl0vsIqphS
 9.GEVKz11MxbIcthMeIWEdUZxkNsi0riK9dQuQcEkvknWkb8MulWKjoJ_50v_ytU8SV5_YaAm_g0
 iF7dsvcaQPr4a3woiAt8WQ_HZmy7ZQjuktkWuZPCCAqp7oZuqHF1AtV0T8ArIRPxScvCR8FTnIMN
 _M3r9MhLyMG3Y4cu6pTnwKWWKquUpr0alyF_.qVPXOAjBn6IMNMrXfJU8.beW1puNzU536tM6fBF
 aUF.WZ.CM35YfUCG3PEadhddO06zr0bWI97EmrUdVPmPr.xAnAY21IEf_Qotq1dT9urW4S6eqWFU
 T12r_c1AmDbijAFqndmRbDN7h9jdtn.9F1J1SKrTzvjiouhMpGFot2n9THmBmzoGXDbWN7.outym
 WvfBISBHEeoVDa.lkFEIV9PpTg5mtLbbyTpZLcVEZMGKhyH.DkybkQtk4kCuqW2v8_L28xG2Fvmc
 SpIO7lUtvpBw8EDk0_ZIzVdqMo0Il1j9kp7mgMy2tNcFZevRadEpReQ5_XeDzQ8ECqJKnbrrrGlB
 zu3Qvi56hpO3s7w.WMOCsvWtUrAhFbJi5ArcEt8Ktb.Tw1YOQHc2HMew7pbQjGrNyf_ZWgohpryR
 EP5tqKyTbh6ImJ.D3V.ubaqpNm2ly9D5lGGpnfYsBAtx12gBUMD8warQigmiZ8sHRsdjE8bLbwsJ
 lI29TJNWrVekWWot8TDD69TYEPCc7gI3u.5sa9V2qpN4llsfYpOUKzGR9hvKbi9pi_vyCeJh55I0
 Vv_FyKM1AmdYGpczk06tc._2bje2Krff99DyCS3hHhjbKDXBNu1BFv4uzy5_kHrPDJlF5eNzirUc
 ZuKBe37fy294XAAhYHlfPif9vLlQ1d1UYyNFegFn7_8oQW2QCWB_C7KnwcDS.kJY5HevPd.yXx_d
 cCLl2Aaz3b5vVr8MqMc6vzgw243zp3TeeQC6Zl3QP7mNG_UsorRV6iP.GbpBpeEG73GxVbbX9q..
 eC5ZSylDMbQfFtA_vNeRpImPvkbirJY3XoIu0Fn130s4pYPtNdUFX4HMFTuk5Bdaf2BTtLjCZu7U
 1EwuTRAc296j2gBZTTKKvcjD9AE3cF.8FnI3S92td8WErf4.Y0PQQL1zH9mtabtWx7dVMqErmGAQ
 _yKdqUNL_th1tPMQuaCVcLyt8_HyxtFJREotcOGEZxvxDAelwjDB5BdSlfyhHbJQAbh8n_pF2YDy
 .sVWYe7qyQvFVWOUjW4BMZb1uCnG3Klz0U.G24X2j_oNFUWrVFjH8CEWix2DME90sjjOenjIJ2NG
 Q5ls_CHGM7YiY6IMg.f6hn7qcw4Mytg2WHx.3o5YbRQzYMz4vQA8kbxn92AvkwEbA0kvJ8CzWerL
 y3Q5nuzBfWoAQ1bfDYOt.zEGoVeQCVh8M_6rSz.eMIuM5sa7N0xZ0JGAGPqxwVCDhAMbETQh0kY_
 rL7fvhOjghMGQniXNMkjTaBnWC8LwTYXpBt9R..9MFu.PhBebkzVzU7fj7Rqbn_b1nL_7n.6CBzd
 AuzBWcO1p3mtMqRfjaM4h8G9FFrNlth35S2ftZuNFgZQzBUNgg1eEzzd1aXVbeFtoLHgFHKK2NWa
 cC5u5bUc0khpWea4COaQcE3Taw5nHJnsOpfLSuv4wpesgJ_s5zAzn8MjpX2udNrul3sJhIWQkjEa
 k8Trw6aKpd94ewyppcMw9FEml.gwPRsPPX0M.2KwB9CsIa5GJWYYW7OPGYOZ0T.jiyjxERiRz0Fc
 XCaSMZ9efRq_qsfIO6065ZkyYb4d97ElcVbuVDHN566bS7kr_2WsZLvZK47Y4oD9RjD2Af4vK64_
 wW7asWTKD2PRVZv4chN_AS1YgQo_ImuEpeAq87_S_hESQa3VF2KgyoyKZATkcwHHMY6_jd33Q8Uk
 OeW.j1wIFXpBcTnNEiPpPJVOZu7zVbmEtsMb6UuVfpvLGkmP5z4h_UM4oygZ6HYWpjoziwMHdyzI
 qMQ--
X-Sonic-MF: <ruben10post@yahoo.de>
From: "R. Diez" <rdiezmail-temp2@yahoo.de>
To: kbd@lists.altlinux.org
Message-ID: <e12b4003-8661-4325-4af4-3af082910b94@yahoo.de>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: quoted-printable
References: <e12b4003-8661-4325-4af4-3af082910b94.ref@yahoo.de>
X-Mailer: WebService/1.1.19498
 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo
X-Mailman-Approved-At: Tue, 18 Jan 2022 00:02:05 +0300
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
Date: Fri, 24 Dec 2021 16:01:26 -0000
X-Original-Date: Fri, 24 Dec 2021 17:01:16 +0100
X-List-Received-Date: Fri, 24 Dec 2021 16:01:26 -0000

Hi all:

I am using Ubuntu 20.04.4, with the MATE Desktop Environment, on a=20
Lenovo ThinkPad T440s laptop.

I believe that the right keyboard model for this laptop is a "Lenovo=20
(previously IBM)", "IBM Space Saver".

On xkeycaps, I think the right model is "IBM", "ThinkPad 770".

I have 2 keyboard layouts installed: Spanish and German, and I am having =

difficulty typing some common ASCII characters like '<', '>', the pipe=20
symbol '|', etc. That is very annoying when working on a shell console.

When using the Spanish layout, I can get '<' and '>' by holding the=20
right Alt key and one of the shift keys, and then pressing 'x' or 'z'=20
(it may be 'y', because 'y' and 'z' and swapped on German keyboards).

However, when using the German layout, the same key combinations=20
generate some Unicode variant of '<' and '>', namely '=E2=80=B9' and '=E2=
=80=BA', which=20
the shell does not recognise as redirection indicators.

I haven't managed to type the pipe symbol ('|') yet with the German=20
layout, so I am constantly switching layouts.

Is there an easy way to fix these annoyances? Or do I have to learn how=20
to create my own keyboard layouts?

I am completely unfamiliar with Linux keyboard support. Is the kbd=20
project the right place to ask at all?

Thanks in advance,
   rdiez


