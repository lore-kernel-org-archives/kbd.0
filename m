Return-Path: <audobra@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=date:from:to:subject:message-id:references:mime-version
 :content-disposition:in-reply-to;
 bh=9eIBHY+K7rSVl+p3spZxWaqCPDhBkXiDBsrlyYqBuMI=;
 b=iRbQ087wKVhXsUPJxHGc+L0HJXkxqJ2XSLQ+ZnaHvwgv26N0rVhJe16lp8QSVIBvda
 WGoA3lpLLBcIc6n+R/d7KIUeLcltgiP+JYMSNJylISM6JxipLG+NpcVOP722Hy24/nkY
 2t4fPo7VgQG40/T2ubdBd4tY3Akb5VFK61w8fybnusrDY5lj7z1zaKOGsUPmRSwrsjtB
 tQ3aIqHV/3r8FfYi9cQm2z4AjnBfFNfSP0SR1oCS5NdWmx5EpASBgakOFogcC1gh7gT1
 1W0N76wCVbywhUyax8vZVwaIjgugHjU7ya5XhNJjiaWem6X3Vnsu0FNo6t+/uOwpDdWO
 YXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=9eIBHY+K7rSVl+p3spZxWaqCPDhBkXiDBsrlyYqBuMI=;
 b=kNylOTLqqK6Z8pNxMjbiczN8f8hNscjLaWWHDI8gEZiFq6XnocD3nto5eKjhNRgRpu
 3UVwHc9RX2Rw9ll/+mRthxuFvcozESniI5Z0XmgoM5Zu4U0Uulv9tVhTAvYzIYxFFCNx
 gjYbwIcxxKrf2P9aHaJ0DP4DBmf5GW+9gwN0ZWRN5LsTQ6OwxUrC1v+5gqsz6HJglrMy
 HWse8x+T2O/74syCIbEMePWl0xrR8Jo1r9/d0sFVYUdbuQMImTu6uugrI5bavQmxO4OS
 8AzwptPAprJ95TKFOEg/0ds5gCPFuMlCW0rEoLPe71330JIznmNLQA5Gj6UiHffg9BsZ
 1jbA==
X-Gm-Message-State: AOAM532xf6H+sT6DAPmnjBrtjWWxmQ6gtcme6TzTrw6xgDTARj5GZ979
 rBmfXe3jYe8zzsLJ5UO8VvWOL8s3b8Q=
X-Google-Smtp-Source: ABdhPJz4cOZRvAvnMVYzE5N14+rkwTJa5TsGg9yAvy5lIM+NvC61l84Y7ExZdV1lNYN1xtbuXNdSXQ==
X-Received: by 2002:a1c:ed0b:: with SMTP id l11mr13305423wmh.31.1590830831938; 
 Sat, 30 May 2020 02:27:11 -0700 (PDT)
Date: Sat, 30 May 2020 11:27:08 +0200
From: "Daniel G." <audobra@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20200530092708.GA27882@i7>
References: <20200516162009.GA8332@i7>
 <20200528220642.GA11577@llamedos.localdomain>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="Qxx1br4bt0+wmkIi"
Content-Disposition: inline
In-Reply-To: <20200528220642.GA11577@llamedos.localdomain>
Subject: Re: [kbd] Plus instead acute accent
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
X-List-Received-Date: Sat, 30 May 2020 09:27:15 -0000


--Qxx1br4bt0+wmkIi
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi:
Sorry for top posting, but after after considering and trying your answers
I've found out that the issue is more related with this.

If you try to load de Spanish keymap with:
$ loadkeys es

It takes you "somewhere" with a Spanish misconfigured map that shows the =F1
correctly, but with some issues with the acute accents, which appear, for
example, as +a instead of a-acute. I have no idea of which "default" map
could it be.

But if you put the absolute path to the map, the problem is fixed.
$ loadkeys /usr/share/keymaps/i386/qwerty/es.map.gz

I can't tell if it happens with other keymaps, because its hard to guess
with only an Spanish keyboard.

Although it can be a solution, I'm interested in understanding what can be
the problem. Maybe a cross-compilation problem?

Thank you!
 =20

--=20
----------------
Daniel Guti=E9rrez

--Qxx1br4bt0+wmkIi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEAREIAB0WIQS1raMiU5bsr7a3y3S3Wzj35iygOAUCXtIm5AAKCRC3Wzj35iyg
OAvbAP9EaK22O6bRigG7xvGyz/3feUzkbsnEOGJNWoi779xH9QD8DoySjMqHu2HO
sAt+zBe8+687ihMrzY/FpU5LvFcBBh0=
=P6bl
-----END PGP SIGNATURE-----

--Qxx1br4bt0+wmkIi--

