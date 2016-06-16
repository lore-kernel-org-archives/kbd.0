Return-Path: <soltys@ziu.info>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
To: kbd@lists.altlinux.org
From: Michal Soltys <soltys@ziu.info>
Message-ID: <10c42442-39d5-a138-b2b6-902c70296d89@ziu.info>
Date: Thu, 16 Jun 2016 03:06:43 +0200
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64; rv:45.0) Gecko/20100101
 Thunderbird/45.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailScanner-ID: 74AD056A51.A263E
X-MailScanner: Not scanned: please contact your Internet E-Mail Service
 Provider for details
X-MailScanner-From: soltys@ziu.info
X-Mailman-Approved-At: Thu, 16 Jun 2016 12:42:40 +0300
Subject: [kbd] unicode option for not working correctly since commit:
	bad17ea03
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
X-List-Received-Date: Thu, 16 Jun 2016 01:06:55 -0000

Hi,

The last commit (found through biscection) where kbd worked correctly with:

loadkeys -u

when the console is set to proper unicode mode was

http://git.kernel.org/cgit/linux/kernel/git/legion/kbd.git/commit/?id=8d37c0e76fdb487845da74bdf0bbce13eebf7596

So for example (assuming LANG is set correctly as well to utf8 locale):

unicode_start LatArCyrHeb-16
loadkeys -u pl

still behaved fine.

But after two subsequent commits:

1) 
http://git.kernel.org/cgit/linux/kernel/git/legion/kbd.git/commit/?id=3fdbff332a6ef88a2447584c47a8616dceb19548 
(kbd doesn't compile as-is in this commit)

2) 
http://git.kernel.org/cgit/linux/kernel/git/legion/kbd.git/commit/?id=bad17ea033bf571e03b05e1330e81e6238fd61f0 
(kbd compiles fine here)

loadkeys -u no longer works and despite the console operating in utf-8 
mode requires console map (in this case -m 8859-2).


