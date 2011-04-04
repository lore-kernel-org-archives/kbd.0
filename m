Return-Path: <dustin.kirkland@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	RCVD_IN_DNSWL_LOW,SPF_PASS autolearn=no version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=UvOktEaAvToTJk0fbsgYZAu0rz3QNhXWrXAmUl1Zgzw=;
	b=q9JqJ++NkImtcezKSqMxduddgD53NGCDhzT+SF31Ow8MeMZCaTdFTgbeyAGdn+nypn
	LsMJxfhDDQlrISEPIoDcC/jRB82pDgXJEYPxFTG8Hd/ihfNssJz4r6fNnSLFJvy3D6AF
	hRg2SW6R/A3CeYFfHK6nC78fCtKqyyZhOwhIA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=uGCliRhad6BFDvfGm9SKIg5IOFxAxKflW4JaHsUthr+PzhY8iYcqNpK16CFAlhMvM5
	vD6WelQsDNXQ5+lpdfLInqqsD1Cb1vmWDHodB6nAOnKt23i6wiVnjHzI5AHPw+IlbAzs
	STK8WCp2iw+q6r65Zx6fAkDSsYIXAGg9vlB+Y=
MIME-Version: 1.0
Sender: dustin.kirkland@gmail.com
In-Reply-To: <4D99DA77.8060408@gmail.com>
References: <AANLkTinA-dur8+mqEpMLHorD-OOPCJZiDTk3fO+X68Op@mail.gmail.com>
	<AANLkTi=pvp8zcCLEvwTuFE3EMmavA4OPD6Pi-exHWBax@mail.gmail.com>
	<4D966218.1000909@gmail.com>
	<BANLkTinW4DQpVTWNqHv2StnJDEnvXPAbBw@mail.gmail.com>
	<4D99D1B4.1070303@gmail.com>
	<BANLkTikH3OJJK89aJ_82L23mSq+2L75vjA@mail.gmail.com>
	<4D99DA77.8060408@gmail.com>
Date: Mon, 4 Apr 2011 10:02:36 -0500
X-Google-Sender-Auth: Yuqc18TXmbqKIx9pWngxa_pn82A
Message-ID: <BANLkTin3_bnWZ=7ysqRxG5e_pAJjyXJ1XA@mail.gmail.com>
From: Dustin Kirkland <kirkland@ubuntu.com>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 04 Apr 2011 15:40:44 +0000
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
X-List-Received-Date: Mon, 04 Apr 2011 15:02:43 -0000

On Mon, Apr 4, 2011 at 9:49 AM, Alexey Gladkov <gladkov.alexey@gmail.com> w=
rote:
> 04.04.2011 18:24, Dustin Kirkland wrote:
>>> Historically, all authors are listed in the COPYING. Of course, I have
>>> listed you among the authors. Look at my commit.
>>>
>>> Is it ok for you ?
>>
>> Looks good! =A0Thanks so much for being a great upstream, reviewing,
>> rewriting, and accepting this upstream in such a timely manner ;-)
>>
>> Do you have any roadmap or schedule for the next kbd release that
>> would include this utility?
>
> I'd really like to solve the problem of duplication of names of files
> in directories (it's the goal for 1.6). I am currently working on
> optimizing loadkeys. If you need this utility I can do an 1.15.3
> release. But I need help to test the refs/heads/loadkeys branch.

It's not urgent, per se.  We're carrying the diff we need in Ubuntu
for now.  Ideally, we'll re-sync Ubuntu with Debian in ~3 months or
so.  Hopefully by that time, a) you've released 1.6 or a 1.15.3, and
b) the Debian maintainer (Michael Schutte on CC) has merged your new
release into Debian's unstable.

--=20
:-Dustin

Dustin Kirkland
Ubuntu Core Developer

