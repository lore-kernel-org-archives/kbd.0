Return-Path: <matthew@linuxfromscratch.org>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.8 required=5.0 tests=AWL,BAYES_00,
	RCVD_IN_DNSWL_LOW autolearn=ham version=3.2.5
MIME-Version: 1.0
Date: Sat, 28 Feb 2009 11:09:05 -0700
From: Matthew Burgess <matthew@linuxfromscratch.org>
To: kbd <kbd@lists.altlinux.org>
In-Reply-To: <49A78A87.3000900@gmail.com>
References: <49A78A87.3000900@gmail.com>
Message-ID: <e91be5679e9d5a90650faeb4107ad06d@quantum.linuxfromscratch.org>
X-Sender: matthew@linuxfromscratch.org
User-Agent: RoundCube Webmail/0.1b
Content-Type: multipart/mixed;
	boundary="=_a6d246d9668e9ffc3d7dc630457d7e44"
X-Mailman-Approved-At: Sat, 28 Feb 2009 21:18:42 +0300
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
X-List-Received-Date: Sat, 28 Feb 2009 18:09:20 -0000

--=_a6d246d9668e9ffc3d7dc630457d7e44
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

On Fri, 27 Feb 2009 09:39:03 +0300, Alexey Gladkov <gladkov.alexey@gmail.com> wrote:
> Matthew Burgess wrote:
>> On Thu, 12 Feb 2009 19:00:03 +0200, Lefteris Dimitroulakis
> <edimitro@tee.gr> wrote:
>>
>>> I don't see any problem so I am attaching newlat1-16.psfu with new
>>> mappings U+2010, U+2012, U+2013 and U+2212 to U+002d.
>>
>> For some reason, your newlat1-16.psfu didn't work for me (setfont
>> complained of bad input file size, psfgettable complained of bad magic
>> number).  I suspect this was just a download issue.  I followed your
> other
>> instructions and have managed to get it working with the font file (also
> at
>> http://www.linuxfromscratch.org/~matthew/lat1-16.psfu.gz).
>>
>> Alexey, is that file suitable for inclusion in kbd, or do you want a
>> patch against the 'psfgettable' for lat1-16?
> 
> I think patch is better.

OK, here's the patch against the output of
'pdfgettable lat1-16.psfu lat1-16.table.orig'

I've also added mappings for the 2 'quote' type characters that GCC
outputs in some of its warnings.

Regards,

Matt.
--=_a6d246d9668e9ffc3d7dc630457d7e44
Content-Transfer-Encoding: base64
Content-Type: text/x-diff; name="kbd-1.15-lat1_16_hyphen-1.patch"
Content-Disposition: attachment; filename="kbd-1.15-lat1_16_hyphen-1.patch"

NDNjNDMKPCAweDAyNwlVKzAwMjcKLS0tCj4gMHgwMjcJVSswMDI3IFUrMjAxOQo0OWM0OQo8IDB4
MDJkCVUrMDAyZAotLS0KPiAweDAyZAlVKzAwMmQgVSsyMDEwIFUrMjAxMiBVKzIwMTMgVSsyMjEy
CjEwMGMxMDAKPCAweDA2MAlVKzAwNjAKLS0tCj4gMHgwNjAJVSswMDYwIFUrMjAxOAo=
--=_a6d246d9668e9ffc3d7dc630457d7e44--


