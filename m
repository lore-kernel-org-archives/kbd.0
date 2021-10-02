Return-Path: <alexeysakovets@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=yIrfa/zvJMNnZVBqBqB+qTZ1ro3r3WMu9dXF2r1K/30=;
 b=OaU6JqZvwuhyQNFITYinQ/iXnuK1zyOCb2RWqEk+890bsX12h/6wm2OKPzzzQXJ7k0
 NTR9/47e5qkz9QWR6p5b/Ctu/P6Bxv2msCvlF2FsPf4WLRY2TNrOGDufPvc3tp96Wkc6
 R+rm4qUZ4p9G6I9drUHQdP0cRAlPLhY0mNSTIj65eyiYvBH5eDxX6S/0APdSpQeRQYni
 7Wh9BMtWYatyS4HS3+DpwaLqqBDa7gYZ9Q8axo/xuBqJOxQWHYWw0JxPkK3jL7hcP/nW
 gPKg4GxwYPqPAkCXeceYlsvLXVvPdrz3+GnS3XdeeAxhE0FgK6xeJ5L8zObhzcX1ZHRJ
 GNsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=yIrfa/zvJMNnZVBqBqB+qTZ1ro3r3WMu9dXF2r1K/30=;
 b=n421ChlP1Q0RTw1dnGYxlG7IvVAGiwcqkA4QZ62qRJUSr3qgtijFlJimVcooOEPoy8
 bbaA3YM265pTEMce+yWiaN7JfpEkvGHUNJnVz2QV6yKgYSOvTa35cOo1P5+AwGtUKK84
 hhSXknfzIL9xNJDzY9zo5xu7si4hsSSM2mtAmzEqsXBhS3mFN6WMq/UUsyt45bL1t+hY
 Teh71zgjKM5www+OnOrKjh6aV6UsH/Rtg37Dh7jJgVpy34VAO650Fz6oKjLnC8vbKY/M
 FRD/6V2mT1UvbYJQCrd6lu5iTjMKUWdCUXWPvspdLLnwJWZPQNvpmB7SyQPthL+Z4BoK
 JHsg==
X-Gm-Message-State: AOAM531kUb+jcQBHcV8i+kABc/LV57islsiXOjC6Ud+hqMwVANmsNUwb
 qg2ykzmvvIPSW1rAz2Edc+Iyj2cJt0E=
X-Google-Smtp-Source: ABdhPJxP2Z0R2r7Ghf3U34J5qaBxWoQTd8Q7b4SaqufASa2vuaxZCqdpuBlU/kE33akhB+Duih0fhg==
X-Received: by 2002:a05:6000:1a8b:: with SMTP id
 f11mr2954560wry.251.1633174193357; 
 Sat, 02 Oct 2021 04:29:53 -0700 (PDT)
From: Alexey Sakovets <alexeysakovets@gmail.com>
To: kbd@lists.altlinux.org
Date: Sat,  2 Oct 2021 14:23:47 +0300
Message-Id: <20211002112345.3994-1-alexeysakovets@gmail.com>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Oct 2021 14:41:16 +0300
Subject: [kbd] [PATCH] Help command should print '-c' (lowercase) instead of
	'-C' (uppercase) for "the console device to be used" option.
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
X-List-Received-Date: Sat, 02 Oct 2021 11:29:59 -0000

Signed-off-by: Alexey Sakovets <alexeysakovets@gmail.com>
---
 src/openvt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/openvt.c b/src/openvt.c
index dd244b5..5980361 100644
--- a/src/openvt.c
+++ b/src/openvt.c
@@ -280,7 +280,7 @@ int main(int argc, char *argv[])
 	};
 
 	const struct kbd_help opthelp[] = {
-		{ "-C, --console=DEV", _("the console device to be used.") },
+		{ "-c, --console=DEV", _("the console device to be used.") },
 		{ "-e, --exec",        _("execute the command, without forking.") },
 		{ "-f, --force",       _("force opening a VT without checking.") },
 		{ "-l, --login",       _("make the command a login shell.") },
-- 
2.32.0


