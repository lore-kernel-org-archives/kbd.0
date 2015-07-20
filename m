Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=0.7 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 DNS_FROM_AHBL_RHSBL,FREEMAIL_FROM,NML_ADSP_CUSTOM_MED,SPF_SOFTFAIL
 autolearn=no autolearn_force=no version=3.4.0
To: kbd@lists.altlinux.org
References: <1436845121-19437-1-git-send-email-vapier@gentoo.org>
From: Alexey Gladkov <gladkov.alexey@gmail.com>
Message-ID: <55ACEF59.40003@gmail.com>
Date: Mon, 20 Jul 2015 15:53:45 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
 Thunderbird/38.0.1
MIME-Version: 1.0
In-Reply-To: <1436845121-19437-1-git-send-email-vapier@gentoo.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] [PATCH] add configure flag to disable tests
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
X-List-Received-Date: Mon, 20 Jul 2015 12:53:18 -0000

14.07.2015 06:38, Mike Frysinger пишет:
> The tests require the check package to be installed.  There is a configure
> test for this package (which is good), but it's unconditional (which is
> bad) as it means you can't even build & install kbd w/out the check
> package being installed.
> 
> URL: https://bugs.gentoo.org/485116
> Reported-by: Arfrever Frehtes Taifersar Arahesis <arfrever.fta@gmail.com>

Applied.

-- 
Rgrds, legion


