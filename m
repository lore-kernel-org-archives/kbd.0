Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.2 required=5.0 tests=AWL,BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47BEBEEB.7000705@gmail.com>
Date: Fri, 22 Feb 2008 15:24:11 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
Organization: ALT Linux
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.6) Gecko/20070803 Thunderbird/2.0.0.6 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: [kbd] I: kbd-1.14.1wip 2008022
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.9
Precedence: list
Reply-To: Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Feb 2008 12:24:41 -0000

Greetings!

Another snapshot of kbd-1.14.1 available for download:

ftp://ftp.altlinux.org/pub/people/legion/kbd/kbd-1.14.1wip-20080222.tar.gz

Changelog:

o Build system:
  - Fix computing of the host-system type.
  - Fix options handling (thanks for the help to Mike Frysinger).
  - Fix DESTDIR handling.

o Programs:
  - unicode_{start,stop}: To run loadkeys is allowed only to root.

o Keymaps:
  - Add Norwegian dvorak keymap.
  - Add turkish F (trf) keyboard map.

-- 
Rgrds, legion


