Return-Path: <contact@ryper.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.6 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL,
 RCVD_IN_DNSWL_LOW,RCVD_IN_MSPIKE_H3,RCVD_IN_MSPIKE_WL,SPF_PASS autolearn=no
 autolearn_force=no version=3.4.0
Date: Sat, 2 Apr 2016 16:00:47 -0500
From: Perry Thompson <contact@ryper.org>
To: kbd@lists.altlinux.org
Message-ID: <20160402160047.02f09469@lustre.ryper.org>
In-Reply-To: <20160402163230.GA24230@comp-core-i7-2640m-0182e6.brq.redhat.com>
References: <20160330134640.600cc523@lustre.ryper.org>
 <20160402163230.GA24230@comp-core-i7-2640m-0182e6.brq.redhat.com>
X-Mailer: Claws Mail 3.13.2 (GTK+ 2.24.29; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [kbd] Add carpalx keymap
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
X-List-Received-Date: Sat, 02 Apr 2016 21:00:54 -0000

Hello Alexey,

Thank you for adding this keymap.

It looks as though only part of this patch made it to the git repo. There s=
hould be 4 files being updated in this patch:

diff -urN a/data/keymaps/i386/carpalx/carpalx-full.map b/data/keymaps/i386/=
carpalx/carpalx-full.map
diff -urN a/data/keymaps/i386/carpalx/carpalx.map b/data/keymaps/i386/carpa=
lx/carpalx.map
diff -urN a/data/Makefile.am b/data/Makefile.am
diff -urN a/data/Makefile.in b/data/Makefile.in


The git commit only has one of these:

diff --git a/data/Makefile.am b/data/Makefile.am


Please let me know if you need for me to resubmit my patch.

Thank you,

=E5=9C=A8 Sat, 2 Apr 2016 18:32:30 +0200
Alexey Gladkov <gladkov.alexey@gmail.com> =E5=B7=B2=E5=AF=AB=E5=85=A5=EF=BC=
=9A

> On Wed, Mar 30, 2016 at 01:46:40PM -0500, Perry Thompson wrote:
> > Hello,
> >=20
> > I am submitting a patch for the carpalx keymap. A patch to
> > xkeyboard-config has already been submitted as well. More
> > information can be found at http://mkweb.bcgsc.ca/carpalx ,
> > currently listed under QGMLWY and QGMLWB, (carpalx and
> > carpalx-full, respectively). Martin, the creator of the layout,
> > will be updating the site to let users of the layout know of the
> > name formalization and integration of the layout into Linux.
> >=20
> > Please let me know if you need any other information from me. =20
>=20
> Applied, thanks!
>=20


