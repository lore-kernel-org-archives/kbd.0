Return-Path: <edimitro@tee.gr>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
X-DKIM: Sendmail DKIM Filter v2.5.5 relay2.tee.gr m9P8cwtH017533
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tee.gr; s=test;
	t=1224923939; bh=TB09Qi0qNxPaJLzJwxq50MHibix2Y+yyfVd5o9TgWlo=;
	h=From:Reply-To:To:Subject:Date:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-Id; b=hy6kSuX1p1AuTLpWfP0dccnVUo
	Qbzw8+sbnjD6eJXUqiOd/IHhP3c1O5bDEsx5csHtkoTiU4+4UkUd2UolUiLmwu1Gxxl
	gbYiQry1BVU8+QIspUcvVmNsTtgVjuHBSX6dDknTn0zAe/VOg0o79nkYdOVbTj/ZTRr
	v+q4+5NLlhQ=
From: Lefteris Dimitroulakis <edimitro@tee.gr>
To: kbd@lists.altlinux.org
Date: Sat, 25 Oct 2008 11:50:17 +0300
User-Agent: KMail/1.9.9
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-7"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200810251150.17969.edimitro@tee.gr>
Received-SPF: Pass (client IP white listed); receiver=relay2.tee.gr;
	client-ip=212.70.210.152; envelope-from=<edimitro@tee.gr>
Received-SPF: Pass (client IP white listed); receiver=relay2.tee.gr;
	client-ip=212.70.210.152; helo=
X-Scanned-By: MIMEDefang 2.64 on 212.70.194.241
Subject: [kbd] kbd data files
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
Precedence: list
Reply-To: edimitro@tee.gr,
	Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Sat, 25 Oct 2008 08:39:03 -0000

Here is a diff -Naur for consoletrans/8859-7_to_uni.trans.
For unimaps it will take some time because I have
first to make corrections in the iso07.* fonts.

--- 8859-7_to_uni.trans.orig    2008-10-25 10:35:58.000000000 +0300
+++ 8859-7_to_uni.trans 2008-10-25 11:47:12.000000000 +0300
@@ -162,10 +162,13 @@
 0xa1   U+2018  # LEFT SINGLE QUOTATION MARK
 0xa2   U+2019  # RIGHT SINGLE QUOTATION MARK
 0xa3   U+00a3  # POUND SIGN
+0xa4   0x20ac  # EURO SIGN
+0xa5   0x20af  # DRACHMA SIGN
 0xa6   U+00a6  # BROKEN BAR
 0xa7   U+00a7  # SECTION SIGN
 0xa8   U+00a8  # DIAERESIS
 0xa9   U+00a9  # COPYRIGHT SIGN
+0xaa   0x037a  # GREEK YPOGEGRAMMENI
 0xab   U+00ab  # LEFT-POINTING DOUBLE ANGLE QUOTATION MARK
 0xac   U+00ac  # NOT SIGN
 0xad   U+00ad  # SOFT HYPHE

cheers
Lefteris

