Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_PASS autolearn=no version=3.2.5
Date: Sun, 29 Aug 2010 23:52:16 +0100
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20100829225216.GA6462@deepthought>
References: <1282773735.2037.32.camel@nicolas-eisti>
	<4C7A4CA2.9040803@gmail.com>
	<1283104206.2052.42.camel@nicolas-home>
	<20100829213733.GA5127@deepthought>
	<1283121148.6204.15.camel@nicolas-home>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1283121148.6204.15.camel@nicolas-home>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-Cloudmark-Analysis: v=1.1 cv=DhNl2YeytwJssBBGe49HJX82LNDFEEVkpVB34RXKaPo=
	c=1 sm=0 a=K5LYIrkJ63kA:10 a=IkcTkHD0fZMA:10 a=8pif782wAAAA:8
	a=IIrRMOY1v-UECVa6n-oA:9 a=VYBV3-OnQoH0eQNX3YoA:7
	a=NxW9xm430LtJ_xMRZC_cCR312wIA:4 a=QEXdDO2ut3YA:10
	a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
Subject: Re: [kbd] Please support narrow no-break space (U+202F)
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
X-List-Received-Date: Sun, 29 Aug 2010 22:52:24 -0000

On Mon, Aug 30, 2010 at 12:32:28AM +0200, Nicolas Delvaux wrote:
>=20
> Indeed, it's logical, thanks.
>=20
> As a side note to this "feature request", there is other Unicode spaces
> you might want to support: http://en.wikipedia.org/wiki/Space_%
> 28punctuation%29#Table_of_spaces
> I let you see, personally I just need narrow non-break spaces. ;-)
>=20
> Nicolas

 As a side-note to the request, you can change your local psfu fonts
using psftools (from freshmeat if your distro doesn't supply it):
txt2psf to reproduce the font in a text form ('-' for blank pixels,
'#' for lit pixels),

 edit it to add more characters to the space glyph - e.g.

Unicode: [00000020];[000000a0];[0000202f];

 (to add U+202f to an existing U+00a0).

 and then txt2psf to convert the altered file to a psfu font.

 I was interested to see your request, and _surprised_ that you have
this character mapped on your keyboard.  I thought people would just
type a regular space - shows how little I know.

=C4=B8en
--=20
das eine Mal als Trag=C3=B6die, das andere Mal als Farce

