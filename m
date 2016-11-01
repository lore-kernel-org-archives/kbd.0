Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 1 Nov 2016 15:47:05 +0100
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: kbd@lists.altlinux.org
Message-ID: <20161101144705.GG2194@comp-core-i7-2640m-0182e6.fortress>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Cc: Oleg Bulatov <oleg@bulatov.me>, pkg-kbd-devel@lists.alioth.debian.org,
 Mikulas Patocka <mikulas@twibright.com>
Subject: [kbd] Fix charsets handling in the loadkeys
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
X-List-Received-Date: Tue, 01 Nov 2016 14:44:16 -0000

Hello!

Oleg Bulatov has fixed charsets handling. There must be a better fix for
bug which is found Michal Soltys. Also it should fix the problem with
deadkeys.

Can you test it and confirm the fix ?

http://git.altlinux.org/people/legion/packages/kbd.git?a=log;h=refs/heads/from-dmage
https://github.com/legionus/kbd/commits/from-dmage

-- 
Rgrds, legion


