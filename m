Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.8 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4D9CE36A.7060002@gmail.com>
Date: Thu, 07 Apr 2011 02:04:26 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.16pre) Gecko/20110308 Lightning/1.0b3pre
	Thunderbird/3.1.10pre
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <20110405175316.GA2464@zod.rchland.ibm.com>
In-Reply-To: <20110405175316.GA2464@zod.rchland.ibm.com>
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Cc: Josh Boyer <jwboyer@linux.vnet.ibm.com>
Subject: Re: [kbd] unicode_start and hvc consoles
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
X-List-Received-Date: Wed, 06 Apr 2011 22:04:34 -0000

05.04.2011 21:53, Josh Boyer wrote:
> Do you know of a valid reason the /dev/hvc0 would be excluded, or is
> this simple a case of someone not reporting the issue as of yet.  I
> would appreciate any thoughts you have.  Please CC me on reply.

Nobody has reported this issue yet.

Will be enough to add /dev/hvc[0-9]* to the list?

-- 
Rgrds, legion


