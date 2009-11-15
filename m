Return-Path: <michi@uiae.at>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.5
Date: Sun, 15 Nov 2009 16:34:16 +0100
From: Michael Schutte <michi@uiae.at>
To: kbd@lists.altlinux.org
Message-ID: <20091115153416.GA7780@graeme>
Mail-Followup-To: kbd@lists.altlinux.org
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="2fHTh5uZTiUOsy+g"
Content-Disposition: inline
Jabber-ID: michi@uiae.at
User-Agent: Mutt/1.5.17 (2007-11-01)
Subject: [kbd] [PATCH] loadkeys -u: Switch to Unicode mode, if necessary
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
X-List-Received-Date: Sun, 15 Nov 2009 15:34:40 -0000


--2fHTh5uZTiUOsy+g
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Make defkeys() KDSKBMODE to K_UNICODE before it starts to do KDSKBENT
ioctls.  Switch back to the preceding keyboard mode after defining keys.

This change is introduced for compatibility reasons, see
<http://bugs.gentoo.org/289265>.  As a minor difference, the warning
message telling users to run =E2=80=9Ckbd_mode -u=E2=80=9D is printed whene=
ver =E2=80=9Cloadkeys
-u=E2=80=9D is used, not only when actual Unicode keysyms are loaded.

Signed-off-by: Michael Schutte <michi@uiae.at>
---
 man/man1/loadkeys.1.in |   16 ++++++++++++-
 src/loadkeys.y         |   54 ++++++++++++++++++++++++++++++++++++--------=
---
 2 files changed, 55 insertions(+), 15 deletions(-)

diff --git a/man/man1/loadkeys.1.in b/man/man1/loadkeys.1.in
index 7e168e4..e39eb76 100644
--- a/man/man1/loadkeys.1.in
+++ b/man/man1/loadkeys.1.in
@@ -160,9 +160,21 @@ The
 .I -u
 (or
 .IR --unicode )
-switch tells
+switch forces
 .B loadkeys
-to bypass the check and assume that the console is in Unicode mode.
+to convert all keymaps to Unicode.  If the keyboard is in a
+non-Unicode mode, such as XLATE,
+.B loadkeys
+will change it to Unicode for the time of its execution.  A
+warning message will be printed in this case.
+.LP
+It is recommended to run
+.BR kbd_mode (1)
+before
+.B loadkeys
+instead of using the
+.I -u
+option.
 .SH "OTHER OPTIONS"
 .TP
 .B \-h \-\-help
diff --git a/src/loadkeys.y b/src/loadkeys.y
index 6beba09..03654ac 100644
--- a/src/loadkeys.y
+++ b/src/loadkeys.y
@@ -68,7 +68,7 @@ static void killkey(int index, int table);
 static void compose(int diacr, int base, int res);
 static void do_constant(void);
 static void do_constant_key (int, u_short);
-static void loadkeys(char *console);
+static void loadkeys(char *console, int kbd_mode);
 static void mktable(void);
 static void bkeymap(void);
 static void strings_as_usual(void);
@@ -293,6 +293,7 @@ int optb =3D 0;
 int optd =3D 0;
 int optm =3D 0;
 int opts =3D 0;
+int optu =3D 0;
 int verbose =3D 0;
 int quiet =3D 0;
 int nocompose =3D 0;
@@ -316,7 +317,8 @@ main(int argc, char *argv[]) {
 	};
 	int c;
 	int fd;
-	int mode;
+	int kbd_mode;
+	int kd_mode;
 	char *console =3D NULL;
=20
 	set_progname(argv[0]);
@@ -348,7 +350,7 @@ main(int argc, char *argv[]) {
 				opts =3D 1;
 				break;
 			case 'u':
-				prefer_unicode =3D 1;
+				optu =3D 1;
 				break;
 			case 'q':
 				quiet =3D 1;
@@ -364,16 +366,26 @@ main(int argc, char *argv[]) {
 		}
 	}
