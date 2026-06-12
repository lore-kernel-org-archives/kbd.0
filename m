Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4614328E0
	for <kbd@lists.linux.dev>; Fri, 12 Jun 2026 01:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.156
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1781228941; cv=none; b=h3SKrkPIu7h7pCfx2NvvR4Wq+Zjj0BioyMUf/r0A63Kbix76eTYDfEQvj80yeLhGFGPrrjU3RVpsFtdyKX5TKgXYIlnoj6ay4kykofUm3Z+TUiK76FF5sXEsjvaRyHWGGsYgkV0vb1mZ/iwaD2tx7VAlQO84bxrs2HH21gDAm2E=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1781228941; c=relaxed/simple;
	bh=yG4ihhUuXwhws8qP3Ja7QIjAr03ZbBFBgsxLvCZLcPs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aC/r1PbAhbv4zWnWDVh14YqcLw8vmUzPfZyL6A2qrwgmUHCKCqoIrylsTC6qt38KSphGKS9KDB7ztaZ0hS9JesgDA5a+pit/QbRQV2pcLmycKPJ/hOCmtlnJUMuTcIwhj4KFpnZUP54MnmDJH53IQ3beIZHv6uKp31yZTNmWhGM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=S+c/LGI1; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=EsEdnK1/; arc=none smtp.client-ip=103.168.172.156
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="S+c/LGI1";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="EsEdnK1/"
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 83F0E14000ED;
	Thu, 11 Jun 2026 21:48:58 -0400 (EDT)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Thu, 11 Jun 2026 21:48:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1781228938; x=
	1781315338; bh=MOi8T6mC6UbRODwrQmQ3OGzJalaiqFlYBpxBdXwY0eY=; b=S
	+c/LGI1NQ7Xi011F2dh+BIBsmqiFt1jp8U1+xigxakThzigpYgbmBGnyB0978h6Y
	oPvhZcP6LiK9MSEKsHdxLnoSz65lQpMiwJXBicW68p0GyCUtDPgWGmub+6Xkz1+G
	XSK8xDJWrzMqUt51t0XPpNsFyfigVus2bwZ2z7fVLFEbYCCG/MK83x81QXKrMGHp
	59ce1zmIYLzCydpRud78OsQRhh7mWGZqyKH7LmV5oESPViERX1RQj/BCd2hN31U7
	aGYboGrcdLAiOVa2G5dh18/NtcYsUi/TPYbWQC4jEBsLlPqV4J9rdXRGP89VyoxX
	hREJ5v1b8veivfR1joLRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1781228938; x=1781315338; bh=M
	Oi8T6mC6UbRODwrQmQ3OGzJalaiqFlYBpxBdXwY0eY=; b=EsEdnK1/qfMVZ4zPg
	PfLiRfCzvgcRnHhJbGMZGqwK83Hr3MuEDbXraY4Kq6/ywBERvG3o/+0NGsEhtxZC
	UESAKqhlq6eydHnITwjAQ8rjdoSh8T8T6RTcSF1ZfFT/SSI9E7UDh3kwPoJd+Y+1
	R+voaZYzzQV0NkFtKM3TwQgj6YtoRgKsxIjiagwTs7aBoKqGDE938EdIGyuf8AVb
	yFCuyhZ8hjUwQPNiioauR/HB8qxzEuSOHK4nGd76gdXZhBi1iE/+4vavHUJcfmBo
	o45ZBXZQ/f8cyP34fyKHk1/Bt3KI9JTOJ2r9q6KKcBa6GR9fCO4kQ10JNjpa002g
	A3DKA==
X-ME-Sender: <xms:imUrar29n7_NloqjotYZxqSnLYUWPQnhWUjtLZkmT2eAM5mXLphmpg>
    <xme:imUragE3S8Sr4W2uk7FXgTUafaAI4GOT4jbfVE3Fgp1yKH27fWvYjSMlIjezBphR6
    KcSUs4EHgnNthhH84eUTjeJr-AJ24JMJVcvnIjehASU9faZt1JXo75V>
