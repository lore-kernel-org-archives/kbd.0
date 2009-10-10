Return-Path: <g.esp@free.fr>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.9 required=5.0 tests=AWL,BAYES_00,WEIRD_PORT
	autolearn=no version=3.2.5
Message-ID: <0b5101ca497b$5f177ba0$f9b5a8c0@pii350>
From: "Gilles Espinasse" <g.esp@free.fr>
To: <kbd@lists.altlinux.org>
Date: Sat, 10 Oct 2009 09:29:15 +0200
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.2800.1983
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2800.1983
X-Mailman-Approved-At: Sat, 10 Oct 2009 20:28:10 +0000
Subject: [kbd] kbd-1.15.1 missing configure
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
X-List-Received-Date: Sat, 10 Oct 2009 07:36:53 -0000

and trying to run autoconf produce
configure.ac:6: error: possibly undefined macro: AM_INIT_AUTOMAKE
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:16: error: possibly undefined macro: AM_PROG_CC_C_O
configure.ac:54: error: possibly undefined macro: AM_CONDITIONAL
make: *** [/usr/src/log_i486/02_base/kbd-1.15.1] Error 1

[chroot-i486] root:/$ autoconf --version
autoconf (GNU Autoconf) 2.64
...

Gilles

