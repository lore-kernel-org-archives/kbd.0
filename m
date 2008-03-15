Return-Path: <roman.kyrylych@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.3 (2007-08-08) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.3 required=5.0 tests=BAYES_00 autolearn=ham
	version=3.2.3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=WFR2M8E2APIx6q14dopufGokYGLQhybnPYvkCXBmllo=;
	b=PH8dSLeQlFBe5wpgJqJznZ4o1sqp+LNm0nhVyX/wSsibA+walpadw5IctbaLlFcGQCaArL+gn7AHCxshjgecpEyDhNKJwrx93/w5KZVk7vutg++WZEtgTRj7c5DgZg1jOIXRYCJalBYwZQaKyt8WguTDeop2fNGiUKiPsrmTpow=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=sJJzf+FF6T80/GuRLYj3/o3AkT/goOgRAEZEQFN7qgr9v239xcnXObzN7xiUhUwoJoMx3PdHmJ8rYy7mdt2R84yYHZBnl+M4GIng+ocR6Qeavfn5sidn5LqFHU5TwPHqTJRXkmyoEpKQ8yek6uQh3i3YVBPiSdr6islzSJRovvw=
Message-ID: <577f15290803151142r48ac25cdr3449f3f7bc9a8ad2@mail.gmail.com>
Date: Sat, 15 Mar 2008 20:42:03 +0200
From: "Roman Kyrylych" <roman.kyrylych@gmail.com>
To: kbd@lists.altlinux.org
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_7198_31461377.1205606523835"
Subject: [kbd]  duplicate filenames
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
X-List-Received-Date: Sat, 15 Mar 2008 18:42:11 -0000

------=_Part_7198_31461377.1205606523835
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline

SGkhCgpJJ3ZlIGZvdW5kIHRoYXQgc29tZSBrZXltYXBzJyB2YXJpYW50cyBoYXZlIHRoZSBzYW1l
IGZpbGVuYW1lLgpUaGlzIGlzIHZlcnkgYmFkLCBiZWNhdXNlIGRvaW5nIGxvYWRrZXlzIGVzLCBm
b3IgZXhhbXBsZSwgd2lsbCBsb2FkCm9scGMgdmFyaWFudCB3aGljaCBpcyBub3Qgd2hhdCA5OSw5
OSUgb2YgdXNlcnMgbmVlZC4gOy0pCgokIC4vZmluZC1kdXBsaWNhdGUtbmFtZXMuc2gKL3Vzci9z
aGFyZS9rYmQva2V5bWFwcy9pMzg2L2R2b3Jhay9uby5tYXAuZ3oKL3Vzci9zaGFyZS9rYmQva2V5
bWFwcy9pMzg2L2ZnR0lvZC90cmYubWFwLmd6Ci91c3Ivc2hhcmUva2JkL2tleW1hcHMvaTM4Ni9v
bHBjL2VzLm1hcC5negovdXNyL3NoYXJlL2tiZC9rZXltYXBzL2kzODYvcXdlcnR5L2VzLm1hcC5n
egovdXNyL3NoYXJlL2tiZC9rZXltYXBzL2kzODYvcXdlcnR5L25vLm1hcC5negovdXNyL3NoYXJl
L2tiZC9rZXltYXBzL2kzODYvcXdlcnR5L3RyZi5tYXAuZ3oKClBsZWFzZSBhcHBseSB0aGUgcGF0
Y2ggYXR0YWNoZWQgYmVsb3cuCgotLSAKUm9tYW4gS3lyeWx5Y2ggKNCg0L7QvNCw0L0g0JrQuNGA
0LjQu9C40YcpCg==
------=_Part_7198_31461377.1205606523835
Content-Type: application/x-sh; name=find-duplicate-names.sh
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fduil8ot
Content-Disposition: attachment; filename=find-duplicate-names.sh

IyEvYmluL2Jhc2gKCnBhdGhsaXN0PSIkKGZpbmQgL3Vzci9zaGFyZS9rYmQva2V5bWFwcyAtdHlw
ZSBmKSIKZmlsZWxpc3Q9KCQoZmluZCAvdXNyL3NoYXJlL2tiZC9rZXltYXBzIC10eXBlIGYgfCBz
ZWQgJ3N8LiovfHxnJykpCgooCmZvciBmaWxlIGluICR7ZmlsZWxpc3RbQF19OyBkbwogICAgaWYg
WyAkKGVjaG8gIiRwYXRobGlzdCIgfCBncmVwIC1lICJcLyRmaWxlXCQiIHwgd2MgLWwpIC1ndCAx
IF07IHRoZW4KICAgICAgICBlY2hvICIkKGVjaG8gIiRwYXRobGlzdCIgfCBncmVwIC1lICJcLyRm
aWxlXCQiKSIKICAgIGZpCmRvbmUKKSB8IHNvcnQgLXUK
------=_Part_7198_31461377.1205606523835--

