Return-Path: <vmiklos@frugalware.org>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Date: Fri, 15 Feb 2008 13:37:02 +0100
From: Miklos Vajna <vmiklos@frugalware.org>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20080215123702.GO25954@genesis.frugalware.org>
References: <47B323E8.10604@gmail.com>
	<20080214235715.GN25954@genesis.frugalware.org>
	<47B551EB.7000200@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="XCAWwTQADTZzNDLi"
Content-Disposition: inline
In-Reply-To: <47B551EB.7000200@gmail.com>
User-Agent: Mutt/1.5.16 (2007-06-09)
X-ELTE-VirusStatus: clean
X-ELTE-SpamScore: 1.0
X-ELTE-SpamLevel: s
X-ELTE-SpamCheck: no
X-ELTE-SpamVersion: ELTE 2.0 
X-ELTE-SpamCheck-Details: score=1.0 required=5.9 tests=BAYES_50 autolearn=no
	SpamAssassin version=3.2.3
	1.0 BAYES_50 BODY: Bayesian spam probability is 40 to 60%
	[score: 0.4539]
Subject: Re: [kbd] I: kbd-1.14.1wip
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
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
X-List-Received-Date: Fri, 15 Feb 2008 12:37:16 -0000


--XCAWwTQADTZzNDLi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Feb 15, 2008 at 11:48:43AM +0300, Alexey Gladkov <gladkov.alexey@gmail.com> wrote:
> I has made diff between kbd-1.14 and your tarball... difference only
> in kbd/src/analyze.c file. I generated analyze.c and loadkeys.c in
> the kbd-1.14.1wip.

ah, i suspect that'll be the problem. what flex version are you using?

i have flex-2.5.33 here.

(i just checked that flex's make test passes here so i don't think this
is the fault of flex.)

thanks,
- VMiklos

--XCAWwTQADTZzNDLi
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)

iD8DBQFHtYdue81tAgORUJYRAoN7AJsH3gf1zqknVK5Z0g6IIeDEkwzWPgCeKERI
QEs1cR8LaTJmtqeio7xQxkQ=
=itKB
-----END PGP SIGNATURE-----

--XCAWwTQADTZzNDLi--

