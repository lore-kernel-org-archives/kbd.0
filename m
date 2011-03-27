Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.8 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	SPF_NEUTRAL autolearn=no version=3.2.5
Message-ID: <4D8F0463.1050207@gmail.com>
Date: Sun, 27 Mar 2011 13:33:23 +0400
From: Alexey Gladkov <gladkov.alexey@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.9.2.16pre) Gecko/20110308 Lightning/1.0b3pre
	Thunderbird/3.1.10pre
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <20110321214236.GA13370@graeme> <4D8C9693.9040006@gmail.com>
	<20110326223322.GA21591@altlinux.org>
In-Reply-To: <20110326223322.GA21591@altlinux.org>
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] New vt_mode tool for kbd?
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
X-List-Received-Date: Sun, 27 Mar 2011 09:33:30 -0000

27.03.2011 01:33, Dmitry V. Levin wrote:
> Multi-value exit status is not quite script-friendly, especially for
> values greater than 128, because exit codes greater than 128 are used
> by the shell to indicate that a program died due to a fatal signal.

I do not really like the idea of ​​creating for each ioctl by the utility.

Does anyone have any suggestions on how combine all the requests in a
single utility?

On the other hand 127 return codes are sufficient to describe all the
values​​.

-- 
Rgrds, legion


