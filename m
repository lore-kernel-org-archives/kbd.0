Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <50BC4BA6.6050703@gmail.com>
Date: Mon, 03 Dec 2012 10:50:14 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/17.0 Thunderbird/17.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <50BB4266.3010408@gmail.com> <op.woow3weiodbuyo@darkness>
	<201212021546.18921.vapier@gentoo.org>
In-Reply-To: <201212021546.18921.vapier@gentoo.org>
X-Enigmail-Version: 1.5a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] [ANNOUNCE] kbd-1.15.4 (stable)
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
X-List-Received-Date: Mon, 03 Dec 2012 06:50:08 -0000

03.12.2012 00:46, Mike Frysinger wrote:
> On Sunday 02 December 2012 08:00:58 Dmitriy Perlow wrote:
>> [   33s] rm -f es.gmo && /usr/bin/msgfmt -c --statistics -o es.gmo es.po
> 
> i wonder why gettext is being run at all.  looks like the tarball was created 
> incorrectly -- it should have had the .gmo files in there.  seems like there 
> are ~ files too in the tarball.
> 
> is it just not being created with `make distcheck` ?

No, but the next releases will be.

It seems that the pre-release no one is watching. I do them to avoid
such situations. Apparently it is useless.

>From now on i will no longer produce a prerelease version. I will only
announce the plans and then the release will follow.

-- 
Rgrds, legion


