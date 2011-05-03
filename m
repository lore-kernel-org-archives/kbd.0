Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.8 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4DC01CDA.5040501@gmail.com>
Date: Tue, 03 May 2011 19:18:50 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.17pre) Gecko/20110409 Lightning/1.0b3pre
	Thunderbird/3.1.10pre
MIME-Version: 1.0
To: kbd@lists.altlinux.org
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: [kbd] 1.15.3 schedule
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
X-List-Received-Date: Tue, 03 May 2011 15:19:00 -0000

Greetings!

I think it's time to make a new release and try new auto-convert
feature and other serious changes.

1.15.3 schedule:

    06 May 2011: 1.15.3-rc1 (strings freeze, po/*.po > TP.org)
    13 May 2011: 1.15.3

Git repository:

http://git.altlinux.org/people/legion/packages/kbd.git

Here is a list of changes which are proposed for 1.15.3:

Alexey Gladkov (38):
      loadkeys -a: Switch to ASCII mode
      Do not set prefer_unicode for iso-8859-1
      Drop klibc support
      Use MAXPATHLEN constant
      Add LatGrkCyr fonts
      loadkeys: Fix some memory leaks
      Add xstrndup()
      findfile: Simplify loop code
      findfile(): Remove duplicate declarations
      Move search by fullname into separate function
      findfile: Reduce memory usage and simplify code
      loadkeys: Fix some memory leaks
      loadkeys: redesign parser
      loadkeys: fatal errors - change to varargs
      loadkeys: Use Linux coding style
      loadkeys: Use EXIT_FAILURE and EXIT_SUCCESS
      loadkeys: Reorganize code
      loadkeys: Add LOADKEYS_KEYMAP_PATH env variable
      Remove debug messages
      kbdinfo: Add new utility to obtain information about console
      setvtrgb: New utility to set the virtual terminal RGB colors
      openvt: Indent code
      [keymaps] Add dvorak-ru keymap
      Remove AC_PROG_YACC dup
      kbdinfo: Change help message
      Update translations
      Update changelog and increase version (1.15.3wip)
      openvt: Fixed race condition between the two run the utility
      openvt: Fix verbose message
      openvt: Use xmalloc
      openvt: Change error messages and error handling
      openvt: Add -V option
      openvt: Move copyright information to COPYING
      openvt: Remove openvt.h
      openvt: Change authenticate_user() and usage() declaration
      openvt: Use long options
      openvt: Add --exec option
      openvt: Update man-page

Dustin Kirkland (1):
      Color scheme of the console in Ubuntu

Lucas De Marchi (1):
      loadkeys: Fix -C option

Maarten ter Huurne (1):
      Replace index() and rindex() with strchr() and strrchr()

Michael Schutte (1):
      Fix "compose as usual" for Unicode diacritics

Nicolas Delvaux (1):
      [consolefonts]: Add unicode spaces

Olivier Mehani (1):
      Don't open console on --bkeymap

Robert White (1):
      openvt: Fix -w option

-- 
Rgrds, legion


