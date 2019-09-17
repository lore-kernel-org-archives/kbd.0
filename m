Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 17 Sep 2019 15:31:48 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Ben Pfaff <blp@cs.stanford.edu>
Message-ID: <20190917133148.4tnk4b6x2ayhggxr@Legion-PC.fortress>
Mail-Followup-To: Ben Pfaff <blp@cs.stanford.edu>, kbd@lists.altlinux.org
References: <20190906022235.30572-1-blp@cs.stanford.edu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190906022235.30572-1-blp@cs.stanford.edu>
Cc: kbd@lists.altlinux.org
Subject: Re: [kbd] [PATCH] setfont: Add option -d to double size of font.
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
X-List-Received-Date: Tue, 17 Sep 2019 13:31:57 -0000

On Thu, Sep 05, 2019 at 07:22:35PM -0700, Ben Pfaff wrote:
> On high pixel density systems, such as 4k displays, typical font sizes like
> 8x16 are illegible to most readers.  One solution would be to install and
> use fonts that are designed for these displays, but currently these are not
> widely available and perhaps they will never be available in all the same
> varieties as the low-density fonts that have been used for a long time.
> 
> This patch introduces an alternative: it implements a -d option to setfont
> that causes each pixel to be doubled along each axis (which actually
> quadruples the size of the font).  It makes all of the traditional fonts
> usable on high-DPI display.

Why you do not want to use/create bigger font ?

-- 
Rgrds, legion


