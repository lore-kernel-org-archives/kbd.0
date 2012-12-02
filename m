Return-Path: <dap@open.by>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,RCVD_IN_SORBS_WEB,
	SPF_PASS autolearn=no version=3.2.5
Content-Type: text/plain; charset=utf-8; format=flowed; delsp=yes
To: kbd@lists.altlinux.org
References: <50BB4266.3010408@gmail.com>
Date: Sun, 02 Dec 2012 16:00:58 +0300
MIME-Version: 1.0
Content-Transfer-Encoding: Quoted-Printable
From: "Dmitriy Perlow" <dap@open.by>
Message-ID: <op.woow3weiodbuyo@darkness>
In-Reply-To: <50BB4266.3010408@gmail.com>
User-Agent: Opera Mail/12.12 (Linux)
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
X-List-Received-Date: Sun, 02 Dec 2012 13:00:46 -0000

Alexey Gladkov <gladkov.alexey@gmail.com> =D0=BF=D0=B8=D1=81=D0=B0=D0=BB=
(=D0=B0) =D0=B2 =D1=81=D0=B2=D0=BE=D1=91=D0=BC =D0=BF=D0=B8=D1=81=D1=8C=D0=
=BC=D0=B5 Sun, 02  =

Dec 2012 14:58:30 +0300:

Hello. I've got a build error:

[   33s] make[3]: Entering directory  =

`/home/abuild/rpmbuild/BUILD/kbd-1.15.4/po'
[   33s] make[3]: `cs.gmo' is up to date.
[   33s] make[3]: `da.gmo' is up to date.
[   33s] make[3]: `de.gmo' is up to date.
[   33s] make[3]: `el.gmo' is up to date.
[   33s] make[3]: `eo.gmo' is up to date.
[   33s] rm -f es.gmo && /usr/bin/msgfmt -c --statistics -o es.gmo es.po=

[   33s] es.po:1415: 'msgstr' is not a valid C format string, unlike  =

'msgid'. Reason: The string refers to arguments both through absolute  =

argument numbers and through unnumbered argument specifications.
[   33s] /usr/bin/msgfmt: found 1 fatal error
[   33s] 204 translated messages, 40 fuzzy translations, 58 untranslated=
  =

messages.
[   33s] make[3]: *** [es.gmo] Error 1
[   33s] make[3]: Leaving directory  =

`/home/abuild/rpmbuild/BUILD/kbd-1.15.4/po'
[   33s] make[2]: *** [stamp-po] Error 2
[   33s] make[2]: Leaving directory  =

`/home/abuild/rpmbuild/BUILD/kbd-1.15.4/po'
[   33s] make[2]: Entering directory  =

`/home/abuild/rpmbuild/BUILD/kbd-1.15.4'
[   33s] make[2]: Leaving directory  =

`/home/abuild/rpmbuild/BUILD/kbd-1.15.4'
[   33s] make[1]: *** [all-recursive] Error 1
[   33s] make[1]: Leaving directory  =

`/home/abuild/rpmbuild/BUILD/kbd-1.15.4'
[   33s] make: *** [all] Error 2

Could you help me please? My distro is openSUSE 12.2 x64.

-- =

Dmitriy DarkneSS Perlow / Linux x64

