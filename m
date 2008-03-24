Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47E7D0AA.5090101@gmail.com>
Date: Mon, 24 Mar 2008 19:02:50 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.12) Gecko/20080304 Thunderbird/2.0.0.12 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <1206372930-6971-1-git-send-email-m.schutte.jr@gmail.com>
In-Reply-To: <1206372930-6971-1-git-send-email-m.schutte.jr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
Subject: Re: [kbd] [PATCH] src/openvt.c: Close fd0 in parent after child has
 returned
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Mar 2008 16:02:58 -0000

Michael Schutte wrote:
> The race condition fix (commit 9d987=E2=80=A6) introduces a regression =
which
> causes the parent to leave open the file descriptor pointing to the VT
> opened.  This causes VT_DISALLOCATE to fail with an EBUSY error.
>=20
> Fixed by closing fd0 in the do_wait stanza.
>=20
> Signed-off-by: Michael Schutte <m.schutte.jr@gmail.com>

Thanks!

But this patch is not for 1.14.1 branch.
This bug is fixed already.

--=20
Rgrds, legion


