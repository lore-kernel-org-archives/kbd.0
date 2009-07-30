Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Message-ID: <4A718F6C.2060409@gmail.com>
Date: Thu, 30 Jul 2009 16:17:48 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <1248436538-21478-1-git-send-email-michi@uiae.at>	<4A6F7E7E.30207@gmail.com>
	<20090729075544.GA3610@amilo.homenet>	<4A7183AE.3000402@gmail.com>
	<20090730113932.GA22357@amilo.homenet>
In-Reply-To: <20090730113932.GA22357@amilo.homenet>
X-Enigmail-Version: 0.97a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] [PATCH] Enable UNUMBERs in compose definitions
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
X-List-Received-Date: Thu, 30 Jul 2009 12:21:05 -0000

On 30.07.2009 15:39, Michael Schutte wrote:
> Since 18eadfe…, loadkeys supports the composition of two Unicode keysyms
> to another Unicode keysym.  Whereas the resulting char could already be
> specified as U+…, diacr and base had to be given as 8-bit characters,
> which is ugly with today’s Unicode support.  Since it isn’t realistic to
> make keymaps capable of UTF-8, I was asked by a Debian developer to at
> least make it possible to specify Unicode codepoints.  rvalue is
> unsuitable at this point (because it does some trickery with KT_LATIN
> vs. KT_LETTER which is not applicable here), I decided to add this to a
> new expression just for compose.
	
Now everything is clear. If you do not mind, I will add this
description in the comment.

-- 
Rgrds, legion


