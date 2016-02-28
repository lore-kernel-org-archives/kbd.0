Return-Path: <felix.janda@posteo.de>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.2 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL,
 RCVD_IN_DNSWL_LOW,RCVD_IN_MSPIKE_H3,RCVD_IN_MSPIKE_WL,RP_MATCHES_RCVD,
 SPF_PASS autolearn=ham autolearn_force=no version=3.4.0
Date: Sun, 28 Feb 2016 09:53:24 +0100
From: Felix Janda <felix.janda@posteo.de>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20160228085324.GA340@nyan>
References: <CAA0fXPuV2x=9bzhWvguyQFC7sHkLbtsFzgmxc_+z=SBbK4pKhw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA0fXPuV2x=9bzhWvguyQFC7sHkLbtsFzgmxc_+z=SBbK4pKhw@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
Subject: Re: [kbd] problem with resizecons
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
X-List-Received-Date: Sun, 28 Feb 2016 08:58:07 -0000

Rm Beer wrote:
> # resizecons 80x25
> cannot find videomode file 80x25
> # resizecons -lines 25
> ( wrong monitor figure in the screen by 16#x25 )
> 
> i can't configure the resolution screen to 80x25. What file of videomode
> needed? not understand.
> 
> Also, not have the "restoretextmode" command that figure in the several
> webs and the man page of resizecons in the SEE ALSO section.
> 
> the version of kbd that use is 2.0.3
> the machine is i686

Please read the manpage carefully. As it says, you first need to
install svgalib in order to get restoretextmode. resizecons is looking
for a file "80x25" which should be created with restoretextmode first.

Felix

