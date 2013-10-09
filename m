Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,SPF_SOFTFAIL
	autolearn=no version=3.2.5
Message-ID: <525507A2.5010200@gmail.com>
Date: Wed, 09 Oct 2013 11:37:06 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130813 Thunderbird/17.0.8
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <1504327.zFs1SuK7YL@seb-pc> <52531774.2090208@gmail.com>
	<525345CB.1050307@mailoo.org> <5253D545.4050400@gmail.com>
	<24789809-077c-4c17-a0cc-b64b99e7b8e6@email.android.com>
In-Reply-To: <24789809-077c-4c17-a0cc-b64b99e7b8e6@email.android.com>
X-Enigmail-Version: 1.6a1pre
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] =?utf-8?q?Changing_b=C3=A9po_layout_name?=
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
X-List-Received-Date: Wed, 09 Oct 2013 07:37:16 -0000

09.10.2013 11:01, sinma wrote:
> Almost everybody in UTF-8, so fr-dvorak-bepo-utf8 might become
> fr-bepo and the non-utf8 map fr-bepo-latin9 (or something that make
> sense).

Ok.

dvorak-fr-bepo-utf8.map -> fr-bepo.map
dvorak-fr-bepo.map -> fr-bepo-latin9.map

> It might also appear in the changelog that the renaming breaks user
> config. I can contact Gentoo and Arch Linux packagers, but other
> distributions may package kbd 2.0 before next release of kbd and I
> can't check all the little distributions.

I'll add this rename into the changelog of course, but I don't think
that many people started using bepo from kbd-2.0.

-- 
Rgrds, legion