X-ME-Received: <xmr:imUraphHpu4uicI5HS0oOXds1hXgo2BF2emsE-Jz5wUX-U70gJfkXM0yHMxt-BbiT-P3fOQHmgZLJ2nvcRcY5Wx_lPNI42nf3wpVtjdaseUTW60>
X-ME-Proxy-Cause: dmFkZTFJ54DecPHUsF9vu92k6PvSYQri9kTnPWAvpgva7TDoQvc3cAChSZ/9qmX4CE/w+f
    NhGpxzRLMLG6nVfq4tvzqiCSprE8Glz02TNaipxl2p6psyXzNysjJmnb1CE5Uau7xHaTCN
    LPbalPneYT5hTZgw0C+uIeed7vpVtk/WG/qz7zXxDG/PeGre+XOdjbiW6M5y70JX4sfRLv
    TY511DOap3t0MrnsYy4wc/y7010ygagC9pDvKfVjfyAv905AJW32iqYpKmFjm4N48pQSYY
    uwSa+qH3dwy7iR3cAcToEKC3c1FenXHCDJcFPZ8GeEXum3MAefx3enctX0Qu2ALMwBWwdM
    +tcMM754iPo0U8Rfo0CQIuBOJWoIlfvBJ0bg2Do5VWiWCMxZfDlOwu1Cr12g2EGUrUcU4y
    7NPAyM703PiPrdYS3Ahe5tI5pEmzTovPExxAbrSGcEL1A8pcGPynFIMGHHQftKU703Gwht
    Qb6ocaMbqnjXoGADViQsKs8crJCyhWYbX123IVWF6athzkzpWEOLMVlzmcqzqhxw+SsCg3
    pxp5es9wnEMLOfZeEHz1URQFpUV7PYS1dC2XC8CNjWKXeu+rNDeUZ1HdE3lv6M2DYB2zkE
    dgRhVkq5JXF1RPBzuNnaVpJwtfKz2dqmItFwWASPlPNjX8i/epqvSMKsQWzA
X-ME-Proxy: <xmx:imUrar9UGfkwrS6ICzIn-BRndn8CrpfnaBIxZ7xM-jxvTNvu4iIZlg>
    <xmx:imUragotx31BJUl2mkmltfYZCvg95nWFqGDcHtB0XKB8kv-FqMC28w>
    <xmx:imUraq8UFU8ZMAAJh7sIb2r9wqN6yWfXDeVpG_zlEyZ7be1L6y23yA>
    <xmx:imUrakW7d0sTMF0ntn5XKyY_NNugtWT22ewPEtn8jlP1NJGNv001ew>
    <xmx:imUrauWLj6fd_HkaX7qdRmO9WvGlPum8_DSIHIwzf6jpSCndJl8BSFTf>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 11 Jun 2026 21:48:58 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id B95CB167E1CE;
	Thu, 11 Jun 2026 21:48:57 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH 2/3] Add kbd-terminfo-fixup script and systemd service
Date: Thu, 11 Jun 2026 21:48:56 -0400
Message-ID: <20260612014857.1668427-3-nico@fluxnic.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260612014857.1668427-1-nico@fluxnic.net>
References: <20260612014857.1668427-1-nico@fluxnic.net>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This script handles two terminfo mismatches with the linux terminal:

