Return-Path: <andrey.aleksandrovich@googlemail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.7 required=5.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID, DKIM_VALID_AU, FREEMAIL_FROM, FREEMAIL_REPLY,
	RCVD_IN_DNSWL_LOW, RCVD_IN_MSPIKE_H3, RCVD_IN_MSPIKE_WL,
	SPF_PASS autolearn=no autolearn_force=no version=3.4.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=CQVOtsgOkXyGosS00yR3D4+G/nXLRsE0hwu/WuY9/bE=;
	b=fOgBx5ors0E0QTibmqnCYpKWszkdN+K+NxLDNVkiBqt7ToENXxKuQjlN/DETb4DP6u
	/CE5OeD3pZDJqUT5ytW4uV7i1uinRVg+t3m4jsrXR460AP127Qh2FIyh9tXs1cLY4bjk
	GDv/X0xOiH9QvDemKQbH1+vY9/qYiKBjOx112V8K5XhvfBCsJAtfuM8F7iAKixnfrZ9u
	X8lsOp1ygYxBA9zFwrlyXySjHFe/Ojv4K3IxzfTUBqm+jvchXtrmxiYO8IJaHWLRlJXb
	pNCSs751Vb9HnEltZdHR4pnm1SK1LsZ/YwmmGOak7B2vRAuSCjYJG4Z9lv4/OjG9ghXL
	5mXQ==
MIME-Version: 1.0
X-Received: by 10.220.144.10 with SMTP id x10mr3831491vcu.42.1407247765589;
	Tue, 05 Aug 2014 07:09:25 -0700 (PDT)
Date: Tue, 5 Aug 2014 17:09:25 +0300
Message-ID: <CAPGkfYEYES_VmCOYsre=7BwUcMwRGccZXcQfFFOy+4RWT-1Yxw@mail.gmail.com>
From: Andrey Aleksandrovich <andrey.aleksandrovich@googlemail.com>
To: kbd@lists.altlinux.org
Content-Type: multipart/mixed; boundary=047d7b3436822dd49a04ffe26782
X-Mailman-Approved-At: Tue, 05 Aug 2014 18:30:35 +0400
Subject: [kbd] Pancyrillic - new console font,
	which contains ALL cyrillic symbols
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
X-List-Received-Date: Tue, 05 Aug 2014 14:09:34 -0000

--047d7b3436822dd49a04ffe26782
Content-Type: text/plain; charset=UTF-8

Hello All,
I present you new console font, which contains all cyrillic characters
(including old-world symbols, such as yat, fita, izhitsa, us, ...and
so on).

PANCYRILLIC
;; This is a 512 characters screen font
;; complete with the Unicode translation map
;;
;; contains all Cyrillic characters
;; as defined by the Unicode standard 2.3.0
;;
;; mapping:
;; U+0400 - U+04FF => 100 - 1FF
;; U+0500 - U+052F => 080 - 0AF
;;
;; The following codepages are fully supported:
;; iso8859-5, koi8-r, koi8-u, cp866, ruscii,
;; cp1251, MacCyrillic
;;
;; (C) 2002 by Andrey V. Lukyanov
;; e-mail: land@long.yar.ru
;; started 2002-10-03
;; ===================================================
;; The author grants permission for unlimited, free of charge, use and
;; distribution of these fonts, as well as for their inclusion in any other
;; software packages.
;;
;; It is also permitted to modify these fonts and to derive new fonts from
;; them.
;;
;; The author gives no warranties whatsoever regarding the use of this
;; font, not even the implied warranty of its suitability for a particular
;; purpose.
;; ===================================================
;; Some changes in the shapes of letters made by sspphheerraa
;; (sspphheerraa@yahoo.com), last modified 2014-08-01
;; ===================================================

Source code: http://bpaste.net/show/561516/

I hope you enjoy, and it will be added to new version of kbd release.

--047d7b3436822dd49a04ffe26782
Content-Type: application/x-gzip; name="pancyrillic-f16.psfu.gz"
Content-Disposition: attachment; filename="pancyrillic-f16.psfu.gz"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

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
--047d7b3436822dd49a04ffe26782--

