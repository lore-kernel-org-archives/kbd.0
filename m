Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <5175228A.4070707@gmail.com>
Date: Mon, 22 Apr 2013 15:44:10 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130411 Thunderbird/17.0.5
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <1412292.aQbcNCgMXb@seb-pc> <517429EA.60702@gmail.com>
	<4475142.ayaAJyMfGa@seb-pc>
In-Reply-To: <4475142.ayaAJyMfGa@seb-pc>
X-Enigmail-Version: 1.6a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd]
 =?utf-8?q?Include_B=C3=A9po_in_the_set_of_default_layouts?=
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
X-List-Received-Date: Mon, 22 Apr 2013 11:44:16 -0000

21.04.2013 23:36, Sébastien wrote:
>>> So, what do you think about this idea?
>>
>> I have no objections about it.
> 
> How do you make decisions here? Anybody is responsible of keyboard layouts?

At the moment, I support the code and keymaps, so I make the decisions
about it.

> However, the archive which contains all the files are here:
> http://download.tuxfamily.org/dvorak/keymaps/fr-dvorak-bepo-keymaps-1.0rc2.tgz

I'll look at it in the near future.

> P.-S.: In the fr-dvorak-bepo.map, a dev puts a comment:
> “CapsLock with '+eacute' doesn't work, nor with egrave, ccedilla,
> ecircumflex, agrave and guillemotleft/right : bug ?”
> Do you know how to resolve this problem? It’s better to check if everything is 
> ok before including it, isn’t it?

Yes. I'll look in the parser for this.

-- 
Rgrds, legion


