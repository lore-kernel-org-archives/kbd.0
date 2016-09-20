Return-Path: <soltys@ziu.info>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
To: Linux console tools development discussion <kbd@lists.altlinux.org>
References: <10c42442-39d5-a138-b2b6-902c70296d89@ziu.info>
 <20160906192614.GH31992@comp-core-i7-2640m-0182e6.fortress>
 <32bb3467-ff33-c1d3-ce94-878f891d2c9c@ziu.info> <20160919235801.GA412@nyan>
From: Michal Soltys <soltys@ziu.info>
Message-ID: <d1b13e17-a967-8e5e-e8d2-aa1984b35859@ziu.info>
Date: Tue, 20 Sep 2016 20:13:00 +0200
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64; rv:45.0) Gecko/20100101
 Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <20160919235801.GA412@nyan>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
X-MailScanner-ID: C47C3E7292.A4A5A
X-MailScanner: Not scanned: please contact your Internet E-Mail Service
 Provider for details
X-MailScanner-From: soltys@ziu.info
Subject: Re: [kbd] unicode option for not working correctly since commit:
 bad17ea03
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
X-List-Received-Date: Tue, 20 Sep 2016 18:13:11 -0000

On 2016-09-20 01:58, Felix Janda wrote:
> Michal Soltys wrote:
> [..]
>> On pre-2.0 versions all will be working fine (or to be precise,
>> pre-commit I bisected). After that commit some will be failing. If you
>> do setfont -m 8859-2 - this will provide the workaround.
> 
> It might be useful to further bisect: I can see that compilation of
> dumpkeys will fail directly after commit
> 
> http://git.kernel.org/cgit/linux/kernel/git/legion/kbd.git/commit/?id=3fdbff332a6ef88a2447584c47a8616dceb19548
> 
> (e.g. because of missing lk_list_charsets). But is it in this situation
> maybe still possible to directly build loadkeys ("make loadkeys" in the
> src directory)?
> 

The last commit that did compile (where it was working fine) was:

http://git.kernel.org/cgit/linux/kernel/git/legion/kbd.git/commit/?id=8d37c0e76fdb487845da74bdf0bbce13eebf7596

(so directly preceeding the one you mentioned)

And since:

http://git.kernel.org/cgit/linux/kernel/git/legion/kbd.git/commit/?id=bad17ea033bf571e03b05e1330e81e6238fd61f0

loadkeys -u have issues


My earlier mail where I reported it:

https://lists.altlinux.org/pipermail/kbd/2016-June/000591.html


