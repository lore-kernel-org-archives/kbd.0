Return-Path: <myllynen@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-6.5 required=5.0 tests=BAYES_00, DNS_FROM_AHBL_RHSBL,
 RCVD_IN_DNSWL_HI,RCVD_IN_MSPIKE_H3,RCVD_IN_MSPIKE_WL,RP_MATCHES_RCVD,
 SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=3.4.0
Message-ID: <55C99C01.9080302@redhat.com>
Date: Tue, 11 Aug 2015 09:53:53 +0300
From: Marko Myllynen <myllynen@redhat.com>
Organization: Red Hat
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
 rv:31.0) Gecko/20100101 Thunderbird/31.8.0
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <1438726577.3435.7.camel@redhat.com>
 <20150805164523.GB9854@milliways>
In-Reply-To: <20150805164523.GB9854@milliways>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.23
Subject: Re: [kbd] eurlatgr uses different glyph for ' (single quote) than
 latarcyrheb-sun16
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.12
Precedence: list
Reply-To: myllynen@redhat.com,
 Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/options/kbd>,
 <mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
 <mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Tue, 11 Aug 2015 06:54:02 -0000

Hi,

On 2015-08-05 19:45, Ken Moffat wrote:
> On Tue, Aug 04, 2015 at 03:16:17PM -0700, Adam Williamson wrote:
>>
>> It's easy to see this: just type a ' in a console and flip between
>> eurlatgr and latarcyrheb-sun16 .
>>
>> I noticed this because we've been implementing some Fedora tests using
>> openQA, SUSE's screenshot-match-based automated test framework, and one
>> of the tests we use matches against a string with a ' in it on a
>> console. For $BORING_REASONS the font used wound up being eurlatgr in
>> some tests I was running and the qemu console font in others, so the
>> match failed sometimes.
>>
> For fedora testing, this is undoubtedly an issue.  But for the kbd
> list I cannot see that this has any relevance - a font designer is
> free to change any, or all, the glyphs.

agreed, that's a Fedora specific issue not relevant here. But just for
the record, this is what I answered in the Fedora BZ:

The typeface didn't change but some individual glyphs were slightly
altered (for example to make the different accented variants of a letter
more consistent or to allow seeing more clearly the difference between
certain characters). Since there were quite a few single/double quoting
characters added, U+0027 was also slightly changed.

Cheers,

-- 
Marko Myllynen

