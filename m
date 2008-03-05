Return-Path: <joehtg@joehtg.co.at>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <1204740709.47cee265a93ae@webmail.etel.at>
Date: Wed,  5 Mar 2008 19:11:49 +0100
From: joehtg@joehtg.co.at
To: kbd@lists.altlinux.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
User-Agent: Internet Messaging Program (IMP) 3.2.8
X-Originating-IP: 83.65.147.181
X-Mailman-Approved-At: Thu, 06 Mar 2008 12:12:09 +0300
Subject: [kbd] wrong key definition for euro symbol
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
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
X-List-Received-Date: Wed, 05 Mar 2008 18:18:47 -0000

All euro-files in kbd incorrectly define "currency" instead of "euro".
euro sign U+20AC and currency sign U+00a4  are not to be confused!
http://www.decodeunicode.org/u+20ac
http://www.decodeunicode.org/u+00a4

i386/include/euro.map
i386/include/euro1.inc
i386/include/euro1.map
i386/include/euro2.map
mac/include/mac-euro.map
mac/include/mac-euro2.map
there are more occurences of "currency" in keymaps which probably should read
"euro".

Greetings from Austria
Joe


