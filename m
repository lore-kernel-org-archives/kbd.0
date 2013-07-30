Return-Path: <dap@open.by>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,RCVD_IN_SORBS_WEB,
	SPF_PASS autolearn=no version=3.2.5
Content-Type: text/plain; charset=utf-8; format=flowed; delsp=yes
To: kbd@lists.altlinux.org
References: <51F7A478.5070509@gmail.com>
Date: Tue, 30 Jul 2013 21:21:16 +0300
MIME-Version: 1.0
Content-Transfer-Encoding: Quoted-Printable
From: "Dmitriy Perlow" <dap@open.by>
Message-ID: <op.w01rxqjzodbuyo@darkness>
In-Reply-To: <51F7A478.5070509@gmail.com>
User-Agent: Opera Mail/12.15 (Linux)
Subject: Re: [kbd] kbd-2.0.0wip (development)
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
X-List-Received-Date: Tue, 30 Jul 2013 18:21:06 -0000

Alexey Gladkov <gladkov.alexey@gmail.com> =D0=BF=D0=B8=D1=81=D0=B0=D0=BB=
(=D0=B0) =D0=B2 =D1=81=D0=B2=D0=BE=D1=91=D0=BC =D0=BF=D0=B8=D1=81=D1=8C=D0=
=BC=D0=B5 Tue, 30  =

Jul 2013 14:33:12 +0300:

> Greetings!
>
> This is another snapshot. Some changes:
>
> * Migration on dynamic arrays. Now the library can handle
>   keycodes > NR_KEYS, but kernel can't;
> * Same for keymaps, function keys and compose definitions;
> * Simple API documentation added.
>
> As always, I'd be very grateful if you can help in testing this versio=
n.
>
> ftp://devel.altlinux.org/legion/kbd/kbd-2.0.0wip-20130730.tar.gz
>

Hello.

Builds fine for several openSUSE versions ( > 11.4 ):  =

https://build.opensuse.org/package/show/home:DarkSS/kbd
Also I test it in runtime at my machine.

Thanks for your work!

-- =

Dmitriy DA(P).DarkneSS Perlow / Linux x64

