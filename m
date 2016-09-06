Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 6 Sep 2016 21:26:14 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20160906192614.GH31992@comp-core-i7-2640m-0182e6.fortress>
References: <10c42442-39d5-a138-b2b6-902c70296d89@ziu.info>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <10c42442-39d5-a138-b2b6-902c70296d89@ziu.info>
Subject: Re: [kbd] unicode option for not working correctly since commit:
 bad17ea03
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
X-List-Received-Date: Tue, 06 Sep 2016 19:25:27 -0000

On Thu, Jun 16, 2016 at 03:06:43AM +0200, Michal Soltys wrote:
> Hi,
> 
> So for example (assuming LANG is set correctly as well to utf8 locale):
> 
> unicode_start LatArCyrHeb-16
> loadkeys -u pl

Can you show me your keymap ?

> still behaved fine.
> 
> loadkeys -u no longer works and despite the console operating in utf-8 
> mode requires console map (in this case -m 8859-2).

You mean `setfont -m 8859-2 ...` ?

-- 
Rgrds, legion


