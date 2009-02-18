Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,SPF_NEUTRAL
	autolearn=no version=3.2.5
Message-ID: <499C7C11.3040801@gmail.com>
Date: Thu, 19 Feb 2009 00:22:25 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; ru;
	rv:1.8.1.18) Gecko/20081202 Thunderbird/2.0.0.18 Mnenhy/0.7.5.0
MIME-Version: 1.0
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <200902121900.03293.edimitro@tee.gr>
	<9f4dcca5e71f960b98653ae5380e647d@quantum.linuxfromscratch.org>
In-Reply-To: <9f4dcca5e71f960b98653ae5380e647d@quantum.linuxfromscratch.org>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] kbd-1.15 lat1-16 font issues with groff-1.20.1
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
X-List-Received-Date: Wed, 18 Feb 2009 21:22:29 -0000

Matthew Burgess wrote:
> On Thu, 12 Feb 2009 19:00:03 +0200, Lefteris Dimitroulakis <edimitro@tee.gr> wrote:
> 
>> I don't see any problem so I am attaching newlat1-16.psfu with new
>> mappings U+2010, U+2012, U+2013 and U+2212 to U+002d.
> 
> For some reason, your newlat1-16.psfu didn't work for me (setfont
> complained of bad input file size, psfgettable complained of bad magic
> number).  I suspect this was just a download issue.  I followed your other
> instructions and have managed to get it working with the font file (also at
> http://www.linuxfromscratch.org/~matthew/lat1-16.psfu.gz).
> 
> Alexey, is that file suitable for inclusion in kbd, or do you want a patch against
> the 'psfgettable' for lat1-16?

I think patch is better.

-- 
Rgrds, legion


