Return-Path: <SRS0=mwXz=5Q=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
Date: Thu, 19 Jan 2023 16:20:34 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Message-ID: <20230119152034.ebx4eppde5ouwwbc@begin>
Mail-Followup-To: Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, kbd@lists.altlinux.org,
 linux-kernel@vger.kernel.org
References: <20221218003209.503539532@ens-lyon.org>
 <20221218003237.350270019@ens-lyon.org>
 <Y8ldFjz7d6/CMA0w@kroah.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Y8ldFjz7d6/CMA0w@kroah.com>
Organization: I am not organized
User-Agent: NeoMutt/20170609 (1.8.3)
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
 kbd@lists.altlinux.org
Subject: Re: [kbd] [patchv2 1/3] VT: Add height parameter to
 con_font_get/set consw operations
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
X-List-Received-Date: Thu, 19 Jan 2023 15:20:38 -0000

Greg KH, le jeu. 19 janv. 2023 16:09:10 +0100, a ecrit:
> On Sun, Dec 18, 2022 at 01:32:10AM +0100, Samuel Thibault wrote:
> > Index: linux-6.0/drivers/tty/vt/vt.c
> 
> 6.0 was really old when you sent this, and because of that:
> 
> > Index: linux-6.0/drivers/usb/misc/sisusbvga/sisusb_con.c
> > ===================================================================
> 
> This file is not even in the tree anymore.
> 
> Can you rebase this against 6.2-rc4 and resubmit it so that I can apply
> it?  As-is, it will not apply at all :(

Right, I have rebased on top of Linus' tree, v3 should now apply fine.

Thanks,
Samuel

