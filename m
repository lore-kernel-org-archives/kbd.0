Return-Path: <eichi237@mailoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_HELO_PASS,
	SPF_PASS autolearn=ham version=3.2.5
User-Agent: K-9 Mail for Android
In-Reply-To: <5253D545.4050400@gmail.com>
References: <1504327.zFs1SuK7YL@seb-pc> <52531774.2090208@gmail.com>
	<525345CB.1050307@mailoo.org> <5253D545.4050400@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: 8bit
From: sinma <eichi237@mailoo.org>
Date: Wed, 09 Oct 2013 09:01:29 +0200
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <24789809-077c-4c17-a0cc-b64b99e7b8e6@email.android.com>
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
X-List-Received-Date: Wed, 09 Oct 2013 07:01:46 -0000



Alexey Gladkov <gladkov.alexey@gmail.com> a écrit :
>08.10.2013 03:37, Sébastien wrote:
>> Before, we were the «clavier-dvorak» project. But the project has 
>> evolved and it’s way different of others «dvorak-*» layouts. The name
>
>> reflects our project, and calling it «dvorak-fr-*» is confusing,
>people 
>> might think it’s a fork of dvorak-fr, which is wrong.
>
>Ok.
>
>> In X.org, the naming scheme is «fr dvorak» for dvorak-fr, and «fr
>bepo» 
>> for Bépo. if you don’t like «bepo», at least call it «fr-bepo» (like 
>> X.org, and indicate clearly that it’s a french layout) or 
>> «fr-dvorak-bepo» (like before).
>
>dvorak-fr-bepo.map -> fr-bepo.map
>dvorak-fr-bepo-utf8.map -> fr-bepo-utf8.map
>
>Do you agree with such rename?

Almost everybody in UTF-8, so fr-dvorak-bepo-utf8 might become fr-bepo and the non-utf8 map fr-bepo-latin9 (or something that make sense).

It might also appear in the changelog that the renaming breaks user config. I can contact Gentoo and Arch Linux packagers, but other distributions may package kbd 2.0 before next release of kbd and I can't check all the little distributions.

Thanks for your time,

sinma

