Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <49E676DE.70200@gmail.com>
Date: Thu, 16 Apr 2009 04:07:58 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <20090414174549.GA4174@graeme> <49E5021C.5040703@gmail.com>
	<20090415135344.GA3881@graeme>
In-Reply-To: <20090415135344.GA3881@graeme>
X-Enigmail-Version: 0.96a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd]
 =?utf-8?q?=5BPATCH=5D_loadkeys=3A_Auto-convert_=E2=80=9Ctra?=
 =?utf-8?q?ditional=E2=80=9D/Unicode_keysyms?=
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
X-List-Received-Date: Thu, 16 Apr 2009 00:08:04 -0000

15.04.2009 17:53, Michael Schutte wrote:
> Thanks for your testing, I completely missed this.  But you can still
> type the affected characters, right?  As far as I can tell, it’s only
> dumpkeys which is wrong here.


Your patch still does not work for me.

$ kbd_mode -a
$ export LANG=ru_RU.koi8r
$ setfont data/consolefonts/koi8r-8x16
# loadkeys data/keymaps/i386/qwerty/ruwin_cplk-KOI8-R.map

When typing characters are visible correctly.

But with your patch:

# src/loadkeys data/keymaps/i386/qwerty/ruwin_cplk-KOI8-R.map

When I typing the characters displayed incorrectly.

How do you test this patch?

Can you show how loadkeys with this patch to be used in the examples?

I'm not sure that understand this. Do you want to load 8-bit keymaps
for UTF locales and unicode keymaps for non-UTF locales ? Am i right ?

-- 
Rgrds, legion


