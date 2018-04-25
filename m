Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Wed, 25 Apr 2018 16:53:58 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20180425145358.GC4066@comp-core-i7-2640m-0182e6>
References: <86604mx9uc.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86604mx9uc.fsf@gmail.com>
Cc: =?iso-8859-1?Q?Andr=E9s_Ram=EDrez?= <rrandresf@gmail.com>
Subject: Re: [kbd] kbd 2.0.4 issues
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
X-List-Received-Date: Wed, 25 Apr 2018 14:54:06 -0000

On Fri, Apr 20, 2018 at 01:53:47PM +0000, Andrés Ramírez wrote:
> I have just downgraded kbd. Because with 2.0.4 I am having issues on the
> virtual consoles when i do:
> nocaps
> --8<---------------cut here---------------start------------->8---
> alias nocaps=' dumpkeys | sed "s/\s*58\s*=\s*Caps_Lock/ 58 = Control/" | sudo loadkeys'
> --8<---------------cut here---------------end--------------->8---
> 
> and also when i do:
> modelm
> --8<---------------cut here---------------start------------->8---
> alias modelm='sudo loadkeys dvorak; dumpkeys | sed "/\s*100\s*=\s*AltGr.*/,/keycode\s*101\s*=\s*Break/{//!d}" | sed "s/\s*100\s*=\s*AltGr.*/ 100 = Alt/" | sudo loadkeys'
> --8<---------------cut here---------------end--------------->8---
> 
> Is that a know issue?

This is the regression in the commit:

https://github.com/legionus/kbd/commit/441998a9e571393d208c8f93821a154a617e848a

Thanks!

-- 
Rgrds, legion


