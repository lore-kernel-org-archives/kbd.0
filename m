Received: from us-smtp-delivery-44.mimecast.com (us-smtp-delivery-44.mimecast.com [205.139.111.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6338D28E06
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.org
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-670-i3EHtXpfN1G4OlVD1ZCyfQ-1; Thu, 04 Jan 2024 13:16:09 -0500
X-MC-Unique: i3EHtXpfN1G4OlVD1ZCyfQ-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com [10.11.54.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 4F3E687B2A1
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:09 +0000 (UTC)
Received: from localhost.redhat.com (unknown [10.45.224.14])
	by smtp.corp.redhat.com (Postfix) with ESMTP id E674C3C27
	for <kbd@lists.linux.dev>; Thu,  4 Jan 2024 18:16:08 +0000 (UTC)
From: Alexey Gladkov <legion@kernel.org>
To: kbd@lists.linux.dev
Subject: [PATCH 2/4] xkbsupport: Create a list of used codes
Date: Thu,  4 Jan 2024 18:15:16 +0000
Message-ID: <65b88d9b5ca46b6c6b9d2b13936c62b9060215e4.1704392039.git.legion@kernel.org>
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

This is preparation with the following changes. We create a binary
search tree with all the unicodes that are used in the generated keymap
so that we can later check whether the unicode symbol is used or not.

Signed-off-by: Alexey Gladkov <legion@kernel.org>
---
 src/xkbsupport.c | 50 +++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/src/xkbsupport.c b/src/xkbsupport.c
index 694d516f..3caf8465 100644
--- a/src/xkbsupport.c
+++ b/src/xkbsupport.c
@@ -1,3 +1,6 @@
+#define _GNU_SOURCE
+#include <search.h>
+
 #include <stdlib.h>
 #include <string.h>
 #include <errno.h>
@@ -37,6 +40,7 @@ struct xkeymap {
 =09struct xkb_context *xkb;
 =09struct xkb_keymap *keymap;
 =09struct lk_ctx *ctx;
+=09void *used_codes;
 };
=20
 /*
@@ -171,6 +175,15 @@ static const char *map_xkbsym_to_ksym(const char *xkb_=
sym)
 =09return NULL;
 }
=20
+static int compare_codes(const void *pa, const void *pb)
+{
+=09if (*(int *) pa < *(int *) pb)
+=09=09return -1;
+=09if (*(int *) pa > *(int *) pb)
+=09=09return 1;
+=09return 0;
+}
+
 static void print_modifiers(struct xkb_keymap *keymap, struct xkb_mask *ma=
sk)
 {
 =09xkb_mod_index_t num_mods =3D xkb_keymap_num_mods(keymap);
@@ -351,6 +364,32 @@ static int xkeymap_get_symbol(struct xkb_keymap *keyma=
p,
 =09return 1;
 }
=20
+static int used_code(struct xkeymap *xkeymap, int code)
+{
+=09return tfind(&code, &xkeymap->used_codes, compare_codes) !=3D NULL;
+}
+
+static void remember_code(struct xkeymap *xkeymap, int code)
+{
+=09int *ptr, **val;
+
+=09if (used_code(xkeymap, code))
+=09=09return;
+
+=09ptr =3D malloc(sizeof(code));
+=09if (!ptr)
+=09=09kbd_error(1, errno, "out of memory");
+
+=09*ptr =3D code;
+
+=09val =3D tsearch(ptr, &xkeymap->used_codes, compare_codes);
+=09if (!val)
+=09=09kbd_error(1, errno, "out of memory");
+
+=09if (*val !=3D ptr)
+=09=09free(ptr);
+}
+
 static void xkeymap_add_value(struct xkeymap *xkeymap, int modifier, int c=
ode, int keyvalue[MAX_NR_KEYMAPS])
 {
 =09if (!modifier || (modifier & (1 << KG_SHIFT)))
@@ -438,9 +477,6 @@ static int xkeymap_walk(struct xkeymap *xkeymap)
 =09=09=09}
 =09=09}
=20
-=09=09if (getenv("LK_XKB_DEBUG"))
-=09=09=09continue;
-
 process_keycode:
 =09=09unsigned short layout =3D 0;
=20
@@ -455,6 +491,11 @@ process_keycode:
 =09=09=09=09=09keyvalue[i] =3D keyvalue[layout_switch[layout]];
 =09=09=09}
=20
+=09=09=09remember_code(xkeymap, keyvalue[i]);
+
+=09=09=09if (getenv("LK_XKB_DEBUG"))
+=09=09=09=09continue;
+
 =09=09=09if (lk_add_key(xkeymap->ctx, i, (int) KERN_KEYCODE(keycode), keyv=
alue[i]) < 0)
 =09=09=09=09goto err;
 =09=09}
@@ -506,6 +547,9 @@ int convert_xkb_keymap(struct lk_ctx *ctx, struct xkeym=
ap_params *params, int op
 =09}
=20
 end:
+=09if (xkeymap.used_codes)
+=09=09tdestroy(xkeymap.used_codes, free);
+
 =09xkb_keymap_unref(xkeymap.keymap);
 =09xkb_context_unref(xkeymap.xkb);
=20
--=20
2.43.0

