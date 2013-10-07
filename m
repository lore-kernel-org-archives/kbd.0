Return-Path: <eichi237@mailoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_HELO_PASS,
	SPF_PASS autolearn=ham version=3.2.5
Message-ID: <525345CB.1050307@mailoo.org>
Date: Tue, 08 Oct 2013 01:37:47 +0200
From: =?UTF-8?B?U8OpYmFzdGllbg==?= <eichi237@mailoo.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <1504327.zFs1SuK7YL@seb-pc> <52531774.2090208@gmail.com>
In-Reply-To: <52531774.2090208@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] =?utf-8?q?Changing_b=C3=A9po_layout_name?=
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
X-List-Received-Date: Mon, 07 Oct 2013 21:38:07 -0000

Le mardi 8 octobre 2013 00:20:04 Alexey Gladkov a écrit :
> 23.09.2013 00:13, sinma wrote:
> > Hello,
> >
> > You (Alexey) have changed the bepo layout file from fr-dvorak-bepo to
> > dvorak- fr-bepo… That’s a bit annoying for users.
> >
> > We think that’s a good thing to change the name, something simple and that
> > doesn’t refer to dvorak-fr anymore to prevent confusion with dvorak-fr
> > (which is a very different layout), and be consistent with the X.org
> > naming.
> >
> > Since almost nobody aren’t in UTF-8 (and if it’s the case, they just can
> > don’t use the utf-8 symbols), can you rename `dvorak-fr-bepo-utf8` to
> > `bepo` and delete the other keymap?
>
> Keymaps naming is a painful question. Always there are people who
> don't like names of keymaps.
>
> I have a big issue with kaymap names. The problem of conflict of names
> during the search. For now I'm trying to give long file names, to
> avoid this problem.

Hi,

Before, we were the «clavier-dvorak» project. But the project has 
evolved and it’s way different of others «dvorak-*» layouts. The name 
reflects our project, and calling it «dvorak-fr-*» is confusing, people 
might think it’s a fork of dvorak-fr, which is wrong.

In X.org, the naming scheme is «fr dvorak» for dvorak-fr, and «fr bepo» 
for Bépo. if you don’t like «bepo», at least call it «fr-bepo» (like 
X.org, and indicate clearly that it’s a french layout) or 
«fr-dvorak-bepo» (like before).

A bad name for the layout you can confuse some of our users (or 
non-users), so we think it’s important (and when it’s done, we can 
forgot it).

Thanks by advance

sinma

