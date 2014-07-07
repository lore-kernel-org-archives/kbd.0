Return-Path: <vcrhonek@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on
	sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-8.1 required=5.0 tests=AWL, BAYES_00,
	RCVD_IN_DNSWL_HI, 
	SPF_HELO_PASS,SPF_PASS autolearn=ham version=3.2.5
Message-ID: <53BAA58A.8010506@redhat.com>
Date: Mon, 07 Jul 2014 15:50:02 +0200
From: Vitezslav Crhonek <vcrhonek@redhat.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.6.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <53B5DC70.1060203@gmail.com>
In-Reply-To: <53B5DC70.1060203@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.24
Subject: Re: [kbd] [ANNOUNCE] kbd-2.0.2-rc2 (release candidate)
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
X-List-Received-Date: Mon, 07 Jul 2014 13:50:19 -0000

Hi,

Seems to work fine, no regression noticed.

Best regards,
Vitezslav Crhonek


On 07/04/2014 12:42 AM, Alexey Gladkov wrote:
> kbd 2.0.2 Release Notes
> ==========================
> 
> The kbd-2.0.2-rc2 is available at
> 
> ftp://ftp.altlinux.org/pub/people/legion/kbd/
> ftp://ftp.kernel.org/pub/linux/utils/kbd/
> 
> Git repository:
> 
> git://git.altlinux.org/people/legion/packages/kbd.git
> git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git
> 
> Feedback and bug reports, as always, are welcomed.
> 
> Changelog
> ----------
> 
> Aaro Koskinen (1):
>       libkeymap: fix kmap on big-endian machines
> 
> Alexey Gladkov (17):
>       Add lk_fpopen
>       Fix runtime warinings
>       Add functions to get the total number of elements
>       Add functions to convert ksyms
>       docs: Add header for libkeymap
>       eurlatgr - new Linux console font
>       Hide syms array
>       Add information about the total number of elements
>       Change lk_add_diacr declaration
>       Add function to obtain items from the diacritical table
>       Change the API for working with the diacritical table
>       Change API for working with list of functions
>       Add functions to check diacr/func existance
>       Add pancyrillic font
>       Add license block
>       po: Update translations (from translationproject.org)
>       Set 2.0.2-rc2 version
> 
> Benno Schulenberg (3):
>       Add a missing word to an error message.
>       Add the handling of plurals to the extraction of translatable
> strings.
>       Properly pluralize some progress messages.
> 
> Dmitry V. Levin (3):
>       vlock: implement PAM account and password management
>       vlock: rename ERROR_TIMEOUT macro to LONG_DELAY
>       vlock: introduce short delays after non-fatal PAM errors
> 
> Dāvis (1):
>       Added Latvian keymap
> 
> Marko Myllynen (7):
>       Add README.eurlatgr
>       eurlatgr: fix U+2191 / U+2192
>       eurlatgr: readd accidentally dropped remappings
>       Remove old and obsolete fi.map
>       Add new fi.map combining fi-latin1 and fi-latin9
>       Remove now redundant fi-latin1 and fi-latin9 maps
>       eurlatgr: add U+27E8/U+27E9 for man(1)
> 
> Mike Frysinger (1):
>       libkeymap: include stdarg.h where used
> 


