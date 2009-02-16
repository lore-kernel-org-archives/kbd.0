Return-Path: <matthew@linuxfromscratch.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.8 required=5.0 tests=AWL,BAYES_00,
	RCVD_IN_DNSWL_LOW autolearn=ham version=3.2.5
MIME-Version: 1.0
Date: Mon, 16 Feb 2009 16:50:43 -0700
From: Matthew Burgess <matthew@linuxfromscratch.org>
To: edimitro@tee.gr
In-Reply-To: <200902121900.03293.edimitro@tee.gr>
References: <200902121900.03293.edimitro@tee.gr>
Message-ID: <9f4dcca5e71f960b98653ae5380e647d@quantum.linuxfromscratch.org>
X-Sender: matthew@linuxfromscratch.org
User-Agent: RoundCube Webmail/0.1b
Content-Type: multipart/mixed;
	boundary="=_9f19a9b6cc1f7b957bbce63d14a9d212"
X-Mailman-Approved-At: Tue, 17 Feb 2009 02:55:47 +0300
Cc: kbd@lists.altlinux.org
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
X-List-Received-Date: Mon, 16 Feb 2009 23:51:03 -0000

--=_9f19a9b6cc1f7b957bbce63d14a9d212
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

On Thu, 12 Feb 2009 19:00:03 +0200, Lefteris Dimitroulakis <edimitro@tee.gr> wrote:

> I don't see any problem so I am attaching newlat1-16.psfu with new
> mappings U+2010, U+2012, U+2013 and U+2212 to U+002d.

For some reason, your newlat1-16.psfu didn't work for me (setfont
complained of bad input file size, psfgettable complained of bad magic
number).  I suspect this was just a download issue.  I followed your other
instructions and have managed to get it working with the font file (also at
http://www.linuxfromscratch.org/~matthew/lat1-16.psfu.gz).

Alexey, is that file suitable for inclusion in kbd, or do you want a patch against
the 'psfgettable' for lat1-16?

Thanks for you help!

Matt.
--=_9f19a9b6cc1f7b957bbce63d14a9d212
Content-Transfer-Encoding: base64
Content-Type: application/x-gzip; name="lat1-16.psfu.gz"
Content-Disposition: attachment; filename="lat1-16.psfu.gz"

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
--=_9f19a9b6cc1f7b957bbce63d14a9d212--


