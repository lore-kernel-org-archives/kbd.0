Return-Path: <awilliam@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-6.5 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL,
 RCVD_IN_DNSWL_HI,RP_MATCHES_RCVD,SPF_HELO_PASS,SPF_PASS autolearn=ham
 autolearn_force=no version=3.4.0
Message-ID: <1438726577.3435.7.camel@redhat.com>
From: Adam Williamson <awilliam@redhat.com>
To: kbd@lists.altlinux.org
Date: Tue, 04 Aug 2015 15:16:17 -0700
Organization: Red Hat
Content-Type: text/plain; charset="UTF-8"
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.23
X-Mailman-Approved-At: Wed, 05 Aug 2015 13:18:31 +0300
Cc: mfabian@redhat.com
Subject: [kbd] eurlatgr uses different glyph for ' (single quote) than
 latarcyrheb-sun16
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
X-List-Received-Date: Tue, 04 Aug 2015 22:16:26 -0000

Hi, folks. Per 
https://fedoraproject.org/wiki/Changes/NewDefaultConsoleFont -
"eurlatgr is based on latarcyrheb-sun16 so the typeface does not
change" - it sounds like eurlatgr is intended to have the same
appearance as latarcyrheb-sun16 for characters they share in common,
but in fact there seems to be at least one noticeable difference: the
single quote character ('). In eurlatgr it's a straight, vertical line;
in latarcyrheb-sun16 (and the qemu firmware font, for whatever that's
worth...) it's a curl, like a comma.

It's easy to see this: just type a ' in a console and flip between
eurlatgr and latarcyrheb-sun16 .

I noticed this because we've been implementing some Fedora tests using
openQA, SUSE's screenshot-match-based automated test framework, and one
of the tests we use matches against a string with a ' in it on a
console. For $BORING_REASONS the font used wound up being eurlatgr in
some tests I was running and the qemu console font in others, so the
match failed sometimes.

Thanks!
-- 
Adam Williamson
Fedora QA Community Monkey
IRC: adamw | Twitter: AdamW_Fedora | XMPP: adamw AT happyassassin . net
http://www.happyassassin.net


