Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Wed, 25 Apr 2018 21:04:14 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: =?iso-8859-1?Q?andr=E9s_ram=EDrez?= <rrandresf@gmail.com>
Message-ID: <20180425190414.GD4066@comp-core-i7-2640m-0182e6>
References: <86604mx9uc.fsf@gmail.com>
 <20180425145358.GC4066@comp-core-i7-2640m-0182e6>
 <86po2nuxav.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86po2nuxav.fsf@gmail.com>
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: Re: [kbd] kbd 2.0.4 issues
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
X-List-Received-Date: Wed, 25 Apr 2018 19:04:18 -0000

On Wed, Apr 25, 2018 at 03:21:12PM +0000, andrés ramírez wrote:
> Hi Alexey.
> > > Is that a know issue?
> > 
> > This is the regression in the commit:
> > 
> > https://github.com/legionus/kbd/commit/441998a9e571393d208c8f93821a154a617e848a
> > 
> > Thanks!
> Thanks to you too.

This commit should fix the problem:

https://github.com/legionus/kbd/commit/7e665ed238d01917e40430680b1181c668772756

Can you check it ?

-- 
Rgrds, legion


