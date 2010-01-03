Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: *
X-Spam-Status: No, score=1.3 required=5.0 tests=BAYES_00,FH_DATE_PAST_20XX,
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4B3FE26A.2070002@gmail.com>
Date: Sun, 03 Jan 2010 03:18:50 +0300
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.1.6pre) Gecko/20091129 Lightning/1.0b1pre
	Thunderbird/3.0.1pre
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <1262450081-7229-2-git-send-email-michi@uiae.at>
In-Reply-To: <1262450081-7229-2-git-send-email-michi@uiae.at>
X-Enigmail-Version: 0.97a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: [kbd] [PATCH] vcstime: Use either /dev/vcs[a] or /dev/vcs[a]0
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
X-List-Received-Date: Sun, 03 Jan 2010 00:19:14 -0000

On 02.01.2010 19:34, Michael Schutte wrote:
> Make vcstime work on all systems by considering both /dev/vcs and
> /dev/vcs0 to hold the console memory for the current VT.

Applied, thanks!

-- 
Rgrds, legion


