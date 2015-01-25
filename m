Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: ***
X-Spam-Status: No, score=4.0 required=5.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_ADSP_CUSTOM_MED, DNS_FROM_AHBL_RHSBL, FREEMAIL_FROM,
	NML_ADSP_CUSTOM_MED, 
	SPF_SOFTFAIL autolearn=no autolearn_force=no version=3.4.0
Message-ID: <54C4D7FA.8050400@gmail.com>
Date: Sun, 25 Jan 2015 14:48:10 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <87388ojsp7.fsf@gmx.com>
In-Reply-To: <87388ojsp7.fsf@gmx.com>
OpenPGP: id=4CFFD434;
	url=http://pgp.mit.edu:11371/pks/lookup?op=vindex&fingerprint=on&search=0xA45ABA544CFFD434
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] man page keymaps(5)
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
X-List-Received-Date: Sun, 25 Jan 2015 14:48:14 -0000

10.12.2014 02:42, Álvar Ibeas пишет:
> Hello,
> 
> In the man page keymaps(5), there is a table with numbers in the second
> column with an appearance somehow odd. It is due to the macro '.TP'
> (which I think is commonly used to create indented paragraphs) and the
> presence of trailing spaces in the first rows (but not in the last two),
> needed to get the column aligned.
> 
> The attached patch renders the table with tabs instead.

Your patch makes invisible string before this table ("Each of these
modifiers has an associated weight of power of two according to the
following table").

Applied with little changes.

-- 
Rgrds, legion


