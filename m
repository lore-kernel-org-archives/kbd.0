Return-Path: <matthew@linuxfromscratch.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW
	autolearn=ham version=3.2.5
Message-ID: <1355174446.1626.9.camel@kyoto.localdomain>
From: Matt Burgess <matthew@linuxfromscratch.org>
To: kbd@lists.altlinux.org
Date: Mon, 10 Dec 2012 21:20:46 +0000
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4 (3.4.4-2.fc17) 
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [kbd] Kbd-1.15.5 fails to loadkeys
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
X-List-Received-Date: Mon, 10 Dec 2012 21:21:00 -0000

Hi,

The Linux From Scratch bootscripts have a snippet that, on my box, does
the following in order to convert a legacy (non-UTF-8) keymap to UTF-8:

dumpkeys -c "iso-8859-1" | loadkeys -u

This fails with the following output:

unknown keysym 'compose'
<stdin>:693: syntax error
syntax error in map file
key bindings not changed
Loading <stdin>

This appears to be a regression from 1.15.3.

Thanks,

Matt.


