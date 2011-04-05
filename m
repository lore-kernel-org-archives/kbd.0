Return-Path: <jwboyer@linux.vnet.ibm.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-5.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	RCVD_IN_DNSWL_MED autolearn=ham version=3.2.5
Date: Tue, 5 Apr 2011 13:53:16 -0400
From: Josh Boyer <jwboyer@linux.vnet.ibm.com>
To: kbd@lists.altlinux.org
Message-ID: <20110405175316.GA2464@zod.rchland.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Content-Scanned: Fidelis XPS MAILER
X-Mailman-Approved-At: Tue, 05 Apr 2011 21:26:24 +0000
Subject: [kbd] unicode_start and hvc consoles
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
X-List-Received-Date: Tue, 05 Apr 2011 17:53:45 -0000

Hi,

While trying to run unicode_start on a POWER machine, we ran into the
following error:

	[root@elm17d211 ~]# tty
	/dev/hvc0

	[root@elm17d211 ~]# unicode_start
	unicode_start skipped on /dev/hvc0
	[root@elm17d211 ~]#

It seems the unicode_start script checks for a valid tty device by
looking for /dev/console, /dev/vc*, or /dev/tty*.  On POWER machines,
the console device is often provided by /dev/hvc0.  I believe that can
also be true on Xen guests and in some cases ARM installations today as
well.

Do you know of a valid reason the /dev/hvc0 would be excluded, or is
this simple a case of someone not reporting the issue as of yet.  I
would appreciate any thoughts you have.  Please CC me on reply.

josh

