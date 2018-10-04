Return-Path: <erlendpe@online.no>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
X-Auth: erlendpe
Message-ID: <1538680756.26976.9.camel@online.no>
From: "Erlend Pedersen :." <erlendpe@online.no>
To: kbd@lists.altlinux.org
Date: Thu, 04 Oct 2018 21:19:16 +0200
Content-Type: multipart/mixed; boundary="=-XqrXqisgk+WS9bg9LDBm"
X-Mailer: Evolution 3.26.5 
Mime-Version: 1.0
X-Scanned-By: MIMEDefang 2.78
Subject: [kbd] While we're on norwegian keymaps: prefer qwerty keymap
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
X-List-Received-Date: Thu, 04 Oct 2018 23:11:05 -0000


--=-XqrXqisgk+WS9bg9LDBm
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Hi!

Both the dvorak and qwerty norwegian maps are in files named "no.map".
In NixOS, this clash yields me the dvorak map instead of the qwerty one
when I specify a "no" keymap. I can tell you that makes supplying a very long password for decrypting har drives very interesting for a poor qwerty keyboard user! :)

I suspect most distros just quietly rename the dvorak/no.map file to
keep it from causing problems. Perhaps the problematic keymap could be
renamed here, at the source, instead?

Attached is a trivial patch against master.

-- 
Erlend Pedersen :. <erlendpe@online.no>

--=-XqrXqisgk+WS9bg9LDBm
Content-Disposition: attachment;
	filename*0=0001-Renamed-dvorak-no-keymap-to-avoid-shadowing-qwerty-n.pat;
	filename*1=ch
Content-Type: text/x-patch;
	name="0001-Renamed-dvorak-no-keymap-to-avoid-shadowing-qwerty-n.patch";
	charset="UTF-8"
Content-Transfer-Encoding: base64

RnJvbSAyNzNjM2NlMDljZWZiYzFhZDliNWMzMzdlNzc0OWFmODQ5NTE0MmZmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBFcmxlbmQgUGVkZXJzZW4gPGVybGVuZHBlQG9ubGluZS5ubz4K
RGF0ZTogRnJpLCAxIERlYyAyMDE3IDIzOjUxOjE0ICswMTAwClN1YmplY3Q6IFtQQVRDSF0gUmVu
YW1lZCBkdm9yYWsvbm8ga2V5bWFwIHRvIGF2b2lkIHNoYWRvd2luZyBxd2VydHkvbm8uCgpSZW5h
bWVkIGRhdGEva2V5bWFwcy9pMzg2L2R2b3Jhay9uby5tYXAgdG8ga2VlcCBpdCBmcm9tIGJlaW5n
IGxvYWRlZAp3aGVuIHRoZSB1c2VyIHdhbnRzIHRoZSAibm8iIChxd2VydHkpIGtleW1hcC4gQWRk
ZWQgYSAiZHZvcmFrLSIKcHJlZml4LCBtYWtpbmcgaXQgc2ltaWxhciB0byB0aGUgb3RoZXIgZHZv
cmFrIGtleW1hcHMuCi0tLQogZGF0YS9rZXltYXBzL2kzODYvZHZvcmFrL3tuby5tYXAgPT4gZHZv
cmFrLW5vLm1hcH0gfCAwCiAxIGZpbGUgY2hhbmdlZCwgMCBpbnNlcnRpb25zKCspLCAwIGRlbGV0
aW9ucygtKQogcmVuYW1lIGRhdGEva2V5bWFwcy9pMzg2L2R2b3Jhay97bm8ubWFwID0+IGR2b3Jh
ay1uby5tYXB9ICgxMDAlKQoKZGlmZiAtLWdpdCBhL2RhdGEva2V5bWFwcy9pMzg2L2R2b3Jhay9u
by5tYXAgYi9kYXRhL2tleW1hcHMvaTM4Ni9kdm9yYWsvZHZvcmFrLW5vLm1hcApzaW1pbGFyaXR5
IGluZGV4IDEwMCUKcmVuYW1lIGZyb20gZGF0YS9rZXltYXBzL2kzODYvZHZvcmFrL25vLm1hcApy
ZW5hbWUgdG8gZGF0YS9rZXltYXBzL2kzODYvZHZvcmFrL2R2b3Jhay1uby5tYXAKLS0gCjIuMTgu
MAoK


--=-XqrXqisgk+WS9bg9LDBm--


