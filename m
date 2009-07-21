Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <4A662AAC.5030208@gmail.com>
Date: Wed, 22 Jul 2009 00:53:00 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <577f15290803151142r48ac25cdr3449f3f7bc9a8ad2@mail.gmail.com>
	<47DC3F78.4030509@gmail.com> <47DDA684.7030509@gmail.com>
	<577f15290907181020k46499dacwd4dcdb38fe0d683@mail.gmail.com>
In-Reply-To: <577f15290907181020k46499dacwd4dcdb38fe0d683@mail.gmail.com>
X-Enigmail-Version: 0.96a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] duplicate filenames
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
X-List-Received-Date: Tue, 21 Jul 2009 20:55:37 -0000

18.07.2009 21:20, Roman Kyrylych wrote:
> Is there any progress? At least the workaround eliminates problems
> (for example see http://bugs.archlinux.org/task/13837)

I plan it in the next major release (1.16 i think).

> We (Arch Linux) do this when building the kbd package:
> mv data/keymaps/i386/qwertz/cz{,-qwertz}.map
> mv data/keymaps/i386/olpc/es{,-olpc}.map
> mv data/keymaps/i386/olpc/pt{,-olpc}.map
> mv data/keymaps/i386/dvorak/no{,-dvorak}.map
> mv data/keymaps/i386/fgGIod/trf{,-fgGIod}.map

In this case, the /fgGIod/ is absolutely useless. I think that it is
better to remove it.

-- 
Rgrds, legion


