Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0EA3769E3
	for <kbd@lists.linux.dev>; Tue, 23 Jun 2026 22:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=103.168.172.147
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782254942; cv=none; b=uNTDpUmoDyRoUvSRfAas+7e0v5IuRSzkcZ9gnDq64dRmVSgWtS6BFd0QptjemOTQWYsHYMFwAaqIghBPz73frVhCnEMoHCZLzpi3j/CRC0GUOFSSoX0hV8q+nZLg5WMyWR13YHHLpUmYwINDuPtc1Ufab+N+wbx7/pFPQA/ycqA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782254942; c=relaxed/simple;
	bh=uioYYtYNrffMmBV8cQEJO/GnLCT5WQJ0B9Nyh+Awl5c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dnpHY9pI3Q1CY1FXZdxqxYY3EMBgTAZ0IjzFVU2KhTpp2FASuKUmDk63QN1tT4F5LbQL6KA0hwOeMDE06xQzdX1dU1SSsRkJNDmY2PYeecmItXAB8mySfs8LOjM9E4RBFhyXA8VvUhgFOoYq1nU3NCOUjKPyJxfJ4VNa/QPX1d8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net; spf=pass smtp.mailfrom=fluxnic.net; dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b=TjB4yXsh; dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b=C9EzQM+u; arc=none smtp.client-ip=103.168.172.147
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fluxnic.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fluxnic.net header.i=@fluxnic.net header.b="TjB4yXsh";
	dkim=pass (2048-bit key) header.d=messagingengine.com header.i=@messagingengine.com header.b="C9EzQM+u"
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id F2D13EC0332;
	Tue, 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Tue, 23 Jun 2026 18:48:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fluxnic.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1782254939; x=
	1782341339; bh=BVjhOL1T2n2RCSGjIUiF8EZuVypoEAUioSd8Xjevnz8=; b=T
	jB4yXshMFBOYP2VQot2L4FkbtpwsufeVjvJMqMvhOuWbc09k1lNlOQdGq7KFjusY
	SYC0eSoEnfo/xxPexa58drCYKdNGLica5/LK8kVmI4IG8F/sw7VIWF8BcMHKmu0C
	UhaNV1iVSi+zzVYJ6i0wON8o9zzT72lwi1tlxbTMmPcUbvouCZMmS21sWQvolwpx
	VDEx0AiMGnx1mPBtYJji9ZLN0xaifEk/f6e9ZiNLL7wF72z4w8wFrHNAdp162F5W
	tRNVaQ851a6J/xgJ+EZs2qWXi23TTRpldmrbVjDHGSQ3IOIvidaUAgMYeyySDXGG
	4galOkIZNCpg0GfwazH8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1782254939; x=1782341339; bh=B
	VjhOL1T2n2RCSGjIUiF8EZuVypoEAUioSd8Xjevnz8=; b=C9EzQM+u3F7TaE0w7
	tdQuHHUFEono6fNQAeTbscn17zrrGvqLJ2l3lMF85qr0WknCQVH2pDaQqWdlncSl
	YwThqUZNXkowerspKSZsPawiHxtyCuBSb23t4njmPwbImM/QIFZhwRxZZwYIKwIV
	9mwD5sPkl9V4RuThtybhO59pSq3d1HAys+GTHKzW6O9gzQjz065SDfBWdP5Xk4fi
	xshgjsDpLwMXX418eqXSaC7Io7ZUg3RZTi0Y4N9fk+mH7VR7ufNR7zewRe2L6s0Q
	Jbdt3lVkm1C4Uy9RCxjPK86YtEGF1pwe3GNAc5v2dp25wFq/5e8s/sqwT1zvjzV2
	WmOhw==
X-ME-Sender: <xms:Ww07ape0NlHmbIkzWWAcByW01gmF8dKQfE4cYQShV2o-YsvdMT8QdA>
    <xme:Ww07atMtUgCnsGXG_qkNWSvlEXXnhG8IvXCF7YA_LvAMUSMnUQXSofA4aOiCi8WTc
    maBcLrY4O8fiaw6B7QhQZOnKYbGQUwpfG2CRhEFOP_3D2VaXSXxHkI>