1. The Linux console has a long-standing discrepancy where F1-F5 use
   non-standard sequences (\e[[A through \e[[E) while F6 and above use
   standard CSI sequences (\e[17~ etc.). The new Csi_F1 through Csi_F5
   keysyms (Linux kernel 7.1 and later) fix this by making F1-F5 use
   CSI sequences as well (\e[11~ through \e[15~). However, the terminfo
   entry for "linux" still expects the old sequences, causing
   applications to not recognize F1-F5.

2. The Backtab keysym produces the standard backtab sequence \e[Z,
   but the linux terminfo entry expects \e^I (ESC + Tab).

Some applications may recognize these sequences regardless of terminfo,
but not all do. The kbd-terminfo-fixup script ensures consistent
behavior across all terminfo-aware applications by detecting Csi_F*
and Backtab keysyms in the current keymap (via dumpkeys) and installing
an updated "linux" terminfo entry in /etc/terminfo/.

The override is always rebuilt from the distribution's pristine
terminfo entry (looked up in /usr/share/terminfo, /lib/terminfo or
/usr/lib/terminfo) rather than from the active search path, so the
script never feeds on its own output and fixups that are no longer
needed are automatically dropped when the keymap changes. Rewrites
are skipped when the installed override is already up to date.

The generated entry is tagged with a "(kbd-terminfo-fixup)" marker in
its terminfo description field. An /etc/terminfo/l/linux file without
that marker is treated as the administrator's own and is never
overwritten or removed.

A systemd service unit is provided to run this automatically at boot,
after systemd-vconsole-setup.service loads the keymap. The service is
only installed when systemd is detected. The unit file is generated
at make time so that the libexec path is fully expanded.

Configure options:
  --with-systemdsystemunitdir=DIR  Set systemd unit directory
                                   (auto-detected via pkg-config)

Signed-off-by: Nicolas Pitre <nico@fluxnic.net>
---
 .gitignore                            |   1 +
 Makefile.am                           |  16 ++
 configure.ac                          |  18 +++
 contrib/kbd-terminfo-fixup            | 222 ++++++++++++++++++++++++++
 contrib/kbd-terminfo-fixup.service.in |  13 ++
 5 files changed, 270 insertions(+)
 create mode 100755 contrib/kbd-terminfo-fixup
 create mode 100644 contrib/kbd-terminfo-fixup.service.in

diff --git a/.gitignore b/.gitignore
index 539fe88..4f4913f 100644
--- a/.gitignore
+++ b/.gitignore
@@ -105,3 +105,4 @@ tests/libkbdfile/libkbdfile-test[0-9][0-9]
 tests/libkeymap/libkeymap-test[0-9][0-9]
 tests/libkfont/libkfont-test[0-9][0-9]
 tests/testsuite
+contrib/kbd-terminfo-fixup.service
diff --git a/Makefile.am b/Makefile.am
index f722e97..9eafcae 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -33,6 +33,22 @@ EXTRA_DIST = \
 	CREDITS \
 	contrib docs
 
+pkglibexec_SCRIPTS = contrib/kbd-terminfo-fixup
+
+if HAVE_SYSTEMD
+systemdsystemunit_DATA = contrib/kbd-terminfo-fixup.service
+endif
+
+# Substitute directory variables at make time so they are fully
+# expanded (configure would leave ${exec_prefix} unexpanded).
+contrib/kbd-terminfo-fixup.service: contrib/kbd-terminfo-fixup.service.in Makefile
+	$(AM_V_GEN)$(MKDIR_P) contrib && \
+	$(SED) -e 's|@libexecdir[@]|$(libexecdir)|g' \
+	       -e 's|@PACKAGE[@]|$(PACKAGE)|g' \
+	       $(srcdir)/contrib/kbd-terminfo-fixup.service.in > $@
+
+CLEANFILES = contrib/kbd-terminfo-fixup.service
+
 SUBDIRS = src data po docs
 if BUILD_TESTS
 SUBDIRS += tests
diff --git a/configure.ac b/configure.ac
index ffd67fe..a3f30ec 100644
--- a/configure.ac
+++ b/configure.ac
@@ -368,6 +368,22 @@ AS_IF([test "x$USE_XKB" != xno],
 	[USE_XKB=no])
 AM_CONDITIONAL(USE_XKB, test "$USE_XKB" = "yes")
 
+AC_ARG_WITH([systemdsystemunitdir],
+	[AS_HELP_STRING([--with-systemdsystemunitdir=DIR],
+			[directory for systemd service files @<:@default=auto@:>@])],
+	[],
+	[with_systemdsystemunitdir=auto]
+)
+AS_IF([test "$with_systemdsystemunitdir" = "auto"], [
+	PKG_CHECK_VAR([systemdsystemunitdir], [systemd], [systemdsystemunitdir],
+		[with_systemdsystemunitdir="$systemdsystemunitdir"],
+		[with_systemdsystemunitdir=no])
+])
+AS_IF([test "$with_systemdsystemunitdir" != "no"], [
+	AC_SUBST([systemdsystemunitdir], [$with_systemdsystemunitdir])
+])
+AM_CONDITIONAL(HAVE_SYSTEMD, test "$with_systemdsystemunitdir" != "no")
+
 AC_MSG_NOTICE([generation of Makefiles...])
 
 # Remove -h (dereference) from am__tar
@@ -431,4 +447,6 @@ AC_MSG_RESULT([
 	standalone libkeymap:   ${BUILD_LIBKEYMAP}
 	standalone libkfont:    ${BUILD_LIBKFONT}
 	xkb support:            ${USE_XKB}
+
+	systemd unit dir:       ${with_systemdsystemunitdir}
 ])
diff --git a/contrib/kbd-terminfo-fixup b/contrib/kbd-terminfo-fixup
new file mode 100755
index 0000000..965460d
--- /dev/null
+++ b/contrib/kbd-terminfo-fixup
@@ -0,0 +1,222 @@
+#!/bin/sh
+# kbd-terminfo-fixup - Update terminfo when new kbd keysym bindings are used
+#
+# This script handles two terminfo mismatches:
+#
+# 1. The Linux console has a long-standing discrepancy where F1-F5 use
+#    non-standard sequences (\e[[A through \e[[E) while F6 and above use
+#    standard CSI sequences. The Csi_F1 through Csi_F5 keysyms fix this.
+#
+# 2. The Backtab keysym produces the standard \e[Z sequence, but the
+#    linux terminfo entry expects \e^I (ESC + Tab).
+#
+# This script detects when these keysyms are in use and installs a
+# modified "linux" terminfo entry in /etc/terminfo so applications can
+# correctly recognize them.
+#
+# The override is always rebuilt from the distribution's pristine entry
+# (never from the active search path, which may include a previous
+# override), so fixups that are no longer needed are automatically
+# dropped when the keymap changes. The generated entry is tagged with a
+# "(kbd-terminfo-fixup)" marker in its description; an existing
+# /etc/terminfo/l/linux without that marker is considered the
+# administrator's own and is never modified or removed.
+#
+# Some applications may recognize these sequences regardless of terminfo,
+# but not all do. This ensures consistent behavior across all
+# terminfo-aware applications.
+#
+# Usage: kbd-terminfo-fixup [--update | --remove | --check]
+#
+# Options:
+#   --update    Create/update terminfo if CSI keysyms detected (default)
+#   --remove    Remove system terminfo override
+#   --check     Check if CSI keysyms are in use (exit 0 if yes)
+
+set -e
+
+TERMINFO_DIR="${TERMINFO_DIR:-/etc/terminfo}"
+MARKER="kbd-terminfo-fixup"
+
+# Check which Csi_F1-F5 keysyms are in use
+# (-w prevents e.g. Csi_F11 from matching as Csi_F1)
+detect_csi_keys() {
+    dumpkeys 2>/dev/null | grep -woE 'Csi_F[1-5]' | sort -u
+}
+
+# Check if Backtab keysym is in use
+detect_backtab() {
+    if dumpkeys 2>/dev/null | grep -qw 'Backtab'; then
+        echo "Backtab"
+    fi
+}
+
+# The compiled entry stores the description string verbatim, so the
+# marker added by this script can be detected with a plain grep.
+override_is_ours() {
+    grep -q "(${MARKER})" "${TERMINFO_DIR}/l/linux" 2>/dev/null
+}
+
+# Print the distribution's pristine "linux" entry, one capability per
+# line, bypassing $TERMINFO_DIR so we never read back our own override.
+pristine_entry() {
+    for dir in /usr/share/terminfo /lib/terminfo /usr/lib/terminfo; do
+        if [ -e "$dir/l/linux" ]; then
+            TERMINFO="$dir" infocmp -1 -x linux 2>/dev/null || true
+            return 0
+        fi
+    done
+    # Unusual layout: fall back to the default search path
+    infocmp -1 -x linux 2>/dev/null || true
+}
+
+# Tag the entry description so we can recognize our own override later
+add_marker() {
+    sed "/^linux|/{/(${MARKER})/!s/,\$/ (${MARKER}),/;}"
+}
+
+do_check() {
+    csi_keys=$(detect_csi_keys)
+    backtab=$(detect_backtab)
+    if [ -n "$csi_keys" ] || [ -n "$backtab" ]; then
+        [ -n "$csi_keys" ] && echo "CSI function keys in use: $csi_keys"
+        [ -n "$backtab" ] && echo "Backtab keysym in use"
+        return 0
+    else
+        echo "No CSI function keys (F1-F5) or Backtab detected"
+        return 1
+    fi
+}
+
+do_update() {
+    target="${TERMINFO_DIR}/l/linux"
+
+    # Never touch an override file we did not create
+    if [ -f "$target" ] && ! override_is_ours; then
+        echo "$target was not created by this script; leaving it alone"
+        return 0
+    fi
+
+    csi_keys=$(detect_csi_keys)
+    backtab=$(detect_backtab)
+
+    if [ -z "$csi_keys" ] && [ -z "$backtab" ]; then
+        # No CSI keys or Backtab - remove override if present
+        do_remove quiet
+        return 0
+    fi
+
+    pristine=$(pristine_entry)
+    if [ -z "$pristine" ]; then
+        echo "Cannot read the 'linux' terminfo entry" >&2
+        return 1
+    fi
+
+    # Build the desired entry from the pristine one
+    sed_expr=""
+    for key in $csi_keys; do
+        fnum="${key#Csi_F}"
+        # Csi_Fn produces \E[1n~ for n in 1..5
+        sed_expr="${sed_expr}s/kf${fnum}=[^,]*/kf${fnum}=\\\\E[1${fnum}~/;"
+    done
+    if [ -n "$backtab" ]; then
+        sed_expr="${sed_expr}s/kcbt=[^,]*/kcbt=\\\\E[Z/;"
+    fi
+
+    desired=$(printf '%s\n' "$pristine" | sed "$sed_expr")
+
+    if [ "$desired" = "$pristine" ]; then
+        # The distribution entry already has the right sequences
+        do_remove quiet
+        echo "Terminfo already has correct sequences"
+        return 0
+    fi
+
+    desired=$(printf '%s\n' "$desired" | add_marker)
+
+    # Skip rewriting if our existing override is already up to date
+    if [ -f "$target" ]; then
+        current=$(TERMINFO="$TERMINFO_DIR" infocmp -1 -x linux 2>/dev/null | grep -v '^#' || true)
+        if [ "$(printf '%s\n' "$desired" | grep -v '^#' || true)" = "$current" ]; then
+            echo "Terminfo already up to date"
+            return 0
+        fi
+    fi
+
+    echo "Updating terminfo for:" $csi_keys $backtab
+
+    # Create terminfo directory if needed
+    mkdir -p "${TERMINFO_DIR}/l"
+
+    # Compile the modified terminfo
+    printf '%s\n' "$desired" | tic -x -o "$TERMINFO_DIR" -
+
+    echo "Terminfo updated in $target"
+}
+
+do_remove() {
+    quiet="${1:-}"
+    target="${TERMINFO_DIR}/l/linux"
+    if [ ! -f "$target" ]; then
+        [ "$quiet" = "quiet" ] || echo "No system terminfo override found"
+        return 0
+    fi
+    if ! override_is_ours; then
+        [ "$quiet" = "quiet" ] || echo "$target was not created by this script; leaving it alone"
+        return 0
+    fi
+    rm -f "$target"
+    [ "$quiet" = "quiet" ] || echo "Removed $target"
+    # Clean up the subdirectory if empty, but leave $TERMINFO_DIR
+    # itself alone: it usually belongs to the distribution
+    rmdir "${TERMINFO_DIR}/l" 2>/dev/null || true
+}
+
+show_usage() {
+    cat <<EOF
+Usage: kbd-terminfo-fixup [--update | --remove | --check]
+
+Update system terminfo when new kbd keysym bindings are used.
+
+Options:
+  --update    Create/update terminfo if new keysyms detected, or remove
+              the override if not (default)
+  --remove    Remove system terminfo override
+  --check     Check if new keysyms are in use
+
+This script handles two cases:
+
+1. The Linux console has a long-standing discrepancy where F1-F5 use
+   non-standard sequences (\e[[A through \e[[E) while F6 and above use
+   standard CSI sequences (\e[17~ etc.). The Csi_F1 through Csi_F5 keysyms
+   fix this by making F1-F5 use CSI sequences (\e[11~ through \e[15~).
+
+2. The Backtab keysym produces the standard backtab sequence \e[Z,
+   but the linux terminfo entry expects \e^I (ESC + Tab).
+
+This script detects when these keysyms are in use and installs a
+modified "linux" terminfo entry accordingly.
+
+Some applications may recognize these sequences regardless of terminfo,
+but not all do. This ensures consistent behavior across all
+terminfo-aware applications.
+
+The modified entry is rebuilt from the distribution's pristine terminfo
+entry, installed to /etc/terminfo/ (which takes precedence over the
+default system entry), and tagged with a "($MARKER)" marker
+in its description. An /etc/terminfo/l/linux file without that marker
+is treated as the administrator's own and is never touched.
+EOF
+}
+
+case "${1:---update}" in
+    --update)  do_update ;;
+    --remove)  do_remove ;;
+    --check)   do_check ;;
+    --help|-h) show_usage ;;
+    *)
+        echo "Unknown option: $1" >&2
+        show_usage >&2
+        exit 1
+        ;;
+esac
diff --git a/contrib/kbd-terminfo-fixup.service.in b/contrib/kbd-terminfo-fixup.service.in
new file mode 100644
index 0000000..df9591e
--- /dev/null
+++ b/contrib/kbd-terminfo-fixup.service.in
@@ -0,0 +1,13 @@
+[Unit]
+Description=Update terminfo for CSI function keys
+Documentation=man:keymaps(5)
+After=systemd-vconsole-setup.service
+ConditionPathExists=/dev/tty0
+
+[Service]
+Type=oneshot
+ExecStart=@libexecdir@/@PACKAGE@/kbd-terminfo-fixup --update
+RemainAfterExit=yes
+
+[Install]
+WantedBy=multi-user.target
-- 
2.54.0

