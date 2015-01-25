Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: ***
X-Spam-Status: No, score=4.0 required=5.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_ADSP_CUSTOM_MED, DNS_FROM_AHBL_RHSBL, FREEMAIL_FROM,
	NML_ADSP_CUSTOM_MED, 
	SPF_SOFTFAIL autolearn=no autolearn_force=no version=3.4.0
Message-ID: <54C4D260.3050902@gmail.com>
Date: Sun, 25 Jan 2015 14:24:16 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <20141109202506.GC13694@deverteuil.net>
In-Reply-To: <20141109202506.GC13694@deverteuil.net>
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] fr-bepo.map missing keycode definitions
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
X-List-Received-Date: Sun, 25 Jan 2015 14:24:19 -0000

09.11.2014 23:25, Alexandre de Verteuil пишет:
> Adding the following lines resolves the problem:
> <snippet>
> keycode  1 = Escape Escape
> keycode 14 = Delete  Delete
> keycode 15 = Tab Tab
> keycode 28 = Return
> keycode 29 = Control
> keycode 42 = Shift
> keycode 54 = Shift
> keycode 56 = Alt
> keycode 58 = Caps_Lock
> keycode 97 = Control
> </snippet>

Added. Thank you!

-- 
Rgrds, legion


