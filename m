Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,SPF_SOFTFAIL
	autolearn=no version=3.2.5
Message-ID: <532EA81C.9060902@gmail.com>
Date: Sun, 23 Mar 2014 13:23:40 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.3.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <532BFF14.4000708@redhat.com>
In-Reply-To: <532BFF14.4000708@redhat.com>
X-Enigmail-Version: 1.6
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] Sanitize Finnish keymaps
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
X-List-Received-Date: Sun, 23 Mar 2014 09:23:47 -0000

21.03.2014 12:57, Marko Myllynen wrote:
> Hi,
> 
> please find the attached patch series to sanitize Finnish keymaps:
> first, it removes the obsolete fi.map (which doesn't even match keyboard
> engravings), then introduces a new fi.map which combines fi-latin1 and
> fi-latin9 and makes it possible to produces bar/less/greater on
> (virtual) keyboards missing the less/greater key, and finally removes
> now redundant fi-latin1/fi-latin9 maps. Please see the patches for more
> detailed description.

Applied! Thank you!

-- 
Rgrds, legion


