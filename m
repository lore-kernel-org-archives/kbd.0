Return-Path: <jskarvad@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-7.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	LOCALPART_IN_SUBJECT, RCVD_IN_DNSWL_HI, SPF_HELO_PASS,
	SPF_PASS autolearn=ham version=3.2.5
Date: Mon, 10 Oct 2011 03:48:07 -0400 (EDT)
From: Jaroslav Skarvada <jskarvad@redhat.com>
To: kbd@lists.altlinux.org
Message-ID: <d6c36c03-81db-44da-88cc-bb16393aaad8@zmail07.collab.prod.int.phx2.redhat.com>
In-Reply-To: <4e91987dc0f88_cf8efca43c177@hb3xhf1.ch3.sourceforge.com.tmail>
Content-Type: multipart/mixed;
	boundary="=_b0716786-991e-482b-858a-3f15e4d7cce3"
MIME-Version: 1.0
X-Originating-IP: [10.34.24.56]
X-Mailer: Zimbra 7.1.2_GA_3268 (ZimbraWebClient - FF3.0 (Linux)/7.1.2_GA_3268)
Subject: [kbd] kbd: loadkeys -d doesn't work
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
X-List-Received-Date: Mon, 10 Oct 2011 07:48:19 -0000

--=_b0716786-991e-482b-858a-3f15e4d7cce3
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

The loadkeys -d doesn't work any more (kbd-1.15.3).
According to man and previous behaviour, I think it
should work. Possible fix is attached

regards

Jaroslav

--=_b0716786-991e-482b-858a-3f15e4d7cce3
Content-Type: text/x-patch; name=kbd-1.15.3-fix-load-defkeymap.patch
Content-Disposition: attachment; filename=kbd-1.15.3-fix-load-defkeymap.patch
Content-Transfer-Encoding: base64

ZGlmZiAtdXAga2JkLTEuMTUuMy9zcmMvbG9hZGtleXMuYy5vcmlnIGtiZC0xLjE1LjMvc3JjL2xv
YWRrZXlzLmMKLS0tIGtiZC0xLjE1LjMvc3JjL2xvYWRrZXlzLmMub3JpZwkyMDExLTA1LTA3IDIy
OjMzOjQyLjAwMDAwMDAwMCArMDIwMAorKysga2JkLTEuMTUuMy9zcmMvbG9hZGtleXMuYwkyMDEx
LTEwLTA5IDE0OjM0OjUyLjUzMzU0OTIxNSArMDIwMApAQCAtMjk1OCw3ICsyOTU4LDcgQEAgaW50
IG1haW4oaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkJY2xvc2UoZmQpOwogCX0KIAotCWZvciAo
aSA9IG9wdGluZDsgYXJndltpXTsgaSsrKSB7CisJZm9yIChpID0gb3B0aW5kOyBhcmd2W2ldIHx8
IG9wdGQ7IGkrKykgewogCQlGSUxFICpmOwogCQljaGFyICpldjsKIApAQCAtMjk3NCw2ICsyOTc0
LDcgQEAgaW50IG1haW4oaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkJaWYgKG9wdGQpIHsKIAkJ
CS8qIGZpcnN0IHJlYWQgZGVmYXVsdCBtYXAgLSBzZWFyY2ggc3RhcnRzIGluIC4gKi8KIAkJCW9w
dGQgPSAwOworCQkJaS0tOwogCQkJaWYgKChmID0gZmluZGZpbGUoREVGTUFQLCBkaXJwYXRoLCBz
dWZmaXhlcykpID09IE5VTEwpIHsKIAkJCQlmcHJpbnRmKHN0ZGVyciwgXygiQ2Fubm90IGZpbmQg
JXNcbiIpLCBERUZNQVApOwogCQkJCWV4aXQoRVhJVF9GQUlMVVJFKTsK

--=_b0716786-991e-482b-858a-3f15e4d7cce3--