=20
-	if (!optm && !prefer_unicode) {
-		/* no -u option: auto-enable it if console is in Unicode mode */
+	prefer_unicode =3D optu;
+	if (!optm) {
+		/* check whether the keyboard is in Unicode mode */
 		fd =3D getfd(NULL);
-		if (ioctl(fd, KDGKBMODE, &mode)) {
+		if (ioctl(fd, KDGKBMODE, &kbd_mode)) {
 			perror("KDGKBMODE");
-			fprintf(stderr, _("loadkeys: error reading keyboard mode\n"));
+			fprintf(stderr, _("%s: error reading keyboard mode\n"), progname);
 			exit(1);
 		}
-		if (mode =3D=3D K_UNICODE)
+
+		if (kbd_mode =3D=3D K_UNICODE) {
 			prefer_unicode =3D 1;
+			/* reset -u option if keyboard is in K_UNICODE anyway */
+			optu =3D 0;
+		}
+		else if (optu && (ioctl(fd, KDGETMODE, &kd_mode) || (kd_mode !=3D KD_GRA=
PHICS)))
+			fprintf(stderr, _("%s: warning: loading Unicode keymap on non-Unicode c=
onsole\n"
+					  "    (perhaps you want to do `kbd_mode -u'?)\n"),
+				progname);
+
 		close(fd);
 	}
=20
@@ -402,14 +414,14 @@ main(int argc, char *argv[]) {
 		char ch =3D *e;
 		*e =3D '\0';
 		if (verbose) printf("%s\n", s);
-	        loadkeys(s);
+	        loadkeys(s, kbd_mode);
 		*e =3D ch;
 		s =3D e;
 	      }
 	    free(buf);
 	  }
 	else
-	  loadkeys(NULL);
+	  loadkeys(NULL, kbd_mode);
 	exit(0);
 }
=20
@@ -847,11 +859,20 @@ compose(int diacr, int base, int res) {
 }
=20
 static int
-defkeys(int fd) {
+defkeys(int fd, int kbd_mode) {
 	struct kbentry ke;
 	int ct =3D 0;
 	int i,j,fail;
=20
+	if (optu) {
+		/* temporarily switch to K_UNICODE while defining keys */
+		if (ioctl(fd, KDSKBMODE, K_UNICODE)) {
+			perror("KDSKBMODE");
+			fprintf(stderr, _("%s: could not switch to Unicode mode\n"), progname);
+			exit(1);
+		}
+	}
+
 	for(i=3D0; i<MAX_NR_KEYMAPS; i++) {
 	    if (key_map[i]) {
 		for(j=3D0; j<NR_KEYS; j++) {
@@ -917,6 +938,13 @@ defkeys(int fd) {
 	    }
 	}
=20
+	if (optu && ioctl(fd, KDSKBMODE, kbd_mode)) {
+		perror("KDSKBMODE");
+		fprintf(stderr, _("%s: could not return to original keyboard mode\n"),
+			progname);
+		exit(1);
+	}
+
 	return ct;
 }
=20
@@ -1074,12 +1102,12 @@ do_constant (void) {
 }
=20
 static void
-loadkeys (char *console) {
+loadkeys (char *console, int kbd_mode) {
         int fd;
         int keyct, funcct, diacct =3D 0;
=20
 	fd =3D getfd(console);
-	keyct =3D defkeys(fd);
+	keyct =3D defkeys(fd, kbd_mode);
 	funcct =3D deffuncs(fd);
 	if (verbose) {
 	        printf(_("\nChanged %d %s and %d %s.\n"),
--=20
1.6.5

--2fHTh5uZTiUOsy+g
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQEcBAEBCAAGBQJLAB9vAAoJEPPkEi8djCYa+usH/0uKy8xloIKLMiOcvby7Gvs0
Q9POeAvUFBgZJF8PPhEifzi+FXr8S97zNioZJnNupCzCU58zHSujHzBjF+tbtqaM
q+07gP3/nX8YlH+WkMbSdv9XSbIlFfqgVLnZrQbzqv/YgOhjVpv810kPx/rJiLN5
CoF4JecGBEQ2L8DJH5z/WxCYsQSDYrFfVdXybfQO8lRZZUSueU1+kmQROdt/BTCm
k4jA5HLCpXAe1lx33R1fz+jttUIQrqkBkObWnYFUGiWfXS7uTRiFtnN2/2b5v1RK
3/SWj77Ynt76FtxBgouiIkKAvqTBMjfk6swsfLQtRMHQNDoshJa/Ki+ixzlMHQk=
=TzZJ
-----END PGP SIGNATURE-----

--2fHTh5uZTiUOsy+g--

