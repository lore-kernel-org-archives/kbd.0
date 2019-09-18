Return-Path: <christoph.pleger@cs.uni-dortmund.de>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,RP_MATCHES_RCVD
 autolearn=ham autolearn_force=no version=3.4.1
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Wed, 18 Sep 2019 17:30:47 +0200
From: Christoph Pleger <christoph.pleger@cs.uni-dortmund.de>
To: kbd@lists.altlinux.org
In-Reply-To: <e47d99f51a74221d9c74eee781ba461c@cs.uni-dortmund.de>
References: <e47d99f51a74221d9c74eee781ba461c@cs.uni-dortmund.de>
Message-ID: <580891414465f35a8fda37c728ed0359@cs.uni-dortmund.de>
X-Sender: christoph.pleger@cs.uni-dortmund.de
User-Agent: Roundcube Webmail/1.3.9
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
X-List-Received-Date: Wed, 18 Sep 2019 15:30:49 -0000

Hello,

On 2019-09-17 13:18, Christoph Pleger wrote:

> I want to use openvt from the kbd project to open a new virtual
> terminal and start a wayland session there. But after entering 'openvt
> -s -w -- dbus-run-session startplasmacompositor' on tty1, the KDE
> Wayland session did not start on a new virtual terminal, but on tty1.
> So, I tried to start a shell session first with 'openvt -s -w --
> /bin/bash' and then, on the new virtual terminal, start the Wayland
> session with 'dbus-run-session startplasmacompositor'. Though the
> first of these commands successfully opened a shell session on a new
> virtual terminal, the second command caused a switch back to tty1 and
> again, the KDE session opened there, and the new VT was only used for
> textual stdout/stderr.
> 
> So, my question is how to give all control for the new process to the
> new virtual terminal and let the process started on the new VT
> completely forget about the virtual terminal on which its parent
> process was started.

This is totally crazy: Even when I omit the -w option to openvt, so that 
I can log out from tty1, then switch to the new VT and enter 
'dbus-run-session startplasmacompositor' there, the KDE session starts 
on tty1, though of course logging out from /dev/tty1 changed its owner 
to root. So, how can a process with real UID, effective UID and saved 
UID (I checked that) change the ownership of a device that was owned by 
root?

Still nobody who has an idea what is going on here with the virtual 
terminals?

Regards
   Christoph

