Received: from us-smtp-delivery-44.mimecast.com (us-smtp-delivery-44.mimecast.com [207.211.30.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C37C28E09
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.org
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-673-ugEiI4bBMtWJXxjmaDtZgw-1; Thu,
 04 Jan 2024 13:16:10 -0500
X-MC-Unique: ugEiI4bBMtWJXxjmaDtZgw-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com [10.11.54.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 868FC383008A
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:10 +0000 (UTC)
Received: from localhost.redhat.com (unknown [10.45.224.14])
	by smtp.corp.redhat.com (Postfix) with ESMTP id 2A1033C27
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:10 +0000 (UTC)
From: Alexey Gladkov <legion@kernel.org>
To: kbd@lists.linux.dev
Subject: [PATCH 4/4] xkbsupport: Add xkb compose
Date: Thu,  4 Jan 2024 18:15:18 +0000
Message-ID: <718215045881609a094090ff871742b63a693363.1704392039.git.legion@kernel.org>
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

The approach to using compose differs between libxkbcommon and kernel.
Compose in the kernel has stricter restrictions.

1. Length of sequence.

xkb: The length of the compose sequence can be any (or very long).
kbd: The length of the sequence is 2.

2. Length of result.

xkb: Again, the result of the sequence can be anything.
kbd: The result of compose restricted by unsigned int.

3. How to use compose.

xkb: The libxkbcommon library loads the entire table for all locales
(more than 5000 combinations) and as characters are typed, it narrows
the number of variants until there is only one sequence left. The
library is not limited by the amount of memory by the number of stored
variants.

kbd: Compose sequences are loaded into the kernel (ioctl KDGKBDIACR) and
after that it is applied in the kernel without our participation. A table
in the kernel is limited to 256 records.

To reduce the number of combinations:

1. We must ignore all xkb compose sequences longer than 2.
2. We should ignore sequences that use unicodes that are not used in the
   generated keymap.

Such tricks allow you to reduce 5000+ to ~220 (for en,ru keymap).
Unfortunately, there is no guarantee yet that the amount of compose will
be within the limit and there is no way to control it yet.

Signed-off-by: Alexey Gladkov <legion@kernel.org>
---
 src/loadkeys.c   |  26 ++++++++--
 src/xkbsupport.c | 126 +++++++++++++++++++++++++++++++++++++++++++++--
 src/xkbsupport.h |   2 +
 3 files changed, 145 insertions(+), 9 deletions(-)

diff --git a/src/loadkeys.c b/src/loadkeys.c
index d0178c77..c9a3304d 100644
--- a/src/loadkeys.c
+++ b/src/loadkeys.c
@@ -101,7 +101,8 @@ int main(int argc, char *argv[])
 =09=09.model =3D "pc104",
 =09=09.layout =3D NULL,
 =09=09.variant =3D NULL,
-=09=09.options =3D NULL
+=09=09.options =3D NULL,
+=09=09.locale =3D NULL,
 =09};
 =09int use_xkb =3D 0;
 #endif
@@ -130,15 +131,17 @@ int main(int argc, char *argv[])
 =09=09{ "xkb-layout", required_argument, NULL, 3 },
 =09=09{ "xkb-variant", required_argument, NULL, 4 },
 =09=09{ "xkb-options", required_argument, NULL, 5 },
+=09=09{ "xkb-locale", required_argument, NULL, 6 },
 #endif
 =09=09{ NULL, 0, NULL, 0 }
 =09};
 =09const struct kbd_help opthelp[] =3D {
 #ifdef USE_XKB
-=09=09{ "--xkb-model=3DSTR",    _("Specifies model used to choose componen=
t names.") },
-=09=09{ "--xkb-layout=3DSTR",   _("Specifies layout used to choose compone=
nt names.") },
-=09=09{ "--xkb-variant=3DSTR",  _("Specifies layout variant used to choose=
 component names.") },
-=09=09{ "--xkb-options=3DSTR",  _("Adds an option used to choose component=
 names.") },
+=09=09{ "--xkb-model=3DSTR",     _("Specifies model used to choose compone=
nt names.") },
+=09=09{ "--xkb-layout=3DSTR",    _("Specifies layout used to choose compon=
ent names.") },
+=09=09{ "--xkb-variant=3DSTR",   _("Specifies layout variant used to choos=
e component names.") },
+=09=09{ "--xkb-options=3DSTR",   _("Adds an option used to choose componen=
t names.") },
+=09=09{ "--xkb-locale=3DLOCALE", _("Use LOCALE to search an appropriate co=
mpose file.") },
 #endif
 =09=09{ "-C, --console=3DDEV",  _("the console device to be used.") },
 =09=09{ "-a, --ascii",        _("force conversion to ASCII.") },
@@ -183,6 +186,10 @@ int main(int argc, char *argv[])
 =09=09=09=09xkeymap_params.options =3D optarg;
 =09=09=09=09use_xkb =3D 1;
 =09=09=09=09break;
+=09=09=09case 6:
+=09=09=09=09xkeymap_params.locale =3D optarg;
+=09=09=09=09use_xkb =3D 1;
+=09=09=09=09break;
 #endif
 =09=09=09case 'a':
 =09=09=09=09options |=3D OPT_A;
@@ -289,6 +296,15 @@ int main(int argc, char *argv[])
=20
 #ifdef USE_XKB
 =09} else if (use_xkb) {
+=09=09if (!xkeymap_params.locale || !*xkeymap_params.locale)
+=09=09=09xkeymap_params.locale =3D getenv("LC_ALL");
+=09=09if (!xkeymap_params.locale || !*xkeymap_params.locale)
+=09=09=09xkeymap_params.locale =3D getenv("LC_CTYPE");
+=09=09if (!xkeymap_params.locale || !*xkeymap_params.locale)
+=09=09=09xkeymap_params.locale =3D getenv("LANG");
+=09=09if (!xkeymap_params.locale || !*xkeymap_params.locale)
+=09=09=09xkeymap_params.locale =3D "C";
+
 =09=09rc =3D convert_xkb_keymap(ctx, &xkeymap_params, options);
=20
 =09=09if (rc =3D=3D -1)
diff --git a/src/xkbsupport.c b/src/xkbsupport.c
index 77abada0..9fb44879 100644
--- a/src/xkbsupport.c
+++ b/src/xkbsupport.c
@@ -42,8 +42,10 @@ struct sym_pair {
 };
=20
 struct xkeymap {
+=09const char *debug;
 =09struct xkb_context *xkb;
 =09struct xkb_keymap *keymap;
+=09struct xkb_compose_table *compose;
 =09struct lk_ctx *ctx;
 =09void *used_codes;
 =09void *syms_map;
@@ -89,6 +91,12 @@ static struct modifier_mapping modifier_mapping[] =3D {
 =09{ NULL, NULL, 0 },
 };
=20
+static int is_debug(struct xkeymap *xkeymap, const char *val)
+{
+=09if (!xkeymap->debug || (val && strcmp(xkeymap->debug, val)))
+=09=09return 0;
+=09return 1;
+}
=20
 static struct modifier_mapping *convert_modifier(const char *xkb_name)
 {
@@ -391,10 +399,8 @@ static int xkeymap_walk(struct xkeymap *xkeymap)
 =09=09=09=09else if (ret < 0)
 =09=09=09=09=09goto err;
=20
-=09=09=09=09if (getenv("LK_XKB_DEBUG")) {
+=09=09=09=09if (is_debug(xkeymap, NULL))
 =09=09=09=09=09xkeymap_walk_printer(xkeymap, layout, level, keycode, sym);
-=09=09=09=09=09continue;
-=09=09=09=09}
=20
 =09=09=09=09if (sym =3D=3D XKB_KEY_ISO_Next_Group) {
 =09=09=09=09=09int shiftl_lock =3D lk_ksym_to_unicode(xkeymap->ctx, "Shift=
L_Lock");
@@ -513,6 +519,98 @@ err:
 =09return -1;
 }
=20
+static void xkeymap_compose_printer(struct xkb_compose_table_entry *entry)
+{
+=09char buf[128];
+=09int offset =3D 20;
+=09size_t seqlen =3D 0;
+=09const xkb_keysym_t *syms =3D xkb_compose_table_entry_sequence(entry, &s=
eqlen);
+=09const char *chr =3D xkb_compose_table_entry_utf8(entry);
+=09xkb_keysym_t keysym =3D xkb_compose_table_entry_keysym(entry);
+
+=09printf("Compose: \"%s\" (chars=3D%ld) ", chr, strlen(chr));
+
+=09if (xkb_keysym_get_name(keysym, buf, sizeof(buf)) > 0)
+=09=09offset -=3D printf("<%s>", buf);
+=09else
+=09=09offset -=3D printf("<?>");
+
+=09for (; offset > 0; offset--)
+=09=09printf(" ");
+
+=09printf(" -> sequence[%ld] =3D { ", seqlen);
+=09for (size_t i =3D 0; i < seqlen; i++) {
+=09=09if (xkb_keysym_get_name(syms[i], buf, sizeof(buf)) > 0)
+=09=09=09printf("<%s> ", buf);
+=09=09else
+=09=09=09printf("<?> ");
+=09}
+=09printf("}\n");
+}
+
+static int xkeymap_compose(struct xkeymap *xkeymap)
+{
+=09int ret =3D 0;
+=09struct xkb_compose_table_iterator *iter =3D xkb_compose_table_iterator_=
new(xkeymap->compose);
+=09struct xkb_compose_table_entry *entry;
+
+=09if (!iter) {
+=09=09kbd_warning(0, "xkb_compose_table_iterator_new failed");
+=09=09return -1;
+=09}
+
+=09while ((entry =3D xkb_compose_table_iterator_next(iter))) {
+=09=09size_t seqlen =3D 0;
+=09=09const xkb_keysym_t *syms =3D xkb_compose_table_entry_sequence(entry,=
 &seqlen);
+=09=09xkb_keysym_t keysym =3D xkb_compose_table_entry_keysym(entry);
+
+=09=09if (is_debug(xkeymap, "1")) {
+=09=09=09xkeymap_compose_printer(entry);
+=09=09=09continue;
+=09=09}
+
+=09=09if (keysym =3D=3D XKB_KEY_NoSymbol)
+=09=09=09continue;
+
+=09=09if (seqlen =3D=3D 2) {
+=09=09=09struct lk_kbdiacr ptr;
+=09=09=09int code;
+
+=09=09=09if ((code =3D xkeymap_get_code(xkeymap, syms[0])) < 0 ||
+=09=09=09    !used_code(xkeymap, code))
+=09=09=09=09continue;
+
+=09=09=09ptr.diacr =3D (unsigned int) code;
+
+=09=09=09if ((code =3D xkeymap_get_code(xkeymap, syms[1])) < 0 ||
+=09=09=09    !used_code(xkeymap, code))
+=09=09=09=09continue;
+
+=09=09=09ptr.base =3D (unsigned int) code;
+
+=09=09=09if ((code =3D xkeymap_get_code(xkeymap, keysym)) < 0 ||
+=09=09=09    used_code(xkeymap, code))
+=09=09=09=09continue;
+
+=09=09=09ptr.result =3D (unsigned int) code;
+
+=09=09=09if (is_debug(xkeymap, "2")) {
+=09=09=09=09xkeymap_compose_printer(entry);
+=09=09=09=09continue;
+=09=09=09}
+
+=09=09=09ret =3D lk_append_compose(xkeymap->ctx, &ptr);
+
+=09=09=09if (ret =3D=3D -1)
+=09=09=09=09break;
+=09=09}
+=09}
+
+=09xkb_compose_table_iterator_free(iter);
+
+=09return ret;
+}
+
 int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeymap_params *params, =
int options)
 {
 =09FILE *fp;
@@ -528,6 +626,7 @@ int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeym=
ap_params *params, int op
 =09};
=20
 =09xkeymap.ctx =3D ctx;
+=09xkeymap.debug =3D getenv("LK_XKB_DEBUG");
=20
 =09lk_set_keywords(ctx, LK_KEYWORD_ALTISMETA | LK_KEYWORD_STRASUSUAL);
=20
@@ -548,6 +647,14 @@ int convert_xkb_keymap(struct lk_ctx *ctx, struct xkey=
map_params *params, int op
 =09=09goto end;
 =09}
=20
+=09if (params->locale) {
+=09=09xkeymap.compose =3D xkb_compose_table_new_from_locale(xkeymap.xkb, p=
arams->locale, XKB_COMPOSE_COMPILE_NO_FLAGS);
+=09=09if (!xkeymap.compose) {
+=09=09=09kbd_warning(0, "xkb_compose_table_new_from_locale failed");
+=09=09=09goto end;
+=09=09}
+=09}
+
 =09if ((fp =3D fopen(DATADIR "/xkbtrans/names", "r")) !=3D NULL) {
 =09=09if (parsemap(&xkeymap, fp) < 0) {
 =09=09=09kbd_warning(0, "unable to parse xkb translation names");
@@ -557,10 +664,18 @@ int convert_xkb_keymap(struct lk_ctx *ctx, struct xke=
ymap_params *params, int op
 =09}
=20
 =09if (!(ret =3D xkeymap_walk(&xkeymap))) {
-=09=09if (options & OPT_P)
+=09=09if (!is_debug(&xkeymap, NULL) && (options & OPT_P))
 =09=09=09lk_dump_keymap(ctx, stdout, LK_SHAPE_SEPARATE_LINES, 0);
 =09}
=20
+=09if (xkeymap.compose) {
+=09=09if (xkeymap_compose(&xkeymap) < 0) {
+=09=09=09ret =3D -1;
+=09=09=09goto end;
+=09=09}
+=09=09if (!is_debug(&xkeymap, NULL) && (options & OPT_P))
+=09=09=09lk_dump_diacs(ctx, stdout);
+=09}
 end:
 =09if (xkeymap.used_codes)
 =09=09tdestroy(xkeymap.used_codes, free);
@@ -568,6 +683,9 @@ end:
 =09if (xkeymap.syms_map)
 =09=09tdestroy(xkeymap.syms_map, xkeymap_pair_free);
=20
+=09if (xkeymap.compose)
+=09=09xkb_compose_table_unref(xkeymap.compose);
+
 =09xkb_keymap_unref(xkeymap.keymap);
 =09xkb_context_unref(xkeymap.xkb);
=20
diff --git a/src/xkbsupport.h b/src/xkbsupport.h
index e12e39f6..3d424395 100644
--- a/src/xkbsupport.h
+++ b/src/xkbsupport.h
@@ -2,6 +2,7 @@
 #define _XKB_SUPPORT_H_
=20
 #include <xkbcommon/xkbcommon.h>
+#include <xkbcommon/xkbcommon-compose.h>
 #include "keymap.h"
=20
 struct xkeymap_params {
@@ -9,6 +10,7 @@ struct xkeymap_params {
 =09const char *layout;
 =09const char *variant;
 =09const char *options;
+=09const char *locale;
 };
=20
 int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeymap_params *params, =
int options);
--=20
2.43.0

