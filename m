Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
X-Originating-IP: [81.106.150.188]
X-Spam: 0
X-Authority: v=2.0 cv=UoM7rJMB c=1 sm=1 a=DGj713NdaxKrsjjgQne7PA==:17
	a=wom5GMh1gUkA:10 a=_Ul0H7u075QA:10 a=uObrxnre4hsA:10 a=NLZqzBF-AAAA:8
	a=LKcAMrORWhQA:10 a=pGLkceISAAAA:8 a=2FoYZv_P1uMetAGCzWcA:9
	a=QEXdDO2ut3YA:10
	a=MSl-tDqOz04A:10 a=BMm6arqwOicstMeuUwEA:9 a=e3xZQqpt7gsA:10
	a=yNF5O2K0svavm9BlRaAA:9 a=DGj713NdaxKrsjjgQne7PA==:117
Date: Fri, 20 Sep 2013 01:27:13 +0100
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
Message-ID: <20130920002712.GA18001@milliways>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nFreZHaLTZJo0R7j"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
User-Agent: Mutt/1.5.21 (2010-09-15)
Cc: kbd@lists.altlinux.org
Subject: [kbd] Test failures in kbd-2.0.0 on ppc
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
X-List-Received-Date: Fri, 20 Sep 2013 00:27:24 -0000


--nFreZHaLTZJo0R7j
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

 I'm in the middle of trying to build a new system on my old mac G5
(ppc64, but using linux32 to compile userspace) and the kbd tests
failed with:

