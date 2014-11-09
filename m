Return-Path: <alexandre@deverteuil.net>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW
	autolearn=ham autolearn_force=no version=3.4.0
Date: Sun, 9 Nov 2014 15:25:06 -0500
From: Alexandre de Verteuil <alexandre@deverteuil.net>
To: kbd@lists.altlinux.org
Message-ID: <20141109202506.GC13694@deverteuil.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.23 (2014-03-12)
Subject: [kbd] fr-bepo.map missing keycode definitions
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
X-List-Received-Date: Sun, 09 Nov 2014 20:25:13 -0000

Hello,

It seems that there are keycodes missing in the fr-bepo.map file. When
the keymap is loaded after boot with "loadkeys fr-bepo", it works fine.
I suppose that is because the mapping of those keys were defined by the
previously loaded keymap.

When the keymap is loaded in early userspace (for example, to key in a
passphrase for an encrypted drive), the Return key, among others, does
not work.

Adding the following lines resolves the problem:
<snippet>
keycode  1 = Escape Escape
keycode 14 = Delete  Delete
keycode 15 = Tab Tab
keycode 28 = Return
keycode 29 = Control
keycode 42 = Shift
keycode 54 = Shift
keycode 56 = Alt
keycode 58 = Caps_Lock
keycode 97 = Control
</snippet>

See also the discussion on the Arch Linux forum:
https://bbs.archlinux.org/viewtopic.php?pid=1474042

Thank you,


Alexandre
-- 
Alexandre de Verteuil <alexandre@deverteuil.net>
public key ID : 0xDD237C00
http://alexandre.deverteuil.net/

