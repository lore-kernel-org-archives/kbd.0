Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <50A81F58.7000002@gmail.com>
Date: Sun, 18 Nov 2012 03:35:52 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:16.0) Gecko/20121101 Thunderbird/16.0.2
MIME-Version: 1.0
To: Mike Frysinger <vapier@gentoo.org>
References: <50A791CD.70001@gmail.com> <201211171317.09393.vapier@gentoo.org>
In-Reply-To: <201211171317.09393.vapier@gentoo.org>
X-Enigmail-Version: 1.5a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Cc: kbd@lists.altlinux.org
Subject: Re: [kbd] 1.15.4 schedule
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
X-List-Received-Date: Sat, 17 Nov 2012 23:36:01 -0000

17.11.2012 22:17, Mike Frysinger wrote:
> On Saturday 17 November 2012 08:31:57 Alexey Gladkov wrote:
>> I think it's time to make a new release and try new auto-convert
>> feature and other serious changes.
> 
> the latest versions have caused problems with default names:
> # loadkeys es
> Loading /usr/share/keymaps/i386/olpc/es.map.gz
> assuming iso-8859-1 diaeresis -> this message could be related
> 
> whereas older versions:
> # loadkeys es
> Loading /usr/share/keymaps/i386/qwerty/es.map.gz
> 
> we rename the maps in our builds to avoid this:
> 	cd data/keymaps/i386
> 	mv dvorak/no.map dvorak/no-dvorak.map
> 	mv fgGIod/trf.map fgGIod/trf-fgGIod.map
> 	mv olpc/es.map olpc/es-olpc.map
> 	mv olpc/pt.map olpc/pt-olpc.map
> 	mv qwerty/cz.map qwerty/cz-qwerty.map
> 
> fedora does the same thing

I know about this bug. This is a big problem across the keymap
directory - the unique names in all tree. For me this is the biggest
problem.

Now I don't want to begin global renaming because it won't solve the
main problem.

I'm currently working on a very large changes in a separate branch. I
hope that these changes will finally resolve this issue and some others.

This release is made to push new utilities and new keymaps and to fix
bugs in the previous release.

-- 
Rgrds, legion


