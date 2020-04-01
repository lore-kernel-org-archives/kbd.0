Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Wed, 1 Apr 2020 20:28:22 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Massimo Masotti <massimo.masotti.1960@gmail.com>
Message-ID: <20200401182822.3uzonb5kn337gt7u@comp-core-i7-2640m-0182e6>
References: <CAL=N41=dFPCtZCaAE36MVkL91PZV4eSpt-BJ=MVnvC-Q0btNGA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAL=N41=dFPCtZCaAE36MVkL91PZV4eSpt-BJ=MVnvC-Q0btNGA@mail.gmail.com>
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] Patch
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
X-List-Received-Date: Wed, 01 Apr 2020 18:28:56 -0000

On Wed, Apr 01, 2020 at 06:24:37PM +0000, Massimo Masotti wrote:
> Good morning,
> I think I have discovered a bug in kbd-2.2.0 in the program 'loadkeys'.
> 
> The first row of the table 'key_maps[MAX_NR_KEYMAPS]' of the generated file
> would be, in my mind,
> 
> plain_map, shift_map, altgr_map, shift_altgr_map,
> 
> not
> 
> altgr_ctrl_altplain_map, shift_map, altgr_map, shift_altgr_map,
> 
> The attached patch fixes this thing (and the related test).

I suppose that this has already been fixed in master:

https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git/commit/?id=88ae58fe8a223d11307accc36cc293133a18e7ac

Can you check kbd master branch ?

-- 
Rgrds, legion


