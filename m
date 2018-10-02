Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Tue, 2 Oct 2018 22:36:45 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20181002203645.GH3219@comp-core-i7-2640m-0182e6>
References: <20180612191613.AD9F13A4F12@snark.thyrsus.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180612191613.AD9F13A4F12@snark.thyrsus.com>
Subject: Re: [kbd] Problems in codepage.1, loadkeys.1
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
X-List-Received-Date: Tue, 02 Oct 2018 20:36:55 -0000

On Tue, Jun 12, 2018 at 03:16:13PM -0400, esr@thyrsus.com wrote:
> This is automatically generated email about markup problems in a man
> page for which you appear to be responsible.  If you are not the right
> person or list, please tell me so I can correct my database.
> 
> See http://catb.org/~esr/doclifter/bugs.html for details on how and
> why these patches were generated.  Feel free to email me with any
> questions.  Note: These patches do not change the modification date of
> any manual page.  You may wish to do that by hand.
> 
> I apologize if this message seems spammy or impersonal. The volume of
> markup bugs I am tracking is over five hundred - there is no real
> alternative to generating bugmail from a database and template.
> 
> --
>                              Eric S. Raymond

Applied. Thanks!

> Problems with codepage.1:
> 
> Broken command synopsis syntax.  This may mean you're using a
> construction in the command synopsis other than the standard
> [ ] | { }, or it may mean you have running text in the command synopsis
> section (the latter is not technically an error, but most cases of it
> are impossible to translate into DocBook markup), or it may mean the
> command syntax fails to match the description.
> 
> The incorrect sytntax used to express option alternation cannot be lifted
> to XML.  In addition, use of <> around the filename argument violates
> the normal convention and is unparseable.
> 
> --- codepage.1-unpatched	2010-07-24 20:52:28.000000000 -0400
> +++ codepage.1	2010-07-24 20:53:50.000000000 -0400
> @@ -7,16 +7,16 @@
>  .B codepage 
>  [ 
>  .I \-c 
> -] | [ 
> +| 
>  .I \-l
> -] | 
> +| 
>  .I \-L 
> -] | [
> +|
>  .I \-a 
>  | 
>  .I nnn
>  ] 
> -.I <file.cpi>
> +.I file.cpi
>  
>  .SH DESCRIPTION
>  The

> Problems with loadkeys.1:
> 
> Unbalanced group in command synopsis. You probably forgot
> to open or close a [ ] or { } group properly.
> 
> --- loadkeys.1-unpatched	2018-05-16 19:54:23.148111507 -0400
> +++ loadkeys.1	2018-05-16 19:57:02.391029285 -0400
> @@ -7,7 +7,6 @@
>  [
>  .I -a --ascii
>  ] [
> -[
>  .I -b --bkeymap
>  ] [
>  .I -c --clearcompose

> _______________________________________________
> kbd mailing list
> kbd@lists.altlinux.org
> https://lists.altlinux.org/mailman/listinfo/kbd


-- 
Rgrds, legion


