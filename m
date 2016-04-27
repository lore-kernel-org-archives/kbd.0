Return-Path: <vcrhonek@redhat.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00,T_RP_MATCHES_RCVD
 autolearn=ham autolearn_force=no version=3.4.1
To: kbd@lists.altlinux.org
References: <571F5705.1090200@redhat.com> <20160426161303.GA22703@nyan>
From: Vitezslav Crhonek <vcrhonek@redhat.com>
Message-ID: <93f2dac8-1ad8-ef63-137f-fe495d56a27c@redhat.com>
Date: Wed, 27 Apr 2016 09:27:26 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
 Thunderbird/45.0
MIME-Version: 1.0
In-Reply-To: <20160426161303.GA22703@nyan>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.26
Subject: Re: [kbd] Man pages and usage messages review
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
X-List-Received-Date: Wed, 27 Apr 2016 07:27:31 -0000

On 04/26/2016 06:13 PM, Felix Janda wrote:
> Vitezslav Crhonek wrote:
>> I reviewed consistency of man pages and usage messages in almost all
>> utilities shipped within kbd. Patch attached.
>>
>> Best regards,
>> Vitezslav Crhonek
>
> Thanks for your work!
>
> I think that there can be even more consistency:
>
> $ grep ' version' kbd-documentation-consistency.patch | grep -v usage
> +Prints the program's version number and exits.
> +Prints version number and exits.
> +prints its version number and exits.
> +prints version and exits.
>  Display a version number and exit.
> +Display a version number and exit.
> +Prints version and exists.
>  the option \-V prints the program version number.
> +       -V --version        display version\n\
> +                 "   -V                   display program version\n"),
> +                         "  -V --version       display version\n"),
> +               "   -V     prints version and exits\n"
> +                 " -V --version    Print version and exit.\n"
> +"      -V --version    display version\n"
>
>
> Felix


Well, I meant content consistency in particular, not exact wording, but
yeah, you're right.

Vita


