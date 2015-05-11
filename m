Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: **
X-Spam-Status: No, score=2.4 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 DNS_FROM_AHBL_RHSBL,FREEMAIL_FROM,NML_ADSP_CUSTOM_MED,SPF_SOFTFAIL
 autolearn=no autolearn_force=no version=3.4.0
Message-ID: <55512728.9070804@gmail.com>
Date: Tue, 12 May 2015 01:03:20 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
 rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <20150506193757.GA772@euler>
In-Reply-To: <20150506193757.GA772@euler>
OpenPGP: id=4CFFD434;
 url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] [PATCH] Remove dependency on <linux/types.h> by writing
 out u_char and u_short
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
X-List-Received-Date: Mon, 11 May 2015 22:02:25 -0000

06.05.2015 22:37, Felix Janda пишет:
> ---
>  src/dumpkeys.c             |  1 -
>  src/kbd_mode.c             |  1 -
>  src/libkeymap/dump.c       |  8 +++-----
>  src/libkeymap/kmap.c       |  7 +++----
>  src/libkeymap/summary.c    |  3 +--
>  tests/dumpkeys.defkeymap.c | 33 ++++++++++++++++-----------------
>  6 files changed, 23 insertions(+), 30 deletions(-)

Applied.

-- 
Rgrds, legion


