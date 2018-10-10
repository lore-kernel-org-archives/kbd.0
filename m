Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Wed, 10 Oct 2018 08:45:41 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20181010064541.GL3219@comp-core-i7-2640m-0182e6>
References: <1538680756.26976.9.camel@online.no>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1538680756.26976.9.camel@online.no>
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
X-List-Received-Date: Wed, 10 Oct 2018 06:45:46 -0000

On Thu, Oct 04, 2018 at 09:19:16PM +0200, Erlend Pedersen :. wrote:
> Hi!
> 
> Both the dvorak and qwerty norwegian maps are in files named "no.map".
> In NixOS, this clash yields me the dvorak map instead of the qwerty one
> when I specify a "no" keymap. I can tell you that makes supplying a very long password for decrypting har drives very interesting for a poor qwerty keyboard user! :)
> 
> I suspect most distros just quietly rename the dvorak/no.map file to
> keep it from causing problems. Perhaps the problematic keymap could be
> renamed here, at the source, instead?

Why you can not just load "dvorak/no" keymap ?

> Attached is a trivial patch against master.
> 
> -- 
> Erlend Pedersen :. <erlendpe@online.no>

> From 273c3ce09cefbc1ad9b5c337e7749af8495142ff Mon Sep 17 00:00:00 2001
> From: Erlend Pedersen <erlendpe@online.no>
> Date: Fri, 1 Dec 2017 23:51:14 +0100
> Subject: [PATCH] Renamed dvorak/no keymap to avoid shadowing qwerty/no.
> 
> Renamed data/keymaps/i386/dvorak/no.map to keep it from being loaded
> when the user wants the "no" (qwerty) keymap. Added a "dvorak-"
> prefix, making it similar to the other dvorak keymaps.
> ---
>  data/keymaps/i386/dvorak/{no.map => dvorak-no.map} | 0
>  1 file changed, 0 insertions(+), 0 deletions(-)
>  rename data/keymaps/i386/dvorak/{no.map => dvorak-no.map} (100%)
> 
> diff --git a/data/keymaps/i386/dvorak/no.map b/data/keymaps/i386/dvorak/dvorak-no.map
> similarity index 100%
> rename from data/keymaps/i386/dvorak/no.map
> rename to data/keymaps/i386/dvorak/dvorak-no.map
> -- 
> 2.18.0
> 

> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd


-- 
Rgrds, legion


