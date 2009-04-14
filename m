Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Tue, 14 Apr 2009 19:45:49 +0200
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Message-ID: <20090414174549.GA4174@graeme>
Mail-Followup-To: kbd@lists.altlinux.org, 524057@bugs.debian.org
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="Kj7319i9nmIyA2yE"
Content-Disposition: inline
Jabber-ID: schm@yne.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Cc: 524057@bugs.debian.org
Subject: [kbd] =?utf-8?q?=5BPATCH=5D_loadkeys=3A_Auto-convert_=E2=80=9Ctra?=
	=?utf-8?q?ditional=E2=80=9D/Unicode_keysyms?=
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
X-List-Received-Date: Tue, 14 Apr 2009 17:46:20 -0000


--Kj7319i9nmIyA2yE
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

The Linux kernel distinguishes between K(KTYP, KVAL) keysyms and Unicode
characters.  This patch makes loadkeys query the console=E2=80=99s Unicode =
mode
and convert between the two keysym types according to the result.  The
theoretical advantage is that less keymaps need both an 8-bit and a
Unicode variant (cf. trq[u], ua[-utf]).

A similar patch (read_keymaps_fmt) has been in use in Debian=E2=80=99s vers=
ion
of kbd since 2004; see <http://bugs.debian.org/251550> for a discussion.
Credit for this goes to Denis Barbier <barbier@linuxfr.org>.

Signed-off-by: Michael Schutte <michi@uiae.at>
---

Alexey, may I ask you to keep the Cc when you reply to this mail?  I=E2=80=
=99d
like to keep a record in the Debian BTS <http://bugs.debian.org/524057>.

I tried my best to check that this patch does no harm, but it is quite
invasive.  I think you really have to triple-check before you git-am =E2=80=
=93 I
don=E2=80=99t want to lock out users from their machines because I missed o=
ne or
the other corner case.

src/loadkeys.c is not included in this patch for readability reasons.

 src/dumpkeys.c |    3 +-
 src/ksyms.c    |  112 ++++++++++++++++++++++++++++++++--------------------=
----
 src/ksyms.h    |    4 +-
 src/loadkeys.y |   72 ++++++++++++++----------------------
 4 files changed, 95 insertions(+), 96 deletions(-)

