Return-Path: <dap@open.by>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,RCVD_IN_SORBS_WEB,
	SPF_PASS autolearn=no version=3.2.5
Content-Type: text/plain; charset=utf-8; format=flowed; delsp=yes
To: kbd@lists.altlinux.org
References: <50BB4266.3010408@gmail.com> <op.woow3weiodbuyo@darkness>
	<op.woo4vutaodbuyo@darkness> <20121202184906.GB9477@altlinux.org>
	<op.wopdehb4odbuyo@darkness> <20121202191635.GC9663@altlinux.org>
Date: Sun, 02 Dec 2012 22:30:08 +0300
MIME-Version: 1.0
Content-Transfer-Encoding: Quoted-Printable
From: "Dmitriy Perlow" <dap@open.by>
Message-ID: <op.wope4is9odbuyo@darkness>
In-Reply-To: <20121202191635.GC9663@altlinux.org>
User-Agent: Opera Mail/12.12 (Linux)
Subject: Re: [kbd] [ANNOUNCE] kbd-1.15.4 (stable)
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
X-List-Received-Date: Sun, 02 Dec 2012 19:29:52 -0000

Dmitry V. Levin <ldv@altlinux.org> =D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0=
) =D0=B2 =D1=81=D0=B2=D0=BE=D1=91=D0=BC =D0=BF=D0=B8=D1=81=D1=8C=D0=BC=D0=
=B5 Sun, 02 Dec  =

2012 22:16:35 +0300:

> The right fix is as simple as this:
>
>  msgid "Saved %d-char %dx%d font file on %s\n"
> -msgstr "Se ha guardado el fichero de tipos %2$dx%3$d de %1$d caracter=
es  =

> en %s\n"
> +msgstr "Se ha guardado el fichero de tipos %2$dx%3$d de %1$d caracter=
es  =

> en %4$s\n"
>

Thanks! It works too.

-- =

Dmitriy DarkneSS Perlow / Linux x64

