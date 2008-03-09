Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
Message-ID: <47D3EBD5.8070403@gmail.com>
Date: Sun, 09 Mar 2008 16:53:25 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
Organization: ALT Linux
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.12) Gecko/20080303 Thunderbird/2.0.0.12 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <1204740709.47cee265a93ae@webmail.etel.at>
In-Reply-To: <1204740709.47cee265a93ae@webmail.etel.at>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] wrong key definition for euro symbol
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
X-List-Received-Date: Sun, 09 Mar 2008 13:53:28 -0000

joehtg@joehtg.co.at wrote:
> All euro-files in kbd incorrectly define "currency" instead of "euro".
> euro sign U+20AC and currency sign U+00a4  are not to be confused!
> http://www.decodeunicode.org/u+20ac
> http://www.decodeunicode.org/u+00a4
> 
> i386/include/euro.map
> i386/include/euro1.inc
> i386/include/euro1.map
> i386/include/euro2.map
> mac/include/mac-euro.map
> mac/include/mac-euro2.map
> there are more occurences of "currency" in keymaps which probably should read
> "euro".

Xm... I think you are right.
Thanks a lot.

-- 
Rgrds, legion

