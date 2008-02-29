Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47C7559C.7000601@gmail.com>
Date: Fri, 29 Feb 2008 03:45:16 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
Organization: ALT Linux
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.6) Gecko/20070803 Thunderbird/2.0.0.6 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Roman Kyrylych <roman.kyrylych@gmail.com>
References: <577f15290802280303g617ebe1dm7f0c1c97260a59e1@mail.gmail.com>
In-Reply-To: <577f15290802280303g617ebe1dm7f0c1c97260a59e1@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Cc: kbd <kbd@lists.altlinux.org>
Subject: Re: [kbd] kbd package
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Feb 2008 00:46:03 -0000

Roman Kyrylych wrote:
> Hi!
> 
> I'm a developer of Arch Linux (known as Romashka)
> and I have question/requests. :-)
> 
> 1) one Czech user claims that cz.map.gz should be moved to qwertz directory
> http://bugs.archlinux.org/task/9619
> (but I'm not sure that's a valid claim).

2kbd.list: Can anyone help me to confirm this bug ?

> 2) I see you've added many new Russian keymaps
> http://git.altlinux.org/people/legion/packages/kbd.git?p=kbd.git;a=commit;h=60625eeaaae6676e1e949b34966dff519fc428db

This keymaps is not all russian keymaps :)

Take a look:

http://git.altlinux.org/people/legion/packages/kbd.git?p=kbd.git;a=tree;f=rpm/kbd-data-extra/keymaps/i386/qwerty;h=e318c750507ec82df67677a88a2d23061e612361;hb=e53aaf9e9aa557e5fc4f599de3527299b5276529

> Do UTF-8 versions replace non-UTF-8 ru-ms and ru4?

I think they may replace ru-ms and ru4. I don't know people who use
ru-ms and ru4. In fact, ruwin_* keymaps is most popular keymaps for
russians.
I know people who use ru*-Corwin kemaps as well.

> 3) You've added Terminus font, but only one of many vatiants
> http://git.altlinux.org/people/legion/packages/kbd.git?p=kbd.git;a=commit;h=52b7671b2785a81349b9b4d21219684922f49852
> I suggest either revert that change or, better, add all Terminus
> fonts, but from official source:
> http://www.is-vn.bg/hamster/jimmy-en.html
> (just please don't apply any patches available on that page),
> They really look creat and support many languages,

I add Terminus font after feature request.

> Thank you for your great work on improving kbd!

-- 
Rgrds, legion