X-ME-Received: <xmr:Ww07agIL9mTNBcVzh2Hybu9Xik1gO2mJZMuuQuBzCkZUEA46fygd4k7lYglooE5RoK0zugmwEeWQp13D8O5pOn8qOgLO-zYuNi-tmVwXImkNgSw>
X-ME-Proxy-Cause: dmFkZTEYHsIpcDRXUKE95GQIB09zMznzxIKcSPzYOfH7HybYk55X73GkuKRKj0iHd4r66H
    joPXoDzQ9kl4eCEQfp3HtiPO82uGDcalyWmK0isYeHQlOfqct6r5C7XIiw/Kl2iU11MdW1
    z5vt/l7HVDtR+gWBhsKVxt1BzY/0A2hlJ2ePkaZAaPediTCzxu9fJbiQXVi+REqVGm+Lg8
    x0BJQ0Z9wJed342DeqPpaDRtAFfG/fuby5y4UUKlBxwU0gUHcxbpLN2moAPQ8Ik3oYwObQ
    Fu9ueaqmE2Z2e1jiInJVnhWtPrgPIvsXBcmqHU6CCO4AlEHruEx+z//YT1V6yIK1p0RLHg
    AUO2QuFnmGGfT290UcKUMzi42BqQY2HmHmaTYdnn3gosi20vrlnmQRDI/JQBrgpo9oCFIZ
    3sPJgyhYBknb6M+fOQ1c65Aluz8OL186g+hjU0Uldm39JiXZ8Jf/iOJ5t1Rfmk4ojz5yhD
    XGxq2B+5FpDWLfG+iKbhQJZoZjByewmafJBmwEMS0DcF4KHTSTw+kjRW1BxC7N1kRjkU/I
    ilT/hqA9khK9bDs7OxTBZyn/OsA3y1oBsFt6HPwuxIVWc/UMJHs4TaNojssA+SkwQbJsvI
    Jo0e6LMiBnpFUZ6nCkqgfCE99bCcKB2NF4gkzugEHFjqIF5WYVblujYxxbfQ
X-ME-Proxy: <xmx:Ww07auHEWBRVXULyIK0PcoZ6T4NYzWvVimhp0mgytCZofsf1IU-Ypg>
    <xmx:Ww07aoR34PHczwdY-L2CKeTOucy0H6aWGPadLUQwcsOaE-_oglnktQ>
    <xmx:Ww07aqFmO-v7eEW2QB7K4ddFR5QNywYRc4pgNCSSbsqy0Ar5R6OEfQ>
    <xmx:Ww07ak8LgJxG2-k41gAH6CF6_T9f5urG2Q7YHZ4DT6STvumS61O3Dg>
    <xmx:Ww07agPhBG4oZsun_yspO3Osku9Ui0frz_bRQ54R9JGo5l_HN1X5w0Df>
Feedback-ID: i58514971:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 23 Jun 2026 18:48:59 -0400 (EDT)
Received: from xanadu.lan (_gateway [192.168.1.1])
	by yoda.fluxnic.net (Postfix) with ESMTPSA id 0EE5C169AD72;
	Tue, 23 Jun 2026 18:48:59 -0400 (EDT)
From: Nicolas Pitre <nico@fluxnic.net>
To: kbd@lists.linux.dev
Cc: gladkov.alexey@gmail.com
Subject: [PATCH v2 3/3] keymaps: add opt-in CSI overlay and load it when the kernel supports it
Date: Tue, 23 Jun 2026 18:48:58 -0400
Message-ID: <20260623224858.3249421-4-nico@fluxnic.net>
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

The KT_CSI keysyms only work on Linux 7.1 and later. Converting the
shared include files (linux-keys-bare.inc and friends) in place would
silently switch every keymap that includes them to CSI sequences, which
regress the function and navigation keys on older kernels: on a Unicode
console the keys produce nothing, and on a non-Unicode console loadkeys
reports errors. Since kbd is updated independently of the kernel, this
would break existing installs.

Instead, keep the default include files as the traditional (legacy)
bindings and add an opt-in overlay, linux-keys-csi.inc, that rebinds the
function keys (F1-F12) and navigation keys (Home, End, Insert, Delete,
PageUp, PageDown) to the Csi_* keysyms. It carries no "keymaps" line so
loadkeys merges it onto an existing keymap rather than clearing unrelated
tables, and it only sets the specific (modifier, keycode) entries it
needs: the legacy F13-F36 shift/control bindings are overridden, while
Alt/Control+Alt console switching and the Shift+PageUp/PageDown scroll
bindings are left intact.

Two ways to use it:

  - Include it after linux-keys-bare in a custom keymap:
        include "linux-keys-bare"
        include "linux-keys-csi"

  - Let kbd-terminfo-fixup apply it at boot. The script now detects
    whether the running kernel supports KT_CSI (by version, since a
    runtime probe is unreliable on Unicode consoles) and, if so, loads
    the overlay before reconciling terminfo. For the same reason it only
    updates the terminfo F1-F5 entries when the kernel honors KT_CSI;
    Backtab works on any kernel and is always reconciled.
    KBD_FORCE_CSI=1/0 overrides the detection for backported kernels. If
    the script is not installed, or the kernel is older than 7.1, the
    legacy bindings remain in effect.

