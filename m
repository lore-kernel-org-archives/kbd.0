Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.9 required=5.0 tests=BAYES_00,RDNS_DYNAMIC
 autolearn=no autolearn_force=no version=3.4.1
Date: Wed, 18 Sep 2019 17:13:18 +0100
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: kbd@lists.altlinux.org
Message-ID: <20190918161318.GA8778@milliways.localdomain>
References: <e47d99f51a74221d9c74eee781ba461c@cs.uni-dortmund.de>
 <580891414465f35a8fda37c728ed0359@cs.uni-dortmund.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Clacks-Overhead: GNU Terry Pratchett
Content-Transfer-Encoding: 8bit
In-Reply-To: <580891414465f35a8fda37c728ed0359@cs.uni-dortmund.de>
User-Agent: Mutt/1.12.1 (2019-06-15)
Subject: Re: [kbd] openvt and virtual terminals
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
X-List-Received-Date: Wed, 18 Sep 2019 16:13:24 -0000

On Wed, Sep 18, 2019 at 05:30:47PM +0200, Christoph Pleger wrote:
> Hello,
> 
> On 2019-09-17 13:18, Christoph Pleger wrote:
> 
> > I want to use openvt from the kbd project to open a new virtual
> > terminal and start a wayland session there. But after entering 'openvt
> > -s -w -- dbus-run-session startplasmacompositor' on tty1, the KDE
> > Wayland session did not start on a new virtual terminal, but on tty1.
> > So, I tried to start a shell session first with 'openvt -s -w --
> > /bin/bash' and then, on the new virtual terminal, start the Wayland
> > session with 'dbus-run-session startplasmacompositor'. Though the
> > first of these commands successfully opened a shell session on a new
> > virtual terminal, the second command caused a switch back to tty1 and
> > again, the KDE session opened there, and the new VT was only used for
> > textual stdout/stderr.
> > 
> > So, my question is how to give all control for the new process to the
> > new virtual terminal and let the process started on the new VT
> > completely forget about the virtual terminal on which its parent
> > process was started.

I'm using X, and in xorg there have been hacks in xinit to use
different ttys.  Long ago, tty7 was used for X, but with the move to
systemd using logind there were apparently reports that authentication
failed in rootless xorg.  These days, using the same tty (at least
from startx) works.

I know nothing about wayland, nor about using openvt, but maybe
there is something in wayland or plasma which decides where to open.
> 
> This is totally crazy: Even when I omit the -w option to openvt, so that I
> can log out from tty1, then switch to the new VT and enter 'dbus-run-session
> startplasmacompositor' there, the KDE session starts on tty1, though of
> course logging out from /dev/tty1 changed its owner to root. So, how can a
> process with real UID, effective UID and saved UID (I checked that) change
> the ownership of a device that was owned by root?
> 

The perms are what logind is supposed to do: you login on a tty (if
the machine is multiseat, only one seat can do that) and you get the
permissions through dbus.

If not using systemd, elogind is intended to provide the same
authorisation (I say intended because I can't get it to work in my
own builds of current BLFS although it apparently works for other
people).

ĸen
-- 
thread 'main' panicked at 'giraffe',
/tmp/rustc-1.32.0-src/src/test/run-fail/while-panic.rs:17:13

