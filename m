Received: from us-smtp-delivery-44.mimecast.com (us-smtp-delivery-44.mimecast.com [207.211.30.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB0E28DC3
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.org
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-650-Ohv1DpO4NIyQY8auT6tfpg-1; Thu,
 04 Jan 2024 13:16:11 -0500
X-MC-Unique: Ohv1DpO4NIyQY8auT6tfpg-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com [10.11.54.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mimecast-mx02.redhat.com (Postfix) with ESMTPS id E4A2A383008B
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:09 +0000 (UTC)
Received: from localhost.redhat.com (unknown [10.45.224.14])
	by smtp.corp.redhat.com (Postfix) with ESMTP id 888713C27
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:09 +0000 (UTC)
From: Alexey Gladkov <legion@kernel.org>
To: kbd@lists.linux.dev
Subject: [PATCH 3/4] xkbsupport: Extract translation table
Date: Thu,  4 Jan 2024 18:15:17 +0000
Message-ID: <4dce50945ea36445d676780e785fba67ce47921c.1704392039.git.legion@kernel.org>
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

This will allow us to expand the xkb to kbd keys translation table.

Signed-off-by: Alexey Gladkov <legion@kernel.org>
---
 data/xkbtrans/names | 154 ++++++++++++++++++++++++++++++++++++++
 src/xkbsupport.c    | 176 ++++++++++++++++++++++++--------------------
 2 files changed, 251 insertions(+), 79 deletions(-)
 create mode 100644 data/xkbtrans/names

diff --git a/data/xkbtrans/names b/data/xkbtrans/names
new file mode 100644
index 00000000..f39e8456
--- /dev/null
+++ b/data/xkbtrans/names
@@ -0,0 +1,154 @@
+0=09zero
+1=09one
+2=09two
+3=09three
+4=09four
+5=09five
+6=09six
+7=09seven
+8=09eight
+9=09nine
+Alt_L=09Alt
+Alt_R=09Alt
+Begin=09Begin
+Break=09Break
+Control_L=09Control
+Control_R=09Control
+Down=09Down
+End=09End
+F1=09F1
+F10=09F10
+F11=09F11
+F12=09F12
+F13=09F13
+F14=09F14
+F15=09F15
+F16=09F16
+F17=09F17
+F18=09F18
+F19=09F19
+F2=09F2
+F20=09F20
+F21=09F21
+F22=09F22
+F23=09F23
+F24=09F24
+F25=09F25
+F26=09F26
+F27=09F27
+F28=09F28
+F29=09F29
+F3=09F3
+F30=09F30
+F31=09F31
+F32=09F32
+F33=09F33
+F34=09F34
+F35=09F35
+F4=09F4
+F5=09F5
+F6=09F6
+F7=09F7
+F8=09F8
+F9=09F9
+Find=09Find
+Help=09Help
+Home=09Home
+Hyper_L=09Alt
+Hyper_R=09Alt
+ISO_First_Group=09AltGr_Lock
+ISO_First_Group_Lock=09AltGr_Lock
+ISO_Group_Latch=09AltGr
+ISO_Group_Lock=09AltGr_Lock
+ISO_Group_Shift=09AltGr
+ISO_Last_Group=09AltGr_Lock
+ISO_Last_Group_Lock=09AltGr_Lock
+ISO_Left_Tab=09Meta_Tab
+ISO_Level2_Latch=09Shift
+ISO_Level3_Latch=09AltGr
+ISO_Level3_Lock=09=09AltGr_Lock
+ISO_Level3_Shift=09AltGr
+ISO_Level5_Latch=09AltGr
+ISO_Level5_Lock=09AltGr_Lock
+ISO_Level5_Shift=09AltGr
+ISO_Lock=09Caps_Lock
+ISO_Next_Group=09AltGr_Lock
+ISO_Next_Group_Lock=09AltGr_Lock
+ISO_Prev_Group=09AltGr_Lock
+ISO_Prev_Group_Lock=09AltGr_Lock
+Insert=09Insert
+KP_Down=09KP_2
+KP_End=09KP_1
+KP_Home=09KP_7
+KP_Insert=09KP_0
+KP_Left=09KP_4
+KP_Next=09KP_3
+KP_Prior=09KP_9
+KP_Right=09KP_6
+KP_Up=09KP_8
+L1=09F11
+L10=09F20
+L2=09F12
+L3=09F13
+L4=09F14
+L5=09F15
+L6=09F16
+L7=09F17
+L8=09F18
+L9=09F19
+Left=09Left
+Meta_L=09Alt
+Meta_R=09Alt
+Mode_switch=09AltGr
+Multi_key=09Compose
+Next=09Next
+Num_Lock=09Num_Lock
+Pause=09Pause
+Print=09Control_backslash
+Prior=09Prior
+R1=09F21
+R10=09F30
+R11=09F31
+R12=09F32
+R13=09F33
+R14=09F34
+R15=09F35
+R2=09F22
+R3=09F23
+R4=09F24
+R5=09F25
+R6=09F26
+R7=09F27
+R8=09F28
+R9=09F29
+Right=09Right
+Scroll_Lock=09Scroll_Lock
+Shift_L=09Shift
+Shift_R=09Shift
+Super_L=09Alt
+Super_R=09Alt
+Sys_Req=09Last_Console
+Up=09Up
+XF86Switch_VT_1=09Console_1
+XF86Switch_VT_10=09Console_10
+XF86Switch_VT_11=09Console_11
+XF86Switch_VT_12=09Console_12
+XF86Switch_VT_2=09Console_2
+XF86Switch_VT_3=09Console_3
+XF86Switch_VT_4=09Console_4
+XF86Switch_VT_5=09Console_5
+XF86Switch_VT_6=09Console_6
+XF86Switch_VT_7=09Console_7
+XF86Switch_VT_8=09Console_8
+XF86Switch_VT_9=09Console_9
+dead_V=09dead_caron
+dead_acute=09dead_acute
+dead_breve=09dead_breve
+dead_caron=09dead_caron
+dead_cedilla=09dead_cedilla
+dead_circumflex=09dead_circumflex
+dead_diaeresis=09dead_diaeresis
+dead_doubleacute=09dead_doubleacute
+dead_grave=09dead_grave
+dead_ogonek=09dead_ogonek
+dead_tilde=09dead_tilde
diff --git a/src/xkbsupport.c b/src/xkbsupport.c
index 3caf8465..77abada0 100644
--- a/src/xkbsupport.c
+++ b/src/xkbsupport.c
@@ -36,11 +36,17 @@ static const unsigned int layouts[4][4] =3D {
 =09{ 0, 1, 3, 2 },
 };
=20
+struct sym_pair {
+=09char *xkb_sym;
+=09char *krn_sym;
+};
+
 struct xkeymap {
 =09struct xkb_context *xkb;
 =09struct xkb_keymap *keymap;
 =09struct lk_ctx *ctx;
 =09void *used_codes;
+=09void *syms_map;
 };
=20
 /*
@@ -83,6 +89,7 @@ static struct modifier_mapping modifier_mapping[] =3D {
 =09{ NULL, NULL, 0 },
 };
=20
+
 static struct modifier_mapping *convert_modifier(const char *xkb_name)
 {
 =09struct modifier_mapping *map =3D modifier_mapping;
@@ -96,82 +103,32 @@ static struct modifier_mapping *convert_modifier(const=
 char *xkb_name)
 =09return NULL;
 }
=20
-struct symbols_mapping {
-=09const char *xkb_sym;
-=09const char *krn_sym;
-};
-
-static struct symbols_mapping symbols_mapping[] =3D {
-=09{ "0", "zero" },
-=09{ "1", "one" },
-=09{ "2", "two" },
-=09{ "3", "three" },
-=09{ "4", "four" },
-=09{ "5", "five" },
-=09{ "6", "six" },
-=09{ "7", "seven" },
-=09{ "8", "eight" },
-=09{ "9", "nine" },
-=09{ "KP_Insert", "KP_0" },
-=09{ "KP_End", "KP_1" },
-=09{ "KP_Down", "KP_2" },
-=09{ "KP_Next", "KP_3" },
-=09{ "KP_Left", "KP_4" },
-=09{ "KP_Right", "KP_6" },
-=09{ "KP_Home", "KP_7" },
-=09{ "KP_Up", "KP_8" },
-=09{ "KP_Prior", "KP_9" },
-=09{ "KP_Begin", "VoidSymbol" },
-=09{ "KP_Delete", "VoidSymbol" },
-=09{ "Alt_R", "Alt" },
-=09{ "Alt_L", "Alt" },
-=09{ "Control_R", "Control" },
-=09{ "Control_L", "Control" },
-=09{ "Super_R", "Alt" },
-=09{ "Super_L", "Alt" },
-=09{ "Hyper_R", "Alt" },
-=09{ "Hyper_L", "Alt" },
-=09{ "Mode_switch", "AltGr" },
-=09{ "ISO_Group_Shift", "AltGr" },
-=09{ "ISO_Group_Latch", "AltGr" },
-=09{ "ISO_Group_Lock", "AltGr_Lock" },
-=09{ "ISO_Next_Group", "AltGr_Lock" },
-=09{ "ISO_Next_Group_Lock", "AltGr_Lock" },
-=09{ "ISO_Prev_Group", "AltGr_Lock" },
-=09{ "ISO_Prev_Group_Lock", "AltGr_Lock" },
-=09{ "ISO_First_Group", "AltGr_Lock" },
-=09{ "ISO_First_Group_Lock", "AltGr_Lock" },
-=09{ "ISO_Last_Group", "AltGr_Lock" },
-=09{ "ISO_Last_Group_Lock", "AltGr_Lock" },
-=09{ "ISO_Level3_Shift", "AltGr" },
-=09{ "ISO_Left_Tab", "Meta_Tab" },
-=09{ "XF86Switch_VT_1", "Console_1" },
-=09{ "XF86Switch_VT_2", "Console_2" },
-=09{ "XF86Switch_VT_3", "Console_3" },
-=09{ "XF86Switch_VT_4", "Console_4" },
-=09{ "XF86Switch_VT_5", "Console_5" },
-=09{ "XF86Switch_VT_6", "Console_6" },
-=09{ "XF86Switch_VT_7", "Console_7" },
-=09{ "XF86Switch_VT_8", "Console_8" },
-=09{ "XF86Switch_VT_9", "Console_9" },
-=09{ "XF86Switch_VT_10", "Console_10" },
-=09{ "XF86Switch_VT_11", "Console_11" },
-=09{ "XF86Switch_VT_12", "Console_12" },
-=09{ "Sys_Req", "Last_Console" },
-=09{ "Print", "Control_backslash" },
-=09{ NULL, NULL },
-};
+static void xkeymap_pair_free(void *pa)
+{
+=09struct sym_pair *pair =3D pa;
+=09if (!pair)
+=09=09return;
+=09free(pair->xkb_sym);
+=09free(pair->krn_sym);
+=09free(pair);
+}
=20
-static const char *map_xkbsym_to_ksym(const char *xkb_sym)
+static int compare_by_xkbsym(const void *pa, const void *pb)
 {
-=09struct symbols_mapping *map =3D symbols_mapping;
+=09return strcmp(((struct sym_pair *)pa)->xkb_sym,
+=09=09      ((struct sym_pair *)pb)->xkb_sym);
+}
=20
-=09while (map->xkb_sym) {
-=09=09if (!strcmp(map->xkb_sym, xkb_sym))
-=09=09=09return map->krn_sym;
-=09=09map++;
-=09}
+static const char *map_xkbsym_to_ksym(struct xkeymap *xkeymap, char *xkb_s=
ym)
+{
+=09struct sym_pair **val;
+=09struct sym_pair pair =3D {
+=09=09.xkb_sym =3D xkb_sym,
+=09};
=20
+=09val =3D tfind(&pair, &xkeymap->syms_map, compare_by_xkbsym);
+=09if (val)
+=09=09return ((struct sym_pair *) *val)->krn_sym;
 =09return NULL;
 }
=20
@@ -236,7 +193,7 @@ static void xkeymap_walk_printer(struct xkeymap *xkeyma=
p,
 =09=09return;
 =09}
=20
-=09if (!(symname =3D map_xkbsym_to_ksym(s)))
+=09if (!(symname =3D map_xkbsym_to_ksym(xkeymap, s)))
 =09=09symname =3D s;
=20
 =09if (unicode =3D=3D 0) {
@@ -303,7 +260,7 @@ static int parse_hexcode(const char *symname)
 =09return 0;
 }
=20
-static int xkeymap_get_code(struct lk_ctx *ctx, xkb_keysym_t symbol)
+static int xkeymap_get_code(struct xkeymap *xkeymap, xkb_keysym_t symbol)
 {
 =09uint32_t xkb_unicode;
 =09int ret, unicode;
@@ -321,10 +278,10 @@ static int xkeymap_get_code(struct lk_ctx *ctx, xkb_k=
eysym_t symbol)
=20
 =09if ((unicode =3D parse_hexcode(symbuf)) !=3D 0) {
 =09=09;
-=09} else if ((symname =3D map_xkbsym_to_ksym(symbuf)) !=3D NULL) {
+=09} else if ((symname =3D map_xkbsym_to_ksym(xkeymap, symbuf)) !=3D NULL)=
 {
 =09=09unicode =3D parse_hexcode(symname);
 =09=09if (!unicode)
-=09=09=09unicode =3D lk_ksym_to_unicode(ctx, symname);
+=09=09=09unicode =3D lk_ksym_to_unicode(xkeymap->ctx, symname);
=20
 =09} else if ((xkb_unicode =3D xkb_keysym_to_utf32(symbol)) > 0) {
 =09=09unicode =3D (int) xkb_unicode;
@@ -335,7 +292,7 @@ static int xkeymap_get_code(struct lk_ctx *ctx, xkb_key=
sym_t symbol)
 =09ret =3D CODE_FOR_UNKNOWN_KSYM;
=20
 =09if (unicode > 0)
-=09=09ret =3D lk_convert_code(ctx, unicode, TO_AUTO);
+=09=09ret =3D lk_convert_code(xkeymap->ctx, unicode, TO_AUTO);
=20
 =09if (ret =3D=3D CODE_FOR_UNKNOWN_KSYM) {
 =09=09kbd_warning(0, "unable to convert code <%s> and replace it with Void=
Symbol", symbuf);
@@ -451,7 +408,7 @@ static int xkeymap_walk(struct xkeymap *xkeymap)
 =09=09=09=09=09goto process_keycode;
 =09=09=09=09}
=20
-=09=09=09=09if ((value =3D xkeymap_get_code(xkeymap->ctx, sym)) < 0)
+=09=09=09=09if ((value =3D xkeymap_get_code(xkeymap, sym)) < 0)
 =09=09=09=09=09continue;
=20
 =09=09=09=09xkeymap_keycode_mask(xkeymap->keymap, layout, level, keycode, =
&keycode_mask);
@@ -506,10 +463,60 @@ err:
 =09return -1;
 }
=20
+static int parsemap(struct xkeymap *xkeymap, FILE *fp)
+{
+=09char buffer[BUFSIZ];
+=09char *p, *q, *xkb_sym =3D NULL, *krn_sym =3D NULL;
+=09struct sym_pair **val, *pair =3D NULL;
+
+=09while (fgets(buffer, sizeof(buffer) - 1, fp)) {
+=09=09for (p =3D buffer; isspace(*p); p++);
+
+=09=09if (*p =3D=3D '#' || *p =3D=3D '\0')
+=09=09=09continue;
+
+=09=09for (q =3D p; *q !=3D '\0' && !isspace(*q); q++);
+=09=09*q =3D '\0';
+
+=09=09xkb_sym =3D p;
+
+=09=09if (p !=3D q)
+=09=09=09for(p =3D ++q; isspace(*p); p++);
+
+=09=09for (q =3D p; *q !=3D '\0' && !isspace(*q); q++);
+=09=09*q =3D '\0';
+
+=09=09krn_sym =3D p;
+
+=09=09pair =3D calloc(1, sizeof(*pair));
+=09=09if (!pair)
+=09=09=09goto err;
+
+=09=09pair->xkb_sym =3D strdup(xkb_sym);
+=09=09pair->krn_sym =3D strdup(krn_sym);
+
+=09=09if (!pair->xkb_sym || !pair->krn_sym)
+=09=09=09goto err;
+
+=09=09val =3D tsearch(pair, &xkeymap->syms_map, compare_by_xkbsym);
+=09=09if (!val)
+=09=09=09goto err;
+
+=09=09if (*val !=3D pair)
+=09=09=09xkeymap_pair_free(pair);
+
+=09=09pair =3D NULL;
+=09}
+=09return 0;
+err:
+=09xkeymap_pair_free(pair);
+=09return -1;
+}
=20
 int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeymap_params *params, =
int options)
 {
-=09struct xkeymap xkeymap;
+=09FILE *fp;
+=09struct xkeymap xkeymap =3D { 0 };
 =09int ret =3D -1;
=20
 =09struct xkb_rule_names names =3D {
@@ -541,6 +548,14 @@ int convert_xkb_keymap(struct lk_ctx *ctx, struct xkey=
map_params *params, int op
 =09=09goto end;
 =09}
=20
+=09if ((fp =3D fopen(DATADIR "/xkbtrans/names", "r")) !=3D NULL) {
+=09=09if (parsemap(&xkeymap, fp) < 0) {
+=09=09=09kbd_warning(0, "unable to parse xkb translation names");
+=09=09=09goto end;
+=09=09}
+=09=09fclose(fp);
+=09}
+
 =09if (!(ret =3D xkeymap_walk(&xkeymap))) {
 =09=09if (options & OPT_P)
 =09=09=09lk_dump_keymap(ctx, stdout, LK_SHAPE_SEPARATE_LINES, 0);
@@ -550,6 +565,9 @@ end:
 =09if (xkeymap.used_codes)
 =09=09tdestroy(xkeymap.used_codes, free);
=20
+=09if (xkeymap.syms_map)
+=09=09tdestroy(xkeymap.syms_map, xkeymap_pair_free);
+
 =09xkb_keymap_unref(xkeymap.keymap);
 =09xkb_context_unref(xkeymap.xkb);
=20
--=20
2.43.0

