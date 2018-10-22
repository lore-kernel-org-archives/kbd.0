Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Mon, 22 Oct 2018 10:41:33 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20181022084133.GS3219@comp-core-i7-2640m-0182e6>
References: <1538680756.26976.9.camel@online.no>
 <20181010064541.GL3219@comp-core-i7-2640m-0182e6>
 <1a634c1a90a674264fc1087572bca66f19bb538d.camel@online.no>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a634c1a90a674264fc1087572bca66f19bb538d.camel@online.no>
Subject: Re: [kbd] While we're on norwegian keymaps: prefer qwerty keymap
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
X-List-Received-Date: Mon, 22 Oct 2018 08:41:37 -0000

On Sun, Oct 14, 2018 at 10:32:25PM +0200, Erlend Pedersen :. wrote:
> > Why you can not just load "dvorak/no" keymap ?
> 
> I'm sorry; I didn't explain very well, so I think you got it backwards.
> 
> Almost all Norwegian users use a qwerty layout, and would hence expect
> a simple "no" to load a qwerty layout. Instead, it yields a dvorak
> layout. It's just a weird default. Renaming the dvorak/no.map to
> dvorak/dvorak-no.map achieves two things:
> 
>   1. The default "no" map becomes qwerty.
> 
>   2. The Norwegian dvorak map has a name that is consistent with all
> the other dvorak/*.map files. Right now, the Norwegian map is the only
> one without a "dvorak-" prefix.

Oh I see. Applied.

-- 
Rgrds, legion


