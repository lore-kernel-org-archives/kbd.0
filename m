Return-Path: <felix.janda@posteo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.2 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL,
 RCVD_IN_DNSWL_LOW,RP_MATCHES_RCVD,SPF_PASS autolearn=ham autolearn_force=no
 version=3.4.0
Date: Sun, 9 Aug 2015 10:10:24 +0200
From: Felix Janda <felix.janda@posteo.de>
To: kbd@lists.altlinux.org
Message-ID: <20150809081024.GA623@nyan>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.23 (2014-03-12)
Subject: [kbd] Rename keymaps to have a unique name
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
X-List-Received-Date: Sun, 09 Aug 2015 08:13:11 -0000

Hello,

we ship several keymaps with identical names. This might lead to the
"wrong" keymap being loaded. Therefore at least Fedora[1] and Gentoo[2]
do the following renames:

mv dvorak/no.map dvorak/no-dvorak.map
mv fgGIod/trf.map fgGIod/trf-fgGIod.map
mv olpc/es.map olpc/es-olpc.map
mv olpc/pt.map olpc/pt-olpc.map
mv qwerty/cz.map qwerty/cz-qwerty.map

Here, the rename of pt.map is not strictly necessary and has only been
done for consistency. The others cover all conflicts.

I think we should rename these files but I'm not sure about some of
the new names. It would be more consistent to name the Norwegian map
dvorak-no.map. cz-qwerty.map looks good. For the rest it does not seem
to matter much whether to use a prefix or suffix.

Felix

[1]: https://bugzilla.redhat.com/show_bug.cgi?id=481674
[2]: https://bugs.gentoo.org/show_bug.cgi?id=293228

