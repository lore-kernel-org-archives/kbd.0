Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <49EB4A7C.5080006@gmail.com>
Date: Sun, 19 Apr 2009 19:59:56 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <49E676DE.70200@gmail.com>
	<20090416154504.GA8180@graeme>	<49E7B8B5.5000302@gmail.com>
	<49E887B1.7020301@gmail.com>	<20090414174549.GA4174@graeme>
	<49E5021C.5040703@gmail.com>	<20090415135344.GA3881@graeme>
	<49E676DE.70200@gmail.com>	<20090416154504.GA8180@graeme>
	<49E7B8B5.5000302@gmail.com> <20090417200140.GA28229@graeme>
In-Reply-To: <20090417200140.GA28229@graeme>
X-Enigmail-Version: 0.96a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd]
 =?utf-8?q?=5BPATCH=5D_loadkeys=3A_Auto-convert_=E2=80=9Ctra?=
 =?utf-8?q?ditional=E2=80=9D/Unicode_keysyms?=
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
X-List-Received-Date: Sun, 19 Apr 2009 16:00:22 -0000

18.04.2009 00:01, Michael Schutte wrote:
>> I see a strange thing. Characters on the console in unicode mode,
>> after the src/loadkeys has been executed.
> 
> This is very strange indeed.  Firstly, this is not reflected in the
> dumps you sent me.  And second, the KDSKBENT ioctls should fail if
> loadkeys even tries to assign Unicode keysyms in XLATE mode.
> 
> I’ll try to come up with an idea for what I am missing during this
> weekend.  If you have got any thoughts as to what is going wrong, I
> would be glad to hear them.


I asked my friend for help and I confirm that your patch works
correctly for debian.

Can you send me a url of your kernel package ?

-- 
Rgrds, legion


