Return-Path: <jskarvad@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-9.5 required=5.0 tests=BAYES_00, DNS_FROM_OPENWHOIS, 
	RCVD_IN_DNSWL_HI, SPF_HELO_PASS,
	SPF_PASS autolearn=ham version=3.2.5
Date: Sat, 22 Oct 2011 07:35:42 -0400 (EDT)
From: Jaroslav Skarvada <jskarvad@redhat.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <ac803265-97f4-4c3a-a69f-24095e2ed778@zmail07.collab.prod.int.phx2.redhat.com>
In-Reply-To: <4EA1F81D.3060504@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
X-Originating-IP: [10.36.116.27]
X-Mailer: Zimbra 7.1.2_GA_3268 (ZimbraWebClient - FF3.0 (Linux)/7.1.2_GA_3268)
Subject: Re: [kbd] kbd: loadkeys -d doesn't work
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
X-List-Received-Date: Sat, 22 Oct 2011 11:35:53 -0000

> 21.10.2011 18:56, Jaroslav Skarvada wrote:
> > I think it shouldn't read stdin in case of optd
> 
> But in your previous email to you, do exactly the same.
> What has changed?
> 
> Why behavior when the file must be different from the standard input
> handle ? I don't see any difference.
> 
I tried your git head, loadkeys -d loads defkeymap as expected
but it then blocks on reading stdin. According to doc I think it
should return after the defkeymap is loaded. Sorry if I missed
anything

regards

Jaroslav

