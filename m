Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.8 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4DDD664C.5070405@gmail.com>
Date: Thu, 26 May 2011 00:27:56 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.17pre) Gecko/20110409 Lightning/1.0b3pre
	Thunderbird/3.1.10pre
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <4DDBC807.6020107@gmail.com>
In-Reply-To: <4DDBC807.6020107@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] Possible bug in kbd 1.15.3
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
X-List-Received-Date: Wed, 25 May 2011 20:28:08 -0000

24.05.2011 19:00, Gerardo Marset wrote:
> Running this:|
> 
> # echo keycode 1 = Caps_Lock | loadkeys
> # echo keycode 58 = Escape | loadkeys|
> 
> on kbd 1.15.2 swaps Caps Lock and Escape.
> On kbd 1.15.3 however, it does nothing. It also outputs nothing and returns 0.

Yes. This is regression. The program code was heavily redesigned.

I fixed this in git. But while you can use this:

echo keycode 1 = Caps_Lock | loadkeys -

> On another subject, I'd like to ask for support of the spanish variation of
> the Dvorak keyboard.

Sure. Added to git.

-- 
Rgrds, legion


