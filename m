Return-Path: <xose.vazquez@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:date:message-id;
 bh=ByBmfAZXJaljFZOBWKARueiPolycXWE8dNQVM6VIhyU=;
 b=mtyXe9Z7NQ6GujJZWPQHmyTsCXGZSerjgYJ3MDGQx504YubUH0WTz5vb8lUJguL1QR
 LiOdW67BGF3zFfskDXe2EEUzhwFYifrUn3Nx41iWk3QawawrHMrVepzvE0UIVRHfH5Wj
 EnaFAvFkzwHnZjFNCEL5frFA05hP+UHWqEIadTh2p+QoNI9Qr60/kejNpqLImPyrX8uo
 e9exvTDxF9qnEQWxr9/To+fIicrhJj5PWjMBpQN76mmGLf0n9NxwAUZIxD4kwrIRKnKt
 PpZOV0vaH+CQnCLVrkXWf8E4D/p1wK8jbLBlZL1q/Wa+Feq6ZEqAM2PHQb1qf2inH7uG
 uC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id;
 bh=ByBmfAZXJaljFZOBWKARueiPolycXWE8dNQVM6VIhyU=;
 b=iV4VLkB+kMU5JAYKSlOssxDPWkuOS2U8tGJuIw5JLGcvCTvD+HFzolnHLnGvtaeZfz
 2bJrQu8gJLnmLL0Oy+zeYf7gEcSzNBfWxqZ/KoWquBXwPLVNIOGkUfhb4E5xycdDnO6z
 Zj7gCyDgEKO5Vk0CBlFR2B9Sx+SkRxBWj87kudjr7E3r9s74BrC/skHvuNr3M8dRSeJb
 MkAiacbEB8HpIuYrNAZI4Ui/A5OeZ6Ho+MzEjUlB1ZzSqXu6vldIfHbQZhIK2wUieUGO
 bdZn0QR6vQ8L3jSsW3XN2CQzDQf+Nghkzez1TPQj4xaU26reKB+sJkvPIISQ8O1jJ/LA
 sFQg==
X-Gm-Message-State: AKaTC02ZJFgAV74uQRKl4bm3/c6tFzgqqRbYX1d/+RnBD1pGftlMMm6NUWnNUx5ycYxYCg==
X-Received: by 10.194.162.8 with SMTP id xw8mr4167150wjb.125.1481922028337;
 Fri, 16 Dec 2016 13:00:28 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Date: Fri, 16 Dec 2016 22:00:26 +0100
Message-Id: <20161216210026.26523-1-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.11.0
X-Mailman-Approved-At: Sat, 17 Dec 2016 00:08:00 +0300
Cc: Alexey Gladkov <gladkov.alexey@gmail.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Xose Vazquez Perez <xose.vazquez@gmail.com>,
 kbd -- Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: [kbd] [PATCH] kbd: install getkeycodes/setkecodes binaries on SPARC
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
X-List-Received-Date: Fri, 16 Dec 2016 21:00:33 -0000

Orabug: 21263213
Cc: Alex Burmashev <alexander.burmashev@oracle.com>
Cc: Alexey Gladkov <gladkov.alexey@gmail.com>
Cc: kbd -- Linux console tools development discussion <kbd@lists.altlinux.org>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 2620ac1..92f0b52 100644
--- a/configure.ac
+++ b/configure.ac
@@ -87,7 +87,7 @@ CC_CHECK_CFLAGS_APPEND([\
 	-Wmissing-declarations])
 
 case $host_cpu in
-	m68*|sparc*) KEYCODES_PROGS=no ;;
+	m68*) KEYCODES_PROGS=no ;;
 	*)           KEYCODES_PROGS=yes ;;
 esac
 AM_CONDITIONAL(KEYCODES_PROGS, test "$KEYCODES_PROGS" = "yes")
-- 
2.11.0


