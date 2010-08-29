Return-Path: <zarniwhoop@ntlworld.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_PASS autolearn=no version=3.2.5
Date: Sun, 29 Aug 2010 22:37:34 +0100
From: Ken Moffat <zarniwhoop@ntlworld.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20100829213733.GA5127@deepthought>
References: <1282773735.2037.32.camel@nicolas-eisti>
	<4C7A4CA2.9040803@gmail.com>
	<1283104206.2052.42.camel@nicolas-home>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1283104206.2052.42.camel@nicolas-home>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-Cloudmark-Analysis: v=1.1 cv=3ENABmdyEd/Fm7fR7+mZIuMDn6+IErAeEhlfWBImZFk=
	c=1 sm=0 a=K5LYIrkJ63kA:10 a=IkcTkHD0fZMA:10
	a=Ov4K6bNZiqrNrVGP8MkA:9 a=z-g6r-mJNLhYRLUxo1kA:7
	a=3hkNqX8yq_rBdcmabvmnOXRb0pMA:4 a=QEXdDO2ut3YA:10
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
X-List-Received-Date: Sun, 29 Aug 2010 21:37:44 -0000

On Sun, Aug 29, 2010 at 07:50:06PM +0200, Nicolas Delvaux wrote:
>=20
> Of course it would be better if nnbsp were at least "unbreakable" but,
> with the current kbd, even non-break spaces break (because they are
> mapped to 0x20). Perhaps this is by design, I don't know.
>=20
 The console fonts run in a tty.  I think the appropriate
description might be "what you ask for is what you get".

 If you are looking at html in a browser, the browser makes decisions
about how to process the nbsp entity.  But for plain text, you get
what the current font produces for that character.  The font doesn't
add a linefeed of its own accord - long lines just appear to wrap onto
the next line of the screen.

=C4=B8en
--=20
das eine Mal als Trag=C3=B6die, das andere Mal als Farce