This makes the migration safe by construction: nothing changes for
systems on pre-7.1 kernels, and the modifier-aware keys are enabled only
where the kernel can honor them.

Signed-off-by: Nicolas Pitre <nico@fluxnic.net>
---
 contrib/kbd-terminfo-fixup                   | 117 ++++++++++++++++---
 contrib/kbd-terminfo-fixup.service.in        |   2 +-
 data/keymaps/i386/include/linux-keys-csi.inc |  83 +++++++++++++
 3 files changed, 183 insertions(+), 19 deletions(-)
 create mode 100644 data/keymaps/i386/include/linux-keys-csi.inc

diff --git a/contrib/kbd-terminfo-fixup b/contrib/kbd-terminfo-fixup
index 965460d..8cf4188 100755
--- a/contrib/kbd-terminfo-fixup
+++ b/contrib/kbd-terminfo-fixup
@@ -1,21 +1,35 @@
 #!/bin/sh
-# kbd-terminfo-fixup - Update terminfo when new kbd keysym bindings are used
+# kbd-terminfo-fixup - Enable modifier-aware console keys and reconcile terminfo
 #
-# This script handles two terminfo mismatches:
+# This script does two things, in order:
 #
-# 1. The Linux console has a long-standing discrepancy where F1-F5 use
-#    non-standard sequences (\e[[A through \e[[E) while F6 and above use
-#    standard CSI sequences. The Csi_F1 through Csi_F5 keysyms fix this.
+# A. Keymap upgrade (kernel-aware migration).
+#    If the running kernel supports the KT_CSI keysym type (Linux 7.1 and
+#    later), it loads the linux-keys-csi.inc overlay, rebinding the
+#    function and navigation keys to modifier-aware CSI sequences. The
+#    default keymaps ship the traditional (legacy) bindings, so a system
+#    running an older kernel - or one where this script is not installed -
+#    keeps working unchanged. The CSI variant is enabled at runtime only
+#    where the kernel can honor it. Set KBD_FORCE_CSI=1 (or =0) to force
+#    the overlay on (or off) regardless of the kernel version.
 #
-# 2. The Backtab keysym produces the standard \e[Z sequence, but the
-#    linux terminfo entry expects \e^I (ESC + Tab).
+# B. Terminfo reconciliation. Two console sequences do not match the
+#    stock "linux" terminfo entry:
 #
-# This script detects when these keysyms are in use and installs a
-# modified "linux" terminfo entry in /etc/terminfo so applications can
-# correctly recognize them.
+#    1. The Linux console has a long-standing discrepancy where F1-F5 use
+#       non-standard sequences (\e[[A through \e[[E) while F6 and above
+#       use standard CSI sequences. The Csi_F1 through Csi_F5 keysyms fix
+#       this.
 #
-# The override is always rebuilt from the distribution's pristine entry
-# (never from the active search path, which may include a previous
+#    2. The Backtab keysym produces the standard \e[Z sequence, but the
+#       linux terminfo entry expects \e^I (ESC + Tab).
+#
+#    This script detects when these keysyms are in use (after the overlay
+#    above, if any) and installs a modified "linux" terminfo entry in
+#    /etc/terminfo so applications can correctly recognize them.
+#
+# The terminfo override is always rebuilt from the distribution's pristine
+# entry (never from the active search path, which may include a previous
 # override), so fixups that are no longer needed are automatically
 # dropped when the keymap changes. The generated entry is tagged with a
 # "(kbd-terminfo-fixup)" marker in its description; an existing
@@ -29,7 +43,8 @@
 # Usage: kbd-terminfo-fixup [--update | --remove | --check]
 #
 # Options:
-#   --update    Create/update terminfo if CSI keysyms detected (default)
+#   --update    Apply the CSI overlay if supported, then create/update
+#               terminfo if CSI keysyms are detected (default)
 #   --remove    Remove system terminfo override
 #   --check     Check if CSI keysyms are in use (exit 0 if yes)
 
@@ -38,6 +53,50 @@ set -e
 TERMINFO_DIR="${TERMINFO_DIR:-/etc/terminfo}"
 MARKER="kbd-terminfo-fixup"
 
