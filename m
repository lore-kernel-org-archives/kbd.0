Return-Path: <gregkh@linuxfoundation.org>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU autolearn=ham autolearn_force=no version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=linuxfoundation.org;
 s=korg; t=1674141824;
 bh=qaEs0nDtvp0ZtjyoQ1vwECp/cH7c+pc0ALExhEWHdZs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=q3Av7k5MmHphBcPY58HZifb1vq6Lwd2J5C59+D5Ugpl/lkpvOo4jw7F5tk53k9Yh6
 z7xeu7Wtj/IyWtXb3p5RrB0yaH/7UgTkppQXsPwe7ZL+EccSlaxJAy9TT2H8jmp95/
 OwXoQYQXrrjLzQ6cHiidN110f5GhnL8Plk57h/P4=
Date: Thu, 19 Jan 2023 16:23:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Samuel Thibault <samuel.thibault@ens-lyon.org>
Message-ID: <Y8lgfoBoEcWyyWr7@kroah.com>
References: <20230119151914.931619963@ens-lyon.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230119151914.931619963@ens-lyon.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
 kbd@lists.altlinux.org
Subject: Re: [kbd] [PATCHv3 0/3] VT: Support >32x32 fonts for hidpi displays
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
X-List-Received-Date: Thu, 19 Jan 2023 15:23:48 -0000

On Thu, Jan 19, 2023 at 04:19:14PM +0100, Samuel Thibault wrote:
> Hello,
> 
> This patch series adds to Linux and kbd the support for fonts larger than 32x32
> by dropping the oldish VGA constraints that don't apply to fb-based consoles.
> 
> The change from v2 is only to completely drop the sisusb part, so that it
> applies cleanly e.g. on latest Linus' tree.

That was fast, thanks!!!  I'll go queue this up now.



