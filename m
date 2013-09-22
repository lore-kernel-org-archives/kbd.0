Return-Path: <eichi237@mailoo.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_HELO_PASS,
	SPF_PASS autolearn=ham version=3.2.5
From: sinma <eichi237@mailoo.org>
To: kbd@lists.altlinux.org
Date: Sun, 22 Sep 2013 22:13:30 +0200
Message-ID: <1504327.zFs1SuK7YL@seb-pc>
User-Agent: KMail/4.11.1 (Linux/3.11.1-1-ARCH; KDE/4.11.1; x86_64; ; )
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
Subject: [kbd] =?utf-8?q?Changing_b=C3=A9po_layout_name?=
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
X-List-Received-Date: Sun, 22 Sep 2013 20:12:26 -0000

Hello,

You (Alexey) have changed the bepo layout file from fr-dvorak-bepo to d=
vorak-
fr-bepo=E2=80=A6 That=E2=80=99s a bit annoying for users.

We think that=E2=80=99s a good thing to change the name, something simp=
le and that=20
doesn=E2=80=99t refer to dvorak-fr anymore to prevent confusion with dv=
orak-fr (which=20
is a very different layout), and be consistent with the X.org naming.

Since almost nobody aren=E2=80=99t in UTF-8 (and if it=E2=80=99s the ca=
se, they just can don=E2=80=99t=20
use the utf-8 symbols), can you rename `dvorak-fr-bepo-utf8` to `bepo` =
and=20
delete the other keymap?

The users configuration will break if you make this changes=E2=80=A6

If you=E2=80=99re planning to release a minor update soon, I will conta=
ct the Gentoo=20
and Arch Linux to include an update note (and to inform B=C3=A9po users=
 that they=20
can get rid of the manual installed files).

Else (if kbd make his way in big distros like Ubuntu, Fedora and OpenSu=
se), it=20
might be best to put symlinks.

Thanks by advance,

sinma

