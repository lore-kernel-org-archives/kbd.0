Return-Path: <felix.janda@posteo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,T_RP_MATCHES_RCVD
 autolearn=ham autolearn_force=no version=3.4.1
Date: Tue, 26 Apr 2016 18:13:03 +0200
From: Felix Janda <felix.janda@posteo.de>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20160426161303.GA22703@nyan>
References: <571F5705.1090200@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <571F5705.1090200@redhat.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
Subject: Re: [kbd] Man pages and usage messages review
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
X-List-Received-Date: Tue, 26 Apr 2016 16:13:53 -0000

Vitezslav Crhonek wrote:
> I reviewed consistency of man pages and usage messages in almost all
> utilities shipped within kbd. Patch attached.
> 
> Best regards,
> Vitezslav Crhonek

Thanks for your work!

I think that there can be even more consistency:

$ grep ' version' kbd-documentation-consistency.patch | grep -v usage
+Prints the program's version number and exits.
+Prints version number and exits.
+prints its version number and exits.
+prints version and exits.
 Display a version number and exit.
+Display a version number and exit.
+Prints version and exists.
 the option \-V prints the program version number.
+       -V --version        display version\n\
+                 "   -V                   display program version\n"),
+                         "  -V --version       display version\n"),
+               "   -V     prints version and exits\n"
+                 " -V --version    Print version and exit.\n"
+"      -V --version    display version\n"


Felix

