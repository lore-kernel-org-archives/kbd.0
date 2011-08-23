Return-Path: <vcrhonek@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-5.6 required=5.0 tests=AWL,BAYES_00,
	DNS_FROM_OPENWHOIS, RCVD_IN_DNSWL_HI, SPF_HELO_PASS,
	SPF_PASS autolearn=ham version=3.2.5
Message-ID: <4E539D54.1000008@redhat.com>
Date: Tue, 23 Aug 2011 14:30:12 +0200
From: Vitezslav Crhonek <vcrhonek@redhat.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:5.0) Gecko/20110707 Thunderbird/5.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
Content-Type: multipart/mixed; boundary="------------030801050505090703020105"
X-Scanned-By: MIMEDefang 2.67 on 10.5.11.11
Subject: [kbd] New keymap (French Canadian Dvorak),
 missing description of dumpkeys option in man page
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
X-List-Received-Date: Tue, 23 Aug 2011 12:41:46 -0000

This is a multi-part message in MIME format.
--------------030801050505090703020105
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I'd like to propose you new keymap - French Canadian Dvorak (attached).
Originally requested in [1].

There's also patch bellow, which adds missing description of 
--separate-lines option to the dumpkeys manpage. This option was printed 
in help (dumpkeys --help), but it's not mentioned in the manpage. More 
info is in [2].

Best regards,
Vitezslav Crhonek

[1] https://bugzilla.redhat.com/show_bug.cgi?id=680989
[2] https://bugzilla.redhat.com/show_bug.cgi?id=732121

--- dumpkeys.1.in.dumpkeys-man  2009-06-07 21:48:42.000000000 +0200
+++ dumpkeys.1.in       2011-08-23 14:03:45.442653218 +0200
@@ -156,6 +156,14 @@
  .BR dumpkeys .
  .LP
  .TP
+.B \-1 \-\-separate-lines
+This forces
+.B dumpkeys
+to write one line per (modifier,keycode) pair. It prefixes the word
+.I plain
+for plain keycodes.
+.LP
+.TP
  .B \-\-funcs-only
  When this option is given,
  .B dumpkeys

--------------030801050505090703020105
Content-Type: application/x-bzip;
 name="fr-dvorak.tar.bz2"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="fr-dvorak.tar.bz2"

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
TlnOY86SP/F3JFOFCQ1vNIWw
--------------030801050505090703020105--