+# Keymap overlay loaded by name from the kbd keymap search path. The
+# ".inc" is given explicitly because loadkeys only auto-appends .map/.kmap.
+OVERLAY_KEYMAP="linux-keys-csi.inc"
+
+# Return success if the running kernel supports the KT_CSI keysym type.
+# KT_CSI and modifier-aware cursor keys were added in Linux 7.1. A runtime
+# probe is unreliable (an old kernel silently accepts unknown keysym types
+# on a Unicode-mode console), so gate on the kernel version, with an
+# override for backports.
+kernel_supports_csi() {
+    case "${KBD_FORCE_CSI:-}" in
+        1|yes|true)  return 0 ;;
+        0|no|false)  return 1 ;;
+    esac
+    kver=$(uname -r)
+    kmaj=${kver%%.*}
+    krest=${kver#*.}
+    kmin=${krest%%.*}
+    # Keep only the leading digits (e.g. "1-rc8" -> "1")
+    kmaj=${kmaj%%[!0-9]*}
+    kmin=${kmin%%[!0-9]*}
+    if [ -z "$kmaj" ]; then return 1; fi
+    if [ -z "$kmin" ]; then kmin=0; fi
+    if [ "$kmaj" -gt 7 ]; then
+        return 0
+    fi
+    if [ "$kmaj" -eq 7 ] && [ "$kmin" -ge 1 ]; then
+        return 0
+    fi
+    return 1
+}
+
+# Apply the modifier-aware CSI keymap overlay if the kernel supports it.
+# Best effort: never fail the boot if the overlay cannot be loaded.
+apply_csi_overlay() {
+    kernel_supports_csi || return 0
+    command -v loadkeys >/dev/null 2>&1 || return 0
+    if loadkeys "$OVERLAY_KEYMAP" >/dev/null 2>&1; then
+        echo "Applied CSI keymap overlay ($OVERLAY_KEYMAP)"
+    else
+        echo "Warning: kernel supports KT_CSI but loading $OVERLAY_KEYMAP failed" >&2
+    fi
+}
+
 # Check which Csi_F1-F5 keysyms are in use
 # (-w prevents e.g. Csi_F11 from matching as Csi_F1)
 detect_csi_keys() {
@@ -91,13 +150,26 @@ do_check() {
 do_update() {
     target="${TERMINFO_DIR}/l/linux"
 
+    # Step A: enable the CSI keymap where the kernel supports it. Done
+    # before detection so the terminfo update below sees the freshly
+    # bound Csi_* keysyms. This is independent of terminfo ownership.
+    apply_csi_overlay
+
     # Never touch an override file we did not create
     if [ -f "$target" ] && ! override_is_ours; then
         echo "$target was not created by this script; leaving it alone"
         return 0
     fi
 
-    csi_keys=$(detect_csi_keys)
+    # The Csi_F* terminfo fix only makes sense when the kernel honors
+    # KT_CSI; otherwise those keys emit nothing and kf1-5 must stay at the
+    # legacy sequences. Backtab is an ordinary string keysym that works on
+    # any kernel, so it is always considered.
+    if kernel_supports_csi; then
+        csi_keys=$(detect_csi_keys)
+    else
+        csi_keys=
+    fi
     backtab=$(detect_backtab)
 
     if [ -z "$csi_keys" ] && [ -z "$backtab" ]; then
@@ -176,15 +248,24 @@ show_usage() {
     cat <<EOF
 Usage: kbd-terminfo-fixup [--update | --remove | --check]
 
-Update system terminfo when new kbd keysym bindings are used.
+Enable modifier-aware console keys and reconcile the terminfo entry.
 
 Options:
-  --update    Create/update terminfo if new keysyms detected, or remove
-              the override if not (default)
+  --update    Apply the CSI keymap overlay if the running kernel supports
+              KT_CSI (Linux 7.1+), then create/update terminfo if new
+              keysyms are detected, or remove the override if not (default)
   --remove    Remove system terminfo override
   --check     Check if new keysyms are in use
 
-This script handles two cases:
+Environment:
+  KBD_FORCE_CSI   Set to 1 to force the CSI keymap overlay on, or 0 to
+                  force it off, regardless of the detected kernel version.
+
+The CSI keymap overlay (linux-keys-csi.inc) rebinds the function and
+navigation keys to modifier-aware CSI sequences. The default keymaps keep
+the traditional bindings, so older kernels are unaffected.
+
+This script also handles two terminfo cases:
 
 1. The Linux console has a long-standing discrepancy where F1-F5 use
    non-standard sequences (\e[[A through \e[[E) while F6 and above use
diff --git a/contrib/kbd-terminfo-fixup.service.in b/contrib/kbd-terminfo-fixup.service.in
index df9591e..6f86e8b 100644
--- a/contrib/kbd-terminfo-fixup.service.in
+++ b/contrib/kbd-terminfo-fixup.service.in
@@ -1,5 +1,5 @@
 [Unit]
-Description=Update terminfo for CSI function keys
+Description=Enable modifier-aware console keys and update terminfo
 Documentation=man:keymaps(5)
 After=systemd-vconsole-setup.service
 ConditionPathExists=/dev/tty0
diff --git a/data/keymaps/i386/include/linux-keys-csi.inc b/data/keymaps/i386/include/linux-keys-csi.inc
new file mode 100644
index 0000000..d600fbe
--- /dev/null
+++ b/data/keymaps/i386/include/linux-keys-csi.inc
@@ -0,0 +1,83 @@
+# Modifier-aware CSI variant of the function and navigation keys.
+#
+# This is an opt-in overlay for the keys defined in linux-keys-bare.inc.
+# It rebinds the function keys (F1-F12) and the navigation keys (Home,
+# End, Insert, Delete, PageUp, PageDown) to the Csi_* keysyms, which
+# produce standard CSI sequences and let the kernel encode the modifier
+# state (Shift, Control, Alt) into the emitted sequence.
+#
+# This requires Linux kernel 7.1 or later (KT_CSI support). On older
+# kernels these keysyms have no effect, so this file is NOT included by
+# the default keymaps. There are two ways to use it:
+#
+#   - Include it after linux-keys-bare in your own keymap, e.g.
+#       include "linux-keys-bare"
+#       include "linux-keys-csi"
+#
+#   - Let the kbd-terminfo-fixup boot service load it automatically; it
+#     does so only when the running kernel supports KT_CSI.
+#
+# Designed to be loaded as an overlay on top of an already loaded keymap:
+# it deliberately has no "keymaps" line so that loadkeys merges it rather
+# than clearing unrelated tables.
+
+#
+# Function keys F1-F12.
+#
+# The plain entry selects the CSI sequence; the kernel adds the modifier
+# parameter at runtime. The shift and control entries are set explicitly
+# to override the legacy F13-F36 bindings from linux-keys-bare.inc (the
+# kernel still encodes the held modifier). Alt and Control+Alt are left
+# untouched so that console switching keeps working.
+#
+plain   keycode  59 = Csi_F1
+shift   keycode  59 = Csi_F1
+control keycode  59 = Csi_F1
+plain   keycode  60 = Csi_F2
+shift   keycode  60 = Csi_F2
+control keycode  60 = Csi_F2
+plain   keycode  61 = Csi_F3
+shift   keycode  61 = Csi_F3
+control keycode  61 = Csi_F3
+plain   keycode  62 = Csi_F4
+shift   keycode  62 = Csi_F4
+control keycode  62 = Csi_F4
+plain   keycode  63 = Csi_F5
+shift   keycode  63 = Csi_F5
+control keycode  63 = Csi_F5
+plain   keycode  64 = Csi_F6
+shift   keycode  64 = Csi_F6
+control keycode  64 = Csi_F6
+plain   keycode  65 = Csi_F7
+shift   keycode  65 = Csi_F7
+control keycode  65 = Csi_F7
+plain   keycode  66 = Csi_F8
+shift   keycode  66 = Csi_F8
+control keycode  66 = Csi_F8
+plain   keycode  67 = Csi_F9
+shift   keycode  67 = Csi_F9
+control keycode  67 = Csi_F9
+plain   keycode  68 = Csi_F10
+shift   keycode  68 = Csi_F10
+control keycode  68 = Csi_F10
+plain   keycode  87 = Csi_F11
+shift   keycode  87 = Csi_F11
+control keycode  87 = Csi_F11
+plain   keycode  88 = Csi_F12
+shift   keycode  88 = Csi_F12
+control keycode  88 = Csi_F12
+
+#
+# Navigation keys.
+#
+# A single plain entry is enough: the kernel falls back to it for any
+# held modifier and encodes the modifier into the sequence. Shift+PageUp
+# and Shift+PageDown are left as the console scroll actions defined in
+# linux-keys-bare.inc.
+#
+plain keycode 110 = Csi_Insert
+plain keycode 102 = Csi_Home
+plain keycode 104 = Csi_PgUp
+plain keycode 111 = Csi_Delete
+plain keycode 107 = Csi_End
+plain keycode 109 = Csi_PgDn
-- 
2.54.0

