Received: from us-smtp-delivery-44.mimecast.com (us-smtp-delivery-44.mimecast.com [207.211.30.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691CF28E0C
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.org
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-403-qjNPgbTbOXihYA8wV7nVPw-1; Thu,
 04 Jan 2024 13:16:09 -0500
X-MC-Unique: qjNPgbTbOXihYA8wV7nVPw-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com [10.11.54.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mimecast-mx02.redhat.com (Postfix) with ESMTPS id ADC661C3B64D
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:08 +0000 (UTC)
Received: from localhost.redhat.com (unknown [10.45.224.14])
	by smtp.corp.redhat.com (Postfix) with ESMTP id 18A5B3C27
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:07 +0000 (UTC)
From: Alexey Gladkov <legion@kernel.org>
To: kbd@lists.linux.dev
Subject: [PATCH 1/4] Add keymap generation from the xkb database
Date: Thu,  4 Jan 2024 18:15:15 +0000
Message-ID: <276e4450193ad26c5b3536d8421378629816edb2.1704392039.git.legion@kernel.org>
In-Reply-To: <cover.1704392039.git.legion@kernel.org>
References: <cover.1704392039.git.legion@kernel.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.1
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: kernel.org
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=WINDOWS-1252; x-default=true

Xorg/Wayland uses its own keyboard configuration mechanism. Because of
this, the configuration of the text console and Xorg layouts may differ.
Not all combinations of Xorg layouts have a keymap in the kbd database.
It's inconvenient for users.

To solve this we can try converting the Xorg layout to a text console
keymap.

To access the XKB (X Keyboard Extension) database, you can use
libxkbcommon, which does not depend on the X11 libraries.

libxkbcommon is a keyboard keymap compiler and support library which
processes a reduced subset of keymaps as defined by the XKB
specification [1].

libxkbcommon does not distribute a keymap dataset itself, other than for
testing purposes. The most common dataset is xkeyboard-config, which is
used by all current distributions for their X11 XKB data [2].

There is a project that uses a similar approach to unify configurations.
This is console-setup [3].

I talked with Anton Zinoviev and he helped me figure out their idea of
switching multiple layouts with a single key combination:

> how you solved the problem of switching more than two layouts with one
> key combination ?

The keys with ISO_Next_Group, for example the right Alt (keynumber 100),
are defined like this:

keycode 100 =3D ShiftL_lock
ShiftL keycode 100 =3D ShiftR_lock
ShiftR keycode 100 =3D ShiftR_lock
ShiftL ShiftR keycode 100 =3D ShiftL_lock

So this key will work in the following way:

no modifiers are active -> ShiftL is active
ShiftL is active -> ShiftL and ShiftR are active
ShiftL and ShiftR are active -> ShiftR is active
ShiftR is active -> no modifiers are active

The groups (the layouts) are placed in the following way:

active modifiers  1 group    2 groups    3 groups    4 groups
----------------  -------    --------    --------    --------
no modifier       group 1    group 1     group 1     group 1
ShiftL            group 1    group 2     group 2     group 2
ShiftR            group 1    group 2     group 3     group 4
ShiftL+ShiftR     group 1    group 1     group 1     group 3

In this way we have the following cycles:

1 group: gr1->gr1->gr1->...
2 groups: gr1->gr2->gr1->gr2->...
3 groups: gr1->gr2->gr1->gr4->gr1->gr2->gr1->gr4->...
4 groups: gr1->gr2->gr3->gr4->gr1->gr2->gr3->gr4->...

--
Anton Zinoviev

The difference with this implementation is that I am not trying to read
and parse the XKB base files. I analyze the resulting xkb keymap.

[1] https://xkbcommon.org/doc/current/index.html
[2] https://www.freedesktop.org/wiki/Software/XKeyboardConfig/
[3] https://salsa.debian.org/installer-team/console-setup.git

Signed-off-by: Alexey Gladkov <legion@kernel.org>
---
 configure.ac     |  10 +
 src/Makefile.am  |   6 +
 src/loadkeys.c   |  64 +++++-
 src/loadkeys.h   |  13 ++
 src/xkbsupport.c | 513 +++++++++++++++++++++++++++++++++++++++++++++++
 src/xkbsupport.h |  16 ++
 6 files changed, 613 insertions(+), 9 deletions(-)
 create mode 100644 src/loadkeys.h
 create mode 100644 src/xkbsupport.c
 create mode 100644 src/xkbsupport.h

diff --git a/configure.ac b/configure.ac
index a4be8383..f57317e5 100644
--- a/configure.ac
+++ b/configure.ac
@@ -179,6 +179,15 @@ AM_CONDITIONAL(BUILD_TESTS, test "$build_tests" !=3D "=
no")
 AC_CHECK_PROG([HAVE_DOXYGEN], [doxygen], [yes], [no])
 AM_CONDITIONAL(HAVE_DOXYGEN, test "$HAVE_DOXYGEN" =3D "yes")
=20
+AC_ARG_ENABLE([xkb],
+=09[AS_HELP_STRING([--enable-xkb],
+=09=09=09[allow to generate kernel keymaps based on xkb database @<:@defau=
lt=3Dyes@:>@])],
+=09[USE_XKB=3D$enableval],[USE_XKB=3Dyes])
+AS_IF([test "x$USE_XKB" !=3D xno],
+=09[PKG_CHECK_MODULES(XKBCOMMON, xkbcommon, [HAVE_XKBCOMMON=3Dyes], [HAVE_=
XKBCOMMON=3Dno])],
+=09[USE_XKB=3Dno])
+AM_CONDITIONAL(USE_XKB, test "$USE_XKB" =3D "yes")
+
 AC_CONFIG_FILES([Makefile
 =09=09data/Makefile
 =09=09docs/Makefile
@@ -228,4 +237,5 @@ AC_MSG_RESULT([
 =09libkbdfile:             ${BUILD_LIBKBDFILE}
 =09libkeymap:              ${BUILD_LIBKEYMAP}
 =09libkfont:               ${BUILD_LIBKFONT}
+=09xkb support:            ${USE_XKB}
 ])
diff --git a/src/Makefile.am b/src/Makefile.am
index c495883d..7e4757e5 100644
--- a/src/Makefile.am
+++ b/src/Makefile.am
@@ -78,6 +78,12 @@ LDADD =3D \
 =09@LIBINTL@ \
 =09$(CODE_COVERAGE_LIBS)
=20
+if USE_XKB
+loadkeys_SOURCES +=3D xkbsupport.c
+loadkeys_CFLAGS =3D -DUSE_XKB @XKBCOMMON_CFLAGS@
+LDADD +=3D @XKBCOMMON_LIBS@
+endif
+
 install-exec-hook:
 =09for i in psfaddtable psfgettable psfstriptable; do \
 =09=09rm -f $(DESTDIR)$(bindir)/$$i; \
diff --git a/src/loadkeys.c b/src/loadkeys.c
index 0176c518..d0178c77 100644
--- a/src/loadkeys.c
+++ b/src/loadkeys.c
@@ -25,6 +25,12 @@
 #include "paths.h"
 #include "keymap.h"
=20
+#include "loadkeys.h"
+
+#ifdef USE_XKB
+#include "xkbsupport.h"
+#endif
+
 static const char *const dirpath1[] =3D {
 =09DATADIR "/" KEYMAPDIR "/**",
 =09KERNDIR "/",
@@ -90,6 +96,16 @@ int main(int argc, char *argv[])
 =09struct kbdfile_ctx *fctx;
 =09struct kbdfile *fp =3D NULL;
=20
+#ifdef USE_XKB
+=09struct xkeymap_params xkeymap_params =3D {
+=09=09.model =3D "pc104",
+=09=09.layout =3D NULL,
+=09=09.variant =3D NULL,
+=09=09.options =3D NULL
+=09};
+=09int use_xkb =3D 0;
+#endif
+
 =09set_progname(argv[0]);
 =09setuplocale();
=20
@@ -108,9 +124,22 @@ int main(int argc, char *argv[])
 =09=09{ "quiet", no_argument, NULL, 'q' },
 =09=09{ "verbose", no_argument, NULL, 'v' },
 =09=09{ "version", no_argument, NULL, 'V' },
+#ifdef USE_XKB
+=09=09//{ "xkb-rules", required_argument, NULL, 1 },
+=09=09{ "xkb-model", required_argument, NULL, 2 },
+=09=09{ "xkb-layout", required_argument, NULL, 3 },
+=09=09{ "xkb-variant", required_argument, NULL, 4 },
+=09=09{ "xkb-options", required_argument, NULL, 5 },
+#endif
 =09=09{ NULL, 0, NULL, 0 }
 =09};
 =09const struct kbd_help opthelp[] =3D {
+#ifdef USE_XKB
+=09=09{ "--xkb-model=3DSTR",    _("Specifies model used to choose componen=
t names.") },
+=09=09{ "--xkb-layout=3DSTR",   _("Specifies layout used to choose compone=
nt names.") },
+=09=09{ "--xkb-variant=3DSTR",  _("Specifies layout variant used to choose=
 component names.") },
+=09=09{ "--xkb-options=3DSTR",  _("Adds an option used to choose component=
 names.") },
+#endif
 =09=09{ "-C, --console=3DDEV",  _("the console device to be used.") },
 =09=09{ "-a, --ascii",        _("force conversion to ASCII.") },
 =09=09{ "-b, --bkeymap",      _("output a binary keymap to stdout.") },
@@ -127,15 +156,6 @@ int main(int argc, char *argv[])
 =09=09{ NULL, NULL }
 =09};
=20
-=09enum options {
-=09=09OPT_A =3D (1 << 1),
-=09=09OPT_B =3D (1 << 2),
-=09=09OPT_D =3D (1 << 3),
-=09=09OPT_M =3D (1 << 4),
-=09=09OPT_U =3D (1 << 5),
-=09=09OPT_P =3D (1 << 6)
-=09};
-
 =09ctx =3D lk_init();
 =09if (!ctx) {
 =09=09exit(EXIT_FAILURE);
@@ -146,6 +166,24 @@ int main(int argc, char *argv[])
=20
 =09while ((c =3D getopt_long(argc, argv, short_opts, long_opts, NULL)) !=
=3D -1) {
 =09=09switch (c) {
+#ifdef USE_XKB
+=09=09=09case 2:
+=09=09=09=09xkeymap_params.model =3D optarg;
+=09=09=09=09use_xkb =3D 1;
+=09=09=09=09break;
+=09=09=09case 3:
+=09=09=09=09xkeymap_params.layout =3D optarg;
+=09=09=09=09use_xkb =3D 1;
+=09=09=09=09break;
+=09=09=09case 4:
+=09=09=09=09xkeymap_params.variant =3D optarg;
+=09=09=09=09use_xkb =3D 1;
+=09=09=09=09break;
+=09=09=09case 5:
+=09=09=09=09xkeymap_params.options =3D optarg;
+=09=09=09=09use_xkb =3D 1;
+=09=09=09=09break;
+#endif
 =09=09=09case 'a':
 =09=09=09=09options |=3D OPT_A;
 =09=09=09=09break;
@@ -249,6 +287,14 @@ int main(int argc, char *argv[])
 =09=09if (rc =3D=3D -1)
 =09=09=09goto fail;
=20
+#ifdef USE_XKB
+=09} else if (use_xkb) {
+=09=09rc =3D convert_xkb_keymap(ctx, &xkeymap_params, options);
+
+=09=09if (rc =3D=3D -1)
+=09=09=09goto fail;
+
+#endif
 =09} else if (optind =3D=3D argc) {
 =09=09if (!(fp =3D kbdfile_new(fctx)))
 =09=09=09kbd_error(EXIT_FAILURE, 0, _("Unable to create kbdfile instance: =
%m"));
diff --git a/src/loadkeys.h b/src/loadkeys.h
new file mode 100644
index 00000000..d6ff6e7c
--- /dev/null
+++ b/src/loadkeys.h
@@ -0,0 +1,13 @@
+#ifndef __LOADKEYS_H__
+#define __LOADKEYS_H__
+
+enum options {
+=09OPT_A =3D (1 << 1),
+=09OPT_B =3D (1 << 2),
+=09OPT_D =3D (1 << 3),
+=09OPT_M =3D (1 << 4),
+=09OPT_U =3D (1 << 5),
+=09OPT_P =3D (1 << 6)
+};
+
+#endif /* __LOADKEYS_H__ */
diff --git a/src/xkbsupport.c b/src/xkbsupport.c
new file mode 100644
index 00000000..694d516f
--- /dev/null
+++ b/src/xkbsupport.c
@@ -0,0 +1,513 @@
+#include <stdlib.h>
+#include <string.h>
+#include <errno.h>
+#include <ctype.h>
+
+#include "libcommon.h"
+#include "keymap.h"
+#include "loadkeys.h"
+#include "xkbsupport.h"
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof((a)[0]))
+
+static const int layout_switch[] =3D {
+=090,
+=09(1 << KG_SHIFTL),
+=09(1 << KG_SHIFTR),
+=09(1 << KG_SHIFTL) | (1 << KG_SHIFTR)
+};
+
+/*
+ * number    |
+ * of groups | group
+ * --------------------------
+ *         0 | { 0, 0, 0, 0 }
+ *         1 | { 0, 1, 1, 0 }
+ *         2 | { 0, 1, 2, 0 }
+ *         3 | { 0, 1, 3, 2 }
+ */
+static const unsigned int layouts[4][4] =3D {
+=09{ 0, 0, 0, 0 },
+=09{ 0, 1, 1, 0 },
+=09{ 0, 1, 2, 0 },
+=09{ 0, 1, 3, 2 },
+};
+
+struct xkeymap {
+=09struct xkb_context *xkb;
+=09struct xkb_keymap *keymap;
+=09struct lk_ctx *ctx;
+};
+
+/*
+ * Offset between evdev keycodes (where KEY_ESCAPE is 1), and the evdev XK=
B
+ * keycode set (where ESC is 9).
+ */
+#define EVDEV_OFFSET 8
+
+/*
+ * Convert xkb keycode to kernel keycode.
+ */
+#define KERN_KEYCODE(keycode) (keycode - EVDEV_OFFSET)
+
+/*
+ * Copied from libxkbcommon.
+ * Don't allow more modifiers than we can hold in xkb_mod_mask_t.
+ */
+#define XKB_MAX_MODS ((xkb_mod_index_t)(sizeof(xkb_mod_mask_t) * 8))
+
+struct xkb_mask {
+=09xkb_mod_mask_t mask[XKB_MAX_MODS];
+=09size_t num;
+};
+
+struct modifier_mapping {
+=09const char *xkb_mod;
+=09const char *krn_mod;
+=09const int bit;
+};
+
+static struct modifier_mapping modifier_mapping[] =3D {
+=09{ "Shift",    "shift",   (1u << KG_SHIFT) },
+=09{ "Control",  "control", (1u << KG_CTRL)  },
+=09{ "Lock",     "???",     0                },
+=09{ "Mod1",     "alt",     (1u << KG_ALT)   },
+=09{ "Mod2",     "???",     0                },
+=09{ "Mod3",     "???",     0                },
+=09{ "Mod4",     "???",     0                },
+=09{ "Mod5",     "altgr",   (1u << KG_ALT)   },
+=09{ NULL, NULL, 0 },
+};
+
+static struct modifier_mapping *convert_modifier(const char *xkb_name)
+{
+=09struct modifier_mapping *map =3D modifier_mapping;
+
+=09while (map->xkb_mod) {
+=09=09if (!strcasecmp(map->xkb_mod, xkb_name))
+=09=09=09return map;
+=09=09map++;
+=09}
+
+=09return NULL;
+}
+
+struct symbols_mapping {
+=09const char *xkb_sym;
+=09const char *krn_sym;
+};
+
+static struct symbols_mapping symbols_mapping[] =3D {
+=09{ "0", "zero" },
+=09{ "1", "one" },
+=09{ "2", "two" },
+=09{ "3", "three" },
+=09{ "4", "four" },
+=09{ "5", "five" },
+=09{ "6", "six" },
+=09{ "7", "seven" },
+=09{ "8", "eight" },
+=09{ "9", "nine" },
+=09{ "KP_Insert", "KP_0" },
+=09{ "KP_End", "KP_1" },
+=09{ "KP_Down", "KP_2" },
+=09{ "KP_Next", "KP_3" },
+=09{ "KP_Left", "KP_4" },
+=09{ "KP_Right", "KP_6" },
+=09{ "KP_Home", "KP_7" },
+=09{ "KP_Up", "KP_8" },
+=09{ "KP_Prior", "KP_9" },
+=09{ "KP_Begin", "VoidSymbol" },
+=09{ "KP_Delete", "VoidSymbol" },
+=09{ "Alt_R", "Alt" },
+=09{ "Alt_L", "Alt" },
+=09{ "Control_R", "Control" },
+=09{ "Control_L", "Control" },
+=09{ "Super_R", "Alt" },
+=09{ "Super_L", "Alt" },
+=09{ "Hyper_R", "Alt" },
+=09{ "Hyper_L", "Alt" },
+=09{ "Mode_switch", "AltGr" },
+=09{ "ISO_Group_Shift", "AltGr" },
+=09{ "ISO_Group_Latch", "AltGr" },
+=09{ "ISO_Group_Lock", "AltGr_Lock" },
+=09{ "ISO_Next_Group", "AltGr_Lock" },
+=09{ "ISO_Next_Group_Lock", "AltGr_Lock" },
+=09{ "ISO_Prev_Group", "AltGr_Lock" },
+=09{ "ISO_Prev_Group_Lock", "AltGr_Lock" },
+=09{ "ISO_First_Group", "AltGr_Lock" },
+=09{ "ISO_First_Group_Lock", "AltGr_Lock" },
+=09{ "ISO_Last_Group", "AltGr_Lock" },
+=09{ "ISO_Last_Group_Lock", "AltGr_Lock" },
+=09{ "ISO_Level3_Shift", "AltGr" },
+=09{ "ISO_Left_Tab", "Meta_Tab" },
+=09{ "XF86Switch_VT_1", "Console_1" },
+=09{ "XF86Switch_VT_2", "Console_2" },
+=09{ "XF86Switch_VT_3", "Console_3" },
+=09{ "XF86Switch_VT_4", "Console_4" },
+=09{ "XF86Switch_VT_5", "Console_5" },
+=09{ "XF86Switch_VT_6", "Console_6" },
+=09{ "XF86Switch_VT_7", "Console_7" },
+=09{ "XF86Switch_VT_8", "Console_8" },
+=09{ "XF86Switch_VT_9", "Console_9" },
+=09{ "XF86Switch_VT_10", "Console_10" },
+=09{ "XF86Switch_VT_11", "Console_11" },
+=09{ "XF86Switch_VT_12", "Console_12" },
+=09{ "Sys_Req", "Last_Console" },
+=09{ "Print", "Control_backslash" },
+=09{ NULL, NULL },
+};
+
+static const char *map_xkbsym_to_ksym(const char *xkb_sym)
+{
+=09struct symbols_mapping *map =3D symbols_mapping;
+
+=09while (map->xkb_sym) {
+=09=09if (!strcmp(map->xkb_sym, xkb_sym))
+=09=09=09return map->krn_sym;
+=09=09map++;
+=09}
+
+=09return NULL;
+}
+
+static void print_modifiers(struct xkb_keymap *keymap, struct xkb_mask *ma=
sk)
+{
+=09xkb_mod_index_t num_mods =3D xkb_keymap_num_mods(keymap);
+
+=09for (size_t m =3D 0; m < mask->num; m++) {
+=09=09for (xkb_mod_index_t mod =3D 0; mod < num_mods; mod++) {
+=09=09=09if ((mask->mask[m] & (1u << mod)) =3D=3D 0)
+=09=09=09=09continue;
+
+=09=09=09const char *modname =3D xkb_keymap_mod_get_name(keymap, mod);
+
+=09=09=09printf("%ld:%s(%d) ", m, modname, mod);
+=09=09}
+=09}
+}
+
+static void xkeymap_keycode_mask(struct xkb_keymap *keymap,
+                                 xkb_layout_index_t layout, xkb_level_inde=
x_t level, xkb_keycode_t keycode,
+                                 struct xkb_mask *out)
+{
+=09memset(out->mask, 0, sizeof(out->mask));
+=09out->num =3D xkb_keymap_key_get_mods_for_level(keymap, keycode, layout,=
 level, out->mask, ARRAY_SIZE(out->mask));
+}
+
+static void xkeymap_walk_printer(struct xkeymap *xkeymap,
+                                 xkb_layout_index_t layout, xkb_level_inde=
x_t level,
+=09=09=09=09 xkb_keycode_t keycode, xkb_keysym_t sym)
+{
+=09switch (sym) {
+=09=09case XKB_KEY_ISO_Next_Group:
+=09=09=09printf("* ");
+=09=09=09break;
+=09=09default:
+=09=09=09printf("  ");
+=09=09=09break;
+=09}
+
+=09printf("{%-12s} %d ", xkb_keymap_layout_get_name(xkeymap->keymap, layou=
t), layout);
+=09printf("%d ", level);
+
+=09char s[255];
+=09const char *symname =3D NULL;
+=09int ret, kunicode;
+=09uint32_t unicode =3D xkb_keysym_to_utf32(sym);
+
+=09ret =3D xkb_keysym_get_name(sym, s, sizeof(s));
+
+=09if (ret < 0 || (size_t)ret >=3D sizeof(s)) {
+=09=09kbd_warning(0, "failed to get name of keysym");
+=09=09return;
+=09}
+
+=09if (!(symname =3D map_xkbsym_to_ksym(s)))
+=09=09symname =3D s;
+
+=09if (unicode =3D=3D 0) {
+=09=09if ((kunicode =3D lk_ksym_to_unicode(xkeymap->ctx, symname)) < 0) {
+=09=09=09printf("keycode %3d =3D %s", KERN_KEYCODE(keycode), symname);
+=09=09} else {
+=09=09=09unicode =3D (uint32_t) kunicode;
+=09=09}
+=09}
+
+=09if (unicode > 0)
+=09=09printf("keycode %3d =3D U+%04x %-32s", KERN_KEYCODE(keycode), unicod=
e, symname);
+
+=09printf(" ( ");
+
+=09struct xkb_mask keycode_mask;
+=09xkeymap_keycode_mask(xkeymap->keymap, layout, level, keycode, &keycode_=
mask);
+
+=09if (keycode_mask.num > 0) {
+=09=09xkb_mod_index_t num_mods =3D xkb_keymap_num_mods(xkeymap->keymap);
+
+=09=09for (xkb_mod_index_t mod =3D 0; mod < num_mods; mod++) {
+=09=09=09if ((keycode_mask.mask[0] & (1u << mod)) =3D=3D 0)
+=09=09=09=09continue;
+
+=09=09=09const struct modifier_mapping *map =3D convert_modifier(xkb_keyma=
p_mod_get_name(xkeymap->keymap, mod));
+
+=09=09=09printf("%s ", map->krn_mod);
+=09=09}
+=09}
+
+=09printf(") ( ");
+=09print_modifiers(xkeymap->keymap, &keycode_mask);
+=09printf(")\n");
+}
+
+static int parse_hexcode(const char *symname)
+{
+=09int unicode;
+=09size_t ret =3D strlen(symname);
+
+=09if (ret >=3D 4 && symname[0] =3D=3D '0' && symname[1] =3D=3D 'x') {
+=09=09errno =3D 0;
+=09=09unicode =3D (int) strtol(symname + 2, NULL, 16);
+=09=09if (errno =3D=3D ERANGE) {
+=09=09=09kbd_warning(0, "unable to convert unnamed non-Unicode xkb symbol =
`%s'", symname);
+=09=09=09return -1;
+=09=09}
+=09=09return unicode;
+=09}
+
+=09if (ret >=3D 5 && symname[0] =3D=3D 'U' &&
+=09   isxdigit(symname[1]) && isxdigit(symname[2]) &&
+=09   isxdigit(symname[3]) && isxdigit(symname[4])) {
+=09=09errno =3D 0;
+=09=09unicode =3D (int) strtol(symname + 1, NULL, 16);
+=09=09if (errno =3D=3D ERANGE) {
+=09=09=09kbd_warning(0, "unable to convert unnamed unicode xkb symbol `%s'=
", symname);
+=09=09=09return -1;
+=09=09}
+=09=09return unicode;
+=09}
+
+=09return 0;
+}
+
+static int xkeymap_get_code(struct lk_ctx *ctx, xkb_keysym_t symbol)
+{
+=09uint32_t xkb_unicode;
+=09int ret, unicode;
+=09const char *symname;
+=09char symbuf[BUFSIZ];
+
+=09symbuf[0] =3D 0;
+
+=09ret =3D xkb_keysym_get_name(symbol, symbuf, sizeof(symbuf));
+
+=09if (ret < 0 || (size_t)ret >=3D sizeof(symbuf)) {
+=09=09kbd_warning(0, "failed to get name of keysym");
+=09=09return K_HOLE;
+=09}
+
+=09if ((unicode =3D parse_hexcode(symbuf)) !=3D 0) {
+=09=09;
+=09} else if ((symname =3D map_xkbsym_to_ksym(symbuf)) !=3D NULL) {
+=09=09unicode =3D parse_hexcode(symname);
+=09=09if (!unicode)
+=09=09=09unicode =3D lk_ksym_to_unicode(ctx, symname);
+
+=09} else if ((xkb_unicode =3D xkb_keysym_to_utf32(symbol)) > 0) {
+=09=09unicode =3D (int) xkb_unicode;
+=09} else {
+=09=09unicode =3D K_HOLE;
+=09}
+
+=09ret =3D CODE_FOR_UNKNOWN_KSYM;
+
+=09if (unicode > 0)
+=09=09ret =3D lk_convert_code(ctx, unicode, TO_AUTO);
+
+=09if (ret =3D=3D CODE_FOR_UNKNOWN_KSYM) {
+=09=09kbd_warning(0, "unable to convert code <%s> and replace it with Void=
Symbol", symbuf);
+=09=09ret =3D K_HOLE;
+=09}
+
+=09return ret;
+}
+
+static int xkeymap_get_symbol(struct xkb_keymap *keymap,
+=09=09xkb_keycode_t keycode, xkb_layout_index_t layout, xkb_level_index_t =
level,
+=09=09xkb_keysym_t *symbol)
+{
+=09int num_syms;
+=09const xkb_keysym_t *syms =3D NULL;
+
+=09if (!(num_syms =3D xkb_keymap_key_get_syms_by_level(keymap, keycode, la=
yout, level, &syms)))
+=09=09return 0;
+
+=09if (num_syms > 1) {
+=09=09kbd_warning(0, "fixme: more %d symbol on level", num_syms);
+=09=09return -1;
+=09}
+
+=09*symbol =3D syms[0];
+=09return 1;
+}
+
+static void xkeymap_add_value(struct xkeymap *xkeymap, int modifier, int c=
ode, int keyvalue[MAX_NR_KEYMAPS])
+{
+=09if (!modifier || (modifier & (1 << KG_SHIFT)))
+=09=09code =3D lk_add_capslock(xkeymap->ctx, code);
+
+=09keyvalue[modifier] =3D code;
+}
+
+static int xkeymap_walk(struct xkeymap *xkeymap)
+{
+=09struct xkb_mask keycode_mask;
+=09xkb_mod_index_t num_mods =3D xkb_keymap_num_mods(xkeymap->keymap);
+=09xkb_keycode_t min_keycode =3D xkb_keymap_min_keycode(xkeymap->keymap);
+=09xkb_keycode_t max_keycode =3D xkb_keymap_max_keycode(xkeymap->keymap);
+
+=09if (KERN_KEYCODE(min_keycode) >=3D NR_KEYS) {
+=09=09kbd_warning(0, "keymap defines more keycodes than the kernel can han=
dle.");
+=09=09min_keycode =3D (NR_KEYS - 1) + EVDEV_OFFSET;
+=09}
+
+=09if (KERN_KEYCODE(max_keycode) >=3D NR_KEYS) {
+=09=09kbd_warning(0, "keymap defines more keycodes than the kernel can han=
dle.");
+=09=09max_keycode =3D (NR_KEYS - 1) + EVDEV_OFFSET;
+=09}
+
+=09xkb_layout_index_t num_layouts =3D xkb_keymap_num_layouts(xkeymap->keym=
ap);
+
+=09for (xkb_keycode_t keycode =3D min_keycode; keycode <=3D max_keycode; k=
eycode++) {
+=09=09int keyvalue[MAX_NR_KEYMAPS];
+
+=09=09memset(keyvalue, 0, sizeof(keyvalue));
+
+=09=09for (xkb_layout_index_t layout =3D 0; layout < num_layouts; layout++=
) {
+=09=09=09xkb_level_index_t num_levels =3D xkb_keymap_num_levels_for_key(xk=
eymap->keymap, keycode, layout);
+
+=09=09=09for (xkb_level_index_t level =3D 0; level < num_levels; level++) =
{
+=09=09=09=09xkb_keysym_t sym;
+=09=09=09=09int ret, value;
+
+=09=09=09=09if (!(ret =3D xkeymap_get_symbol(xkeymap->keymap, keycode, lay=
out, level, &sym)))
+=09=09=09=09=09continue;
+=09=09=09=09else if (ret < 0)
+=09=09=09=09=09goto err;
+
+=09=09=09=09if (getenv("LK_XKB_DEBUG")) {
+=09=09=09=09=09xkeymap_walk_printer(xkeymap, layout, level, keycode, sym);
+=09=09=09=09=09continue;
+=09=09=09=09}
+
+=09=09=09=09if (sym =3D=3D XKB_KEY_ISO_Next_Group) {
+=09=09=09=09=09int shiftl_lock =3D lk_ksym_to_unicode(xkeymap->ctx, "Shift=
L_Lock");
+=09=09=09=09=09int shiftr_lock =3D lk_ksym_to_unicode(xkeymap->ctx, "Shift=
R_Lock");
+
+=09=09=09=09=09xkeymap_add_value(xkeymap, layout_switch[0], shiftl_lock, k=
eyvalue);
+=09=09=09=09=09xkeymap_add_value(xkeymap, layout_switch[1], shiftr_lock, k=
eyvalue);
+=09=09=09=09=09xkeymap_add_value(xkeymap, layout_switch[2], shiftr_lock, k=
eyvalue);
+=09=09=09=09=09xkeymap_add_value(xkeymap, layout_switch[3], shiftl_lock, k=
eyvalue);
+
+=09=09=09=09=09goto process_keycode;
+=09=09=09=09}
+
+=09=09=09=09if ((value =3D xkeymap_get_code(xkeymap->ctx, sym)) < 0)
+=09=09=09=09=09continue;
+
+=09=09=09=09xkeymap_keycode_mask(xkeymap->keymap, layout, level, keycode, =
&keycode_mask);
+
+=09=09=09=09for (unsigned short i =3D 0; i < ARRAY_SIZE(layout_switch); i+=
+) {
+=09=09=09=09=09const struct modifier_mapping *map;
+=09=09=09=09=09int modifier =3D layout_switch[i];
+
+=09=09=09=09=09if (layout !=3D layouts[num_layouts - 1][i])
+=09=09=09=09=09=09continue;
+
+=09=09=09=09=09for (xkb_mod_index_t mod =3D 0; mod < num_mods; mod++) {
+=09=09=09=09=09=09if (!(keycode_mask.mask[0] & (1u << mod)))
+=09=09=09=09=09=09=09continue;
+
+=09=09=09=09=09=09map =3D convert_modifier(xkb_keymap_mod_get_name(xkeymap=
->keymap, mod));
+=09=09=09=09=09=09if (map)
+=09=09=09=09=09=09=09modifier |=3D map->bit;
+=09=09=09=09=09}
+
+=09=09=09=09=09xkeymap_add_value(xkeymap, modifier, value, keyvalue);
+=09=09=09=09}
+=09=09=09}
+=09=09}
+
+=09=09if (getenv("LK_XKB_DEBUG"))
+=09=09=09continue;
+
+process_keycode:
+=09=09unsigned short layout =3D 0;
+
+=09=09for (unsigned short i =3D 0; i < ARRAY_SIZE(keyvalue); i++) {
+=09=09=09if (layout < ARRAY_SIZE(layout_switch) && i =3D=3D layout_switch[=
layout + 1])
+=09=09=09=09layout++;
+
+=09=09=09if (!keyvalue[i]) {
+=09=09=09=09if ((i & (1 << KG_SHIFT)))
+=09=09=09=09=09keyvalue[i] =3D keyvalue[layout_switch[layout] | (1 << KG_S=
HIFT)];
+=09=09=09=09if (!keyvalue[i])
+=09=09=09=09=09keyvalue[i] =3D keyvalue[layout_switch[layout]];
+=09=09=09}
+
+=09=09=09if (lk_add_key(xkeymap->ctx, i, (int) KERN_KEYCODE(keycode), keyv=
alue[i]) < 0)
+=09=09=09=09goto err;
+=09=09}
+=09}
+
+=09return 0;
+err:
+=09return -1;
+}
+
+
+int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeymap_params *params, =
int options)
+{
+=09struct xkeymap xkeymap;
+=09int ret =3D -1;
+
+=09struct xkb_rule_names names =3D {
+=09=09.rules =3D "evdev",
+=09=09.model =3D params->model,
+=09=09.layout =3D params->layout,
+=09=09.variant =3D params->variant,
+=09=09.options =3D params->options,
+=09};
+
+=09xkeymap.ctx =3D ctx;
+
+=09lk_set_keywords(ctx, LK_KEYWORD_ALTISMETA | LK_KEYWORD_STRASUSUAL);
+
+=09xkeymap.xkb =3D xkb_context_new(XKB_CONTEXT_NO_FLAGS);
+=09if (!xkeymap.xkb) {
+=09=09kbd_warning(0, "xkb_context_new failed");
+=09=09goto end;
+=09}
+
+=09xkeymap.keymap =3D xkb_keymap_new_from_names(xkeymap.xkb, &names, XKB_K=
EYMAP_COMPILE_NO_FLAGS);
+=09if (!xkeymap.keymap) {
+=09=09kbd_warning(0, "xkb_keymap_new_from_names failed");
+=09=09goto end;
+=09}
+
+=09if (xkb_keymap_num_layouts(xkeymap.keymap) > ARRAY_SIZE(layout_switch))=
 {
+=09=09kbd_warning(0, "too many layouts specified. At the moment, you can u=
se no more than %ld", ARRAY_SIZE(layout_switch));
+=09=09goto end;
+=09}
+
+=09if (!(ret =3D xkeymap_walk(&xkeymap))) {
+=09=09if (options & OPT_P)
+=09=09=09lk_dump_keymap(ctx, stdout, LK_SHAPE_SEPARATE_LINES, 0);
+=09}
+
+end:
+=09xkb_keymap_unref(xkeymap.keymap);
+=09xkb_context_unref(xkeymap.xkb);
+
+=09return ret;
+}
diff --git a/src/xkbsupport.h b/src/xkbsupport.h
new file mode 100644
index 00000000..e12e39f6
--- /dev/null
+++ b/src/xkbsupport.h
@@ -0,0 +1,16 @@
+#ifndef _XKB_SUPPORT_H_
+#define _XKB_SUPPORT_H_
+
+#include <xkbcommon/xkbcommon.h>
+#include "keymap.h"
+
+struct xkeymap_params {
+=09const char *model;
+=09const char *layout;
+=09const char *variant;
+=09const char *options;
+};
+
+int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeymap_params *params, =
int options);
+
+#endif /* _XKB_SUPPORT_H_ */
--=20
2.43.0

