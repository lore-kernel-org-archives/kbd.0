Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <519243D4.9030002@gmail.com>
Date: Tue, 14 May 2013 18:01:56 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130411 Thunderbird/17.0.5
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <51921A87.5020505@gmail.com> <op.ww2s9cfsodbuyo@darkness>
In-Reply-To: <op.ww2s9cfsodbuyo@darkness>
X-Enigmail-Version: 1.6a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] kbd-2.0.0wip (development)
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
X-List-Received-Date: Tue, 14 May 2013 14:02:02 -0000

14.05.2013 17:33, Dmitriy Perlow wrote:
> It builds fine for several openSUSE versions:  
> https://build.opensuse.org/package/show?package=kbd&project=home%3ADarkSS
> I've already installed it at my own machine, so I am going to test it.

Wow! Thanks!

> The only issue I've got was broken openSUSE patch, that implements  
> additional functionality.

Yes. This is a major rewrite of code. All patches of loadkeys/dumpkeys
will break.

> It would be wonderful if you adopt and merge it.  
> There was a discussion at our bugzilla about it:  
> https://bugzilla.novell.com/show_bug.cgi?id=337238

"dumpkeys -C" ?
I think it's possible.

-- 
Rgrds, legion


