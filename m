Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741ABC8EB
	for <kbd@lists.linux.dev>; Tue, 23 Jun 2026 22:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.147
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782254942; cv=none; b=KNZeFdhUgbul0eX8zHqHkPhuiC017r/T7ZFVUFLO3Q/ShbnbuW5hzXoFZIQ169jOF6sm1AGIpTObwoJ5N15Nc0umtNXxHEI/5ZldPOdNB9JzDnAFBnueA0eqBgUQKJn31HdAFHzLhJU0BsnNvMWoPIIAYcOvH+GXP3MQkttwpr8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782254942; c=relaxed/simple;
	bh=yG4ihhUuXwhws8qP3Ja7QIjAr03ZbBFBgsxLvCZLcPs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=rFOjouIfVxuHq0KiZRyaYpbh4mCIlapA/Ea10+zVylZ7quBaYh4aZRIGYRspq7oWD2o+AmQg9Pip0+MBMa45SOKo8dJ7rr9lKzbkgCIHp4+siG5Qr3kUgDNK3ZrP1SCIBW8WOBpVuD92ty+21EvCAsnSWGLPY9rmrBUkGGkv2iA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=TN1qNoNM; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=g3doGhbp; arc=none smtp.client-ip=103.168.172.147
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="TN1qNoNM";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="g3doGhbp"
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id C661AEC0330;
	Tue, 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Tue, 23 Jun 2026 18:48:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1782254939; x=
	1782341339; bh=MOi8T6mC6UbRODwrQmQ3OGzJalaiqFlYBpxBdXwY0eY=; b=T
	N1qNoNM3lyatfiurGV2KC4VWKUY68v4EG5YmO58fTNLTu93P5aRkLLlQxn3XcCVZ
	p/NBDv5VnD5Lvk4nV3jvKwkWX/ItjlxmCm40nFp/DriLeqYyU6XBU1DTwu3QRxcC
	f7MeNh0igiUFltoAlTB3Uagcin9Pko2HH5NsDg2hPZvrWxPihc7A73kMUF0P+hP9
	Z0tszBQ4xAwW+svW506dmEwvoYTUD+ZqJIEIZU+jA3PxFuNMqFGL0R8oqcpMQtIo
	MxW2E4nRHJl/ojiix4GmIA7Od/Dk00QIT6PPjUC8k1mT+QJe7cu4QoFX1ip1ixuG
	TcFTB0t5h0J9aiXQnui8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1782254939; x=1782341339; bh=M
	Oi8T6mC6UbRODwrQmQ3OGzJalaiqFlYBpxBdXwY0eY=; b=g3doGhbpgYHXp8Lff
	f1cGMq54Slicfso4exvlD01+Yq9XUTcmPx6wehj8X5H5flsgjyWWHhM3CUnwYtpo
	8W8ZVJ7YnhODlFyzJvIeFpL6LUqJWFn6fURWacvwI3vI0qZxIkeut1IP5IP1cKWY
	uxxm/aVoXrj/ISin0VLwedfuhRDbgVk4VkCGLmwbMIcAlzzqfB3HzfbqZmRId/UZ
	IqN+2cWBn61wW1ZtiYah/p91BuY4+GdYffOjKbqThcOfzSVXIt8ULtdQ3sKbR6Hx
	HI9XKhtfImNgFaOrs6zNsAaWlWPsWdKk7TUvfqjL6gqv5juukTBchNEkGMlHu3iE
	CFW+g==
X-ME-Sender: <xms:Ww07ahOVjYn_5pseX0X298nXI8Fhbh2lReGhGbVYqFkZDrHoOJi6Yw>
    <xme:Ww07ap8qT4VKPrTx_UeSYIypYu9g-KqjWaEh8uQHxv_pDHCUnHzptLSelCixOgBdF
    rH-2Y6tYoslriOlim9X919pDFnOJdZO30XnioUT3ig80ShU89Y2vg>
X-ME-Received: <xmr:Ww07at713EMh_CeClhXirYrCznmdPLWVHuymFVdK_IORAPTaItLurFbAvtj0teQ55K1A0ZnWJkPqaxfw_Wqoe2CM_r555nSaBz9W6xAiQlWwb6g>
X-ME-Proxy-Cause: dmFkZTGYowW2cIHg3NdS7lORcYOXTSJYHYaJ7yS299xL6qVUaBFgu4VxZkfS6GuonzaKs2
    W1KdmYabTt2gXuGS4w25qWcXT7bby7qwYVH/ds2WcX45aqDrXmw6uPD0GQvO11HEZgj4ZY
    Px16BxGPwcprTTQdC0o9aFDhfZWf+dG57+RHFjvnAWxMs0kXxgR3ePc0CjXqNM7Apz07i4
    8EnSjIJGZAlaow1o0IUnuvDbtQVeKe0XZ8H3PsYkjlu0483to2Og8pdA5CJwW/61s/ieTl
    KLtXzLXoHOqs+yJji1yNQ1ph+1uwWyCijF+nmmwH6UlVyd+c0HlZfX2zbLKcXYIBeEuLlQ
    mfymq8un4Qt8LGXGa18Z3wX7wo4ZlHAN+PbqjRU8D+cSnRvtGG+nMClwmsko0axfDSYhqy
    kR5RXd/H00Pnfw0NKo0KlknfDMewVn54zfpekQmy1gwdVOlnFbwCDIScQU0MxbYf35wglb
    OlADHRQQHX4Un6RejkdTET2QucFrhTSn3CUZaxctqY/x5NgMYXF/g9aWmE5HbiHb3DtHXK
    FFy+4A6ixjRq5C/AMC91WS5/wFLlzKrpyTIeDwNOGNKgbn//q0pKpfi50ZSzx7FjsHBDGp
    cs/5xd9esgwbJV2OHwi/EFY8s4VHX2fC46jSJW27rA9N9UYsb5o0QXQjVwhw
X-ME-Proxy: <xmx:Ww07ao1sfL7aeWtmXiav2hrNFYVnAbOzgVCZ_cgNUqtmDsT2NwiSEg>
    <xmx:Ww07asBjQyYri0t6Ni9FnRoZwZ82glcoSipWANw7pKWvv1voXJf0MQ>
    <xmx:Ww07ai3k5-hUEVtIEvsyHakwLp5-B5UpbN66BUbpZo_wyn6_CIq9dQ>
    <xmx:Ww07autHzbwc81KBfJ2mhegLcv9pnmg4kSRuvDPpkuKOPOn0bxm7nw>
    <xmx:Ww07aj9p1Eqai222u5d5VouBNkaX-HEnW0Ohn-FprGslSK0VciGcxjnL>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id EA619169AD71;
	Tue, 23 Jun 2026 18:48:58 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH v2 2/3] Add kbd-terminfo-fixup script and systemd service
Date: Tue, 23 Jun 2026 18:48:57 -0400
Message-ID: <20260623224858.3249421-3-nico@fluxnic.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260623224858.3249421-1-nico@fluxnic.net>
References: <20260623224858.3249421-1-nico@fluxnic.net>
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

