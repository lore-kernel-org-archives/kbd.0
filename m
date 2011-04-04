Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.8 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4D99DA77.8060408@gmail.com>
Date: Mon, 04 Apr 2011 18:49:27 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.16pre) Gecko/20110308 Lightning/1.0b3pre
	Thunderbird/3.1.10pre
MIME-Version: 1.0
To: Dustin Kirkland <kirkland@ubuntu.com>
References: <AANLkTinA-dur8+mqEpMLHorD-OOPCJZiDTk3fO+X68Op@mail.gmail.com>	<AANLkTi=pvp8zcCLEvwTuFE3EMmavA4OPD6Pi-exHWBax@mail.gmail.com>	<4D966218.1000909@gmail.com>	<BANLkTinW4DQpVTWNqHv2StnJDEnvXPAbBw@mail.gmail.com>	<4D99D1B4.1070303@gmail.com>
	<BANLkTikH3OJJK89aJ_82L23mSq+2L75vjA@mail.gmail.com>
In-Reply-To: <BANLkTikH3OJJK89aJ_82L23mSq+2L75vjA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Cc: Seth Forshee <seth.forshee@canonical.com>,
	Michael Schutte <michi@debian.org>,
	Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] Feature Request: add the setvtrgb utility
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
X-List-Received-Date: Mon, 04 Apr 2011 14:49:38 -0000

04.04.2011 18:24, Dustin Kirkland wrote:
>> Historically, all authors are listed in the COPYING. Of course, I have
>> listed you among the authors. Look at my commit.
>>
>> Is it ok for you ?
> 
> Looks good!  Thanks so much for being a great upstream, reviewing,
> rewriting, and accepting this upstream in such a timely manner ;-)
> 
> Do you have any roadmap or schedule for the next kbd release that
> would include this utility?

I'd really like to solve the problem of duplication of names of files
in directories (it's the goal for 1.6). I am currently working on
optimizing loadkeys. If you need this utility I can do an 1.15.3
release. But I need help to test the refs/heads/loadkeys branch.

-- 
Rgrds, legion


