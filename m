Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: **
X-Spam-Status: No, score=2.4 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
	DNS_FROM_AHBL_RHSBL,FREEMAIL_FROM,NML_ADSP_CUSTOM_MED,SPF_SOFTFAIL
	autolearn=no autolearn_force=no version=3.4.0
Message-ID: <54C27526.1060505@gmail.com>
Date: Fri, 23 Jan 2015 19:21:58 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <CAK9RveKhhwp5tmtb4Zv_kY2LVWDONKpb3JKoULENthvri=oZFQ@mail.gmail.com>
In-Reply-To: <CAK9RveKhhwp5tmtb4Zv_kY2LVWDONKpb3JKoULENthvri=oZFQ@mail.gmail.com>
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] Brazilian (br-abnt2) keymap update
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
X-List-Received-Date: Fri, 23 Jan 2015 16:22:01 -0000

31.07.2014 06:28, Vinícius dos Santos Oliveira пишет:
> I made a patch to add support for two new key combinations on the br-abnt2
> layout and I'd like to see this change implemented on the upstream project
> to be released on a future stable version.
> 
> This patch adds support for the key combinations "AltGr + Q = /" and "AltGr
> + W = ?", which are correct with respect for the br-abnt2 layout, as you
> can see on wikipédia[1] and photos from several brazilian keyboards[2][3].
> 
> Some keyboards for latops with br-abnt2 layout (notably from the ThinkPad
> series) disrespect the standard and don't provide a reliable means to use
> the character/key "/", which is essential for system administration.
> Fortunately, the altgr + q and altgr + w key combinations let the user to
> use these characters (slash and question). The patch adds support for their
> use on console.
> 
> Xorg already supports these key combinations for some time and the patch
> only updates the console counterpart.
> 
> I'm attaching the patch (generated with git format-patch) in this email.
> Let me know if I need to do anything else to have the patch accepted.

Applied. Thanks!

-- 
Rgrds, legion