Making check in tests
make[1]: Entering directory `/building/kbd-2.0.0/tests'
make  libkeymap-init libkeymap-kmap libkeymap-keys libkeymap-parse libkeymap-charset dumpkeys-fulltable dumpkeys-mktable dumpkeys-bkeymap
make[2]: Entering directory `/building/kbd-2.0.0/tests'
make[2]: `libkeymap-init' is up to date.
make[2]: `libkeymap-kmap' is up to date.
make[2]: `libkeymap-keys' is up to date.
make[2]: `libkeymap-parse' is up to date.
make[2]: `libkeymap-charset' is up to date.
sed \
	-e 's,2.0.0,2.0.0,g' \
	-e 's,@DATADIR@,.,g' \
	-e 's,@BUILDDIR@,.,g' \
	<dumpkeys-fulltable.in >./dumpkeys-fulltable
touch -r dumpkeys-fulltable.in ./dumpkeys-fulltable
chmod 755 ./dumpkeys-fulltable
sed \
	-e 's,2.0.0,2.0.0,g' \
	-e 's,@DATADIR@,.,g' \
	-e 's,@BUILDDIR@,.,g' \
	<dumpkeys-mktable.in >./dumpkeys-mktable
touch -r dumpkeys-mktable.in ./dumpkeys-mktable
chmod 755 ./dumpkeys-mktable
sed \
	-e 's,2.0.0,2.0.0,g' \
	-e 's,@DATADIR@,.,g' \
	-e 's,@BUILDDIR@,.,g' \
	<dumpkeys-bkeymap.in >./dumpkeys-bkeymap
touch -r dumpkeys-bkeymap.in ./dumpkeys-bkeymap
chmod 755 ./dumpkeys-bkeymap
make[2]: Leaving directory `/building/kbd-2.0.0/tests'
make  check-TESTS
make[2]: Entering directory `/building/kbd-2.0.0/tests'
Running suite(s): libkeymap
100%: Checks: 3, Failures: 0, Errors: 0
PASS: libkeymap-init
Running suite(s): libkeymap
100%: Checks: 2, Failures: 0, Errors: 0
PASS: libkeymap-kmap
Running suite(s): libkeymap
100%: Checks: 5, Failures: 0, Errors: 0
PASS: libkeymap-keys
Running suite(s): libkeymap
100%: Checks: 7, Failures: 0, Errors: 0
PASS: libkeymap-parse
Running suite(s): libkeymap
100%: Checks: 2, Failures: 0, Errors: 0
PASS: libkeymap-charset
PASS: dumpkeys-fulltable
failed
FAIL: dumpkeys-mktable
failed
FAIL: dumpkeys-bkeymap
=========================================
2 of 8 tests failed
Please report to gladkov.alexey@gmail.com
=========================================
make[2]: *** [check-TESTS] Error 1
make[2]: Leaving directory `/building/kbd-2.0.0/tests'
make[1]: *** [check-am] Error 2
make[1]: Leaving directory `/building/kbd-2.0.0/tests'
make: *** [check-recursive] Error 1

 This is with ./configure --prefix=/usr --disable-vlock
--enable-libkeymap (although I'm not quite sure what benefit
libkeymap actually provides).

 The temp.* files were still there, and cat'ing them has trashed
that tty on this old system, so .bz2 versions are attached.

 Still building the system (based on recent LFS), the machine is
horrendously slow so it's going to be a while before it (hopefully)
gets to a usable state.

ĸen
-- 
das eine Mal als Tragödie, dieses Mal als Farce

--nFreZHaLTZJo0R7j
Content-Type: application/octet-stream
Content-Disposition: attachment; filename="temp.lCPDUbQQc.bz2"
Content-Transfer-Encoding: base64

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
9hBkg9kMkL/xdyRThQkArkxVgA==

--nFreZHaLTZJo0R7j
Content-Type: application/octet-stream
Content-Disposition: attachment; filename="temp.w8HGLWAwv.bz2"
Content-Transfer-Encoding: base64

QlpoOTFBWSZTWSnduM0AB81/gX////////////////////+ABFAE+eZLGAGKgwAlQkhPTRGT
0IY0TI0aaYjJmj1NP9Samn6oTTaQ0YJhMMj1TEYaJieJ6mogwAAAAAAAAAACYAAAACMAATAA
JNKqaJoAmATAAAAEwARtT0ARgAAAAIaYBAgwAAAAAAAAAACYAAAACMAATAAFUgUCaGFPVPJh
TE0GgDQaP9VG9KH6o2U8oaAAAAAAAAaVylswXFQMJKkUUqGHigFkwRhAwJJCSUEFVXOhQmEw
JnwZDAAIBfDQbZjVxmBNEMRKBgKTRE5JbZ/2yZSxmOUTM5oMRrmc2zcM5yzdN0wKkLt1qkOL
uLmIRSJKyvVVevce92DgbvLjYkl+wdyJWSj0t/68v28sxrM2WynQhcnGZnZ2LVfhZwVrM+bn
yomguYsLBeQDgBXYSgG5KmqFQtqhy9WGvTDjgcmTVpDg8bVkDUHCGUOUGgOQNcO9DEHH5HQ8
vRzdWrocHQ8Xtn/GkZJst555556Miy9w8FwVfVGGZhDBfwZHBalaCy3vKtTkZmzSE5CQiAgE
1iEmHAZMjAYTAwIsJMdKwOJx7y2CnGbzLJIYjAYgBM5JjYy5iY2PStwYhDyOZkxs84UJM0wk
N2EYGRY3ohKA6MkUCSFpIjgyTHFLhnOfWvBhxBLw90J4g0skOfKIa2HwUyJSwHHODq8HP4qN
cvkki92OOetSeNK2QJk3UDJfChEwsGWBzg4gzoNi1q4ohXAGwSkGIKBULwSBjCRrYQriYDCv
IvWCSS8gxL5iX2BGDi11ew3MvDs5upq6vW4e1DZPPDa2oEgkvhtB1zQX30c2cQ6PT9GdIhSR
aWKQa04kSg0BMjaiIxhKrGljL5MvTmiMhJsmAMxlMLeN43DGc4zJm8cwzGwcw3zMa5nN05DO
b55hvmCCIuT8cbSw8rLy3ZrWta1uI1+O/MkzLs4CAnkBsG0bZAbhvG+TjdJxPLInk44T9HCQ
HEcR4JusyDf3pBTISkQnQdJ1EJ1naf4onYUSkR9GkUTuO87iEqFQi0KDIYWBr667k+4PcRaF
qBZUqTVqFSzS0tLS0tLSQQQQQQQQurNBBBBBBBBItqOjo6Ojo6XLly5cuXLlzcy3Lly5cuXL
l2HwEEjvzpdIKwKqpSSoFZnX2lFKhYsWrQpS04oWCioWsTqFYrYsWpQoUpQoToFChMKUKFAp
QoToFChMJkyYTJkwmTJhOaYSkARYiVttW2tbbVtqqq2221tbbbbbbbbbbbbbbbRRFRYztCIi
IiIiIiIiIiMVVYiMViIiIiIiIiIiIiUqoooyn70phUoiImdpRERERERM41VXLpRGfg0ERERE
RERERETM0pkCqiyKf+LuSKcKEgU7txmg

--nFreZHaLTZJo0R7j--