diff --git a/src/dumpkeys.c b/src/dumpkeys.c
index 879c96f..1e6acba 100644
--- a/src/dumpkeys.c
+++ b/src/dumpkeys.c
@@ -135,8 +135,7 @@ print_keysym(int code, char numeric) {
 	t =3D KTYP(code);
 	v =3D KVAL(code);
 	if (t >=3D syms_size) {
-		code =3D code ^ 0xf000;
-		if (!numeric && (p =3D unicodetoksym(code)) !=3D NULL)
+		if (!numeric && (p =3D codetoksym(code)) !=3D NULL)
 			printf("%-16s", p);
 		else
 			printf("U+%04x          ", code);
diff --git a/src/ksyms.c b/src/ksyms.c
index e8a494a..6946e0b 100644
--- a/src/ksyms.c
+++ b/src/ksyms.c
@@ -1644,7 +1644,7 @@ struct cs {
=20
 /* Functions for both dumpkeys and loadkeys. */
=20
-static int prefer_unicode =3D 0;
+int prefer_unicode =3D 0;
 static const char *chosen_charset =3D NULL;
=20
 void
@@ -1685,11 +1685,6 @@ set_charset(const char *charset) {
 	sym *p;
 	unsigned int i;
=20
-	if (!strcasecmp(charset, "unicode")) {
-		prefer_unicode =3D 1;
-		return 0;
-	}
-
 	for (i =3D 1; i < sizeof(charsets)/sizeof(charsets[0]); i++) {
 		if (!strcasecmp(charsets[i].charset, charset)) {
 			charsets[0].charset =3D charsets[i].charset;
@@ -1700,7 +1695,7 @@ set_charset(const char *charset) {
 				if(p->name[0])
 					syms[0].table[i] =3D p->name;
 			}
-			chosen_charset =3D charset;
+			chosen_charset =3D strdup(charset);
 			return 0;
 		}
 	}
@@ -1710,38 +1705,66 @@ set_charset(const char *charset) {
 }
=20
 const char *
-unicodetoksym(int code) {
+codetoksym(int code) {
 	unsigned int i;
 	int j;
 	sym *p;
=20
 	if (code < 0)
 		return NULL;
-	if (code < 0x80)
-		return iso646_syms[code];
-	for (i =3D 0; i < sizeof(charsets)/sizeof(charsets[0]); i++) {
-		p =3D charsets[i].charnames;
-		for (j =3D charsets[i].start; j < 256; j++, p++) {
-			if (p->uni =3D=3D code && p->name[0])
+
+	if (code < 0x1000) {	/* "traditional" keysym */
+		if (KTYP(code) =3D=3D KT_META)
+			return NULL;
+		if (KTYP(code) =3D=3D KT_LETTER)
+			code =3D K(KT_LATIN, KVAL(code));
+		if (KTYP(code) > KT_LATIN)
+			return syms[KTYP(code)].table[KVAL(code)];
+
+		for (i =3D 0; i < sizeof(charsets)/sizeof(charsets[0]); i++) {
+			p =3D charsets[i].charnames;
+			if (!p)
+				continue;
+			p +=3D KVAL(code) - charsets[i].start;
+			if (p->name[0])
 				return p->name;
 		}
 	}
+
+	else {			/* Unicode keysym */
+		code ^=3D 0xf000;
+
+		if (code < 0x80)
+			return iso646_syms[code];
+
+		for (i =3D 0; i < sizeof(charsets)/sizeof(charsets[0]); i++) {
+			p =3D charsets[i].charnames;
+			if (!p)
+				continue;
+			for (j =3D charsets[i].start; j < 256; j++, p++) {
+				if (p->uni =3D=3D code && p->name[0])
+					return p->name;
+			}
+		}
+	}
+
 	return NULL;
 }
=20
 /* Functions for loadkeys. */
=20
-int unicode_used =3D 0;
-
 int
 ksymtocode(const char *s) {
 	unsigned int i;
 	int j, jmax;
 	int keycode;
 	sym *p;
+	int save_prefer_unicode;
=20
 	if (!strncmp(s, "Meta_", 5)) {
+		save_prefer_unicode =3D prefer_unicode;
 		keycode =3D ksymtocode(s+5);
+		prefer_unicode =3D save_prefer_unicode;
 		if (KTYP(keycode) =3D=3D KT_LATIN)
 			return K(KT_META, KVAL(keycode));
=20
@@ -1767,10 +1790,8 @@ ksymtocode(const char *s) {
 		for (i =3D 0; i < sizeof(charsets)/sizeof(charsets[0]); i++) {
 			p =3D charsets[i].charnames;
 			for (j =3D charsets[i].start; j < 256; j++, p++)
-				if (!strcmp(s,p->name)) {
-					unicode_used =3D 1;
-					return (p->uni ^ 0xf000); /* %%% */
-				}
+				if (!strcmp(s,p->name))
+					return (p->uni ^ 0xf000);
 		}
 	} else /* if (!chosen_charset) */ {
 		/* note: some keymaps use latin1 but with euro,
@@ -1821,38 +1842,33 @@ ksymtocode(const char *s) {
 }
=20
 int
-unicodetocode(int code) {
-	const char *s;
-
-	s =3D unicodetoksym(code);
-	if (s)
-		return ksymtocode(s);
-	else {
-		unicode_used =3D 1;
-		return (code ^ 0xf000); /* %%% */
-	}
+convert_code(int code)
+{
+	const char *ksym;
+
+	if (KTYP(code) =3D=3D KT_META)
+		return code;
+	else if (prefer_unicode =3D=3D (code >=3D 0x1000))
+		return code;		/* no conversion necessary */
+
+	/* depending on prefer_unicode, this will give us either an 8-bit
+	 * K(KTYP, KVAL) or a Unicode keysym xor 0xf000 */
+	ksym =3D codetoksym(code);
+	if (ksym)
+		return ksymtocode(ksym);
+	else
+		return code;
 }
=20
 int
 add_capslock(int code)
 {
-	char buf[7];
-	const char *p;
-
-	if (KTYP(code) =3D=3D KT_LATIN)
+	if (KTYP(code) =3D=3D KT_LATIN && (!prefer_unicode || code < 0x80))
 		return K(KT_LETTER, KVAL(code));
-	if ((unsigned) KTYP(code) >=3D syms_size) {
-		if ((p =3D unicodetoksym(code ^ 0xf000)) =3D=3D NULL) {
-			sprintf(buf, "U+%04x", code ^ 0xf000);
-			p =3D buf;
-		}
-	} else {
-		sprintf(buf, "0x%04x", code);
-		p =3D buf;
-	}
-#if 0
-	/* silence the common usage  dumpkeys | loadkeys -u  */
-	fprintf(stderr, _("plus before %s ignored\n"), p);
-#endif
-	return code;
+	else if ((code ^ 0xf000) < 0x100)
+		/* Unicode Latin-1 Supplement */
+		/* a bit dirty to use KT_LETTER here, but it should work */
+		return K(KT_LETTER, code ^ 0xf000);
+	else
+		return convert_code(code);
 }
diff --git a/src/ksyms.h b/src/ksyms.h
index 74cff92..b3c3d0c 100644
--- a/src/ksyms.h
+++ b/src/ksyms.h
@@ -26,10 +26,10 @@ extern const unsigned int syn_size;
 #define CODE_FOR_UNKNOWN_KSYM (-1)
=20
 extern int set_charset(const char *name);
-extern const char *unicodetoksym(int code);
+extern const char *codetoksym(int code);
 extern void list_charsets(FILE *f);
 extern int ksymtocode(const char *s);
-extern int unicodetocode(int code);
+extern int convert_code(int code);
 extern int add_capslock(int code);
=20
 #endif
diff --git a/src/loadkeys.y b/src/loadkeys.y
index 9ff4759..13faf42 100644
--- a/src/loadkeys.y
+++ b/src/loadkeys.y
@@ -63,7 +63,7 @@ static void killkey(int index, int table);
 static void compose(int diacr, int base, int res);
 static void do_constant(void);
 static void do_constant_key (int, u_short);
-static void loadkeys(char *console, int *warned);
+static void loadkeys(char *console);
 static void mktable(void);
 static void bkeymap(void);
 static void strings_as_usual(void);
@@ -73,10 +73,10 @@ static void strings_as_usual(void);
 static void compose_as_usual(char *charset);
 static void lkfatal0(const char *, int);
 extern int set_charset(const char *charset);
+extern int prefer_unicode;
 extern char *xstrdup(char *);
 int key_buf[MAX_NR_KEYMAPS];
 int mod;
-extern int unicode_used;
 int private_error_ct =3D 0;
=20
 extern int rvalct;
@@ -240,11 +240,13 @@ rvalue1		: rvalue
 			}
 		;
 rvalue		: NUMBER
-			{$$=3D$1;}
-		| UNUMBER
-			{$$=3D($1 ^ 0xf000); unicode_used=3D1;}
+			{$$=3Dconvert_code($1);}
                 | PLUS NUMBER
                         {$$=3Dadd_capslock($2);}
+		| UNUMBER
+			{$$=3Dconvert_code($1^0xf000);}
+		| PLUS UNUMBER
+			{$$=3Dadd_capslock($2^0xf000);}
 		| LITERAL
 			{$$=3D$1;}
                 | PLUS LITERAL
@@ -302,8 +304,9 @@ main(int argc, char *argv[]) {
 		{ NULL, 0, NULL, 0 }
 	};
 	int c;
+	int fd;
+	int mode;
 	char *console =3D NULL;
-        int warned =3D 0;
=20
 	set_progname(argv[0]);
=20
@@ -333,7 +336,7 @@ main(int argc, char *argv[]) {
 				opts =3D 1;
 				break;
 			case 'u':
-				set_charset("unicode");
+				prefer_unicode =3D 1;
 				break;
 			case 'q':
 				quiet =3D 1;
@@ -349,8 +352,20 @@ main(int argc, char *argv[]) {
 		}
 	}
=20
+	if (!optm && !prefer_unicode) {
+		/* no -u option: auto-enable it if console is in Unicode mode */
+		fd =3D getfd(NULL);
+		if (ioctl(fd, KDGKBMODE, &mode)) {
+			perror("KDGKBMODE");
+			fprintf(stderr, _("loadkeys: error reading keyboard mode\n"));
+			exit(1);
+		}
+		if (mode =3D=3D K_UNICODE)
+			prefer_unicode =3D 1;
+		close(fd);
+	}
+
 	args =3D argv + optind - 1;
-	unicode_used =3D 0;
 	yywrap();	/* set up the first input file, if any */
 	if (yyparse() || private_error_ct) {
 		fprintf(stderr, _("syntax error in map file\n"));
@@ -375,14 +390,14 @@ main(int argc, char *argv[]) {
 		char ch =3D *e;
 		*e =3D '\0';
 		if (verbose) printf("%s\n", s);
-	        loadkeys(s, &warned);
+	        loadkeys(s);
 		*e =3D ch;
 		s =3D e;
 	      }
 	    free(buf);
 	  }
 	else
-	  loadkeys(NULL, &warned);
+	  loadkeys(NULL);
 	exit(0);
 }
=20
@@ -811,20 +826,10 @@ compose(int diacr, int base, int res) {
 }
=20
 static int
-defkeys(int fd, char *cons, int *warned) {
+defkeys(int fd) {
 	struct kbentry ke;
 	int ct =3D 0;
 	int i,j,fail;
-	int oldm;
-
-	if (unicode_used) {
-	     /* Switch keyboard mode for a moment -
-		do not complain about errors.
-		Do not attempt a reset if the change failed. */
-	     if (ioctl(fd, KDGKBMODE, &oldm)
-	        || (oldm !=3D K_UNICODE && ioctl(fd, KDSKBMODE, K_UNICODE)))
-		  oldm =3D K_UNICODE;
-	}
=20
 	for(i=3D0; i<MAX_NR_KEYMAPS; i++) {
 	    if (key_map[i]) {
@@ -891,27 +896,6 @@ defkeys(int fd, char *cons, int *warned) {
 	    }
 	}
=20
-	if(unicode_used && oldm !=3D K_UNICODE) {
-	     if (ioctl(fd, KDSKBMODE, oldm)) {
-		  fprintf(stderr, _("%s: failed to restore keyboard mode\n"),
-			  progname);
-	     }
-
-	     if (!warned++)
-	       {
-		     int kd_mode =3D -1;
-		     if (ioctl(fd, KDGETMODE, &kd_mode) || (kd_mode !=3D KD_GRAPHICS))
-		       {
-			 /*
-			  * It is okay for the graphics console to have a non-unicode mode.
-			  * only talk about other consoles
-			  */
-			 fprintf(stderr, _("%s: warning: this map uses Unicode symbols, %s mode=
=3D%d\n"
-				     "    (perhaps you want to do `kbd_mode -u'?)\n"),
-			     progname, cons ? cons : "NULL", kd_mode);
-		       }
-	       }
-	}
 	return ct;
 }
=20
@@ -1044,12 +1028,12 @@ do_constant (void) {
 }
=20
 static void
-loadkeys (char *console, int *warned) {
+loadkeys (char *console) {
         int fd;
         int keyct, funcct, diacct =3D 0;
=20
 	fd =3D getfd(console);
-	keyct =3D defkeys(fd, console, warned);
+	keyct =3D defkeys(fd);
 	funcct =3D deffuncs(fd);
 	if (verbose) {
 	        printf(_("\nChanged %d %s and %d %s.\n"),
--=20
1.6.2.1


--=20
Michael Schutte <michi@uiae.at>

--Kj7319i9nmIyA2yE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQEcBAEBAgAGBQJJ5MvHAAoJEPPkEi8djCYaeXEH/1ja7ciJVV7I/ED3MkC6Ujmh
Dm2HnZXMRSn99XFWSalFuWMT+cDikScnc40Z4r7CLygD6+8C1RepTz5wJ4lEQF3o
Am0PAyF/k9cc85m3kvVZnNmtH3QuXCsVVFj8cO+XuY243hIywOHZs7vSap+BCa0P
EXXuuvlf3HBckaQVvejIa22UN5tWJrbpdrbcCDME8gIOuW33MEfBp5z1eaBT+DpW
RqJlZzgWqeuiX+DpN8l8LMiTL4NBwptJfgZNItB7EN8ShrruA5YDzC/ZqLPZLO6N
T7GI96tQMzJLDsZtVGBxG0mAIdCEXbQMaxS5jDs67tOm+JggNGMaLZOHk7ySGP0=
=be/+
-----END PGP SIGNATURE-----

--Kj7319i9nmIyA2yE--

