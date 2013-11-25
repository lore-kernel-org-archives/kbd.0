Return-Path: <ganmax@narod.ru>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	SPF_PASS autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narod.ru; s=mail;
	t=1385408072; bh=I3vkKFH8JqLdZfzeaPLEtyM9lZYOzkQSGnWT4Yh9Rv8=;
	h=Message-ID:Date:From:User-Agent:MIME-Version:To:Subject:
	References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	b=uUakSLrdPf7Cn73IxnnQLSokyQXUA2ugwh9ZMOGW9fagx6CvW20Cpu1y3VaTy0wus
	Ts31X9PCUcAKZLLrerPJZ9Ije6/psnTFJkf6KLHZb9InAKS/X6x6AzLhdN7XKq3Ycd
	gAYOMj+s8/jQjhwx0sVqPYswlO8brK0eB5Yk5vzQ=
Authentication-Results: smtp16.mail.yandex.net; dkim=pass header.i=@narod.ru
Message-ID: <5293A649.6090005@narod.ru>
Date: Mon, 25 Nov 2013 23:34:33 +0400
From: Maxim Ganetsky <ganmax@narod.ru>
User-Agent: Mozilla/5.0 (Windows NT 5.1;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: kbd@lists.altlinux.org
References: <516DD6E5.8090404@narod.ru> <516E9BC8.7040601@gmail.com>
In-Reply-To: <516E9BC8.7040601@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Subject: Re: [kbd] Caps Lock doesn't affect e.g. Cyrillic letters in UTF-8
 keymaps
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
X-List-Received-Date: Mon, 25 Nov 2013 19:34:43 -0000

17.04.2013 16:55, Alexey Gladkov пишет:
> 17.04.2013 02:55, Maxim Ganetsky wrote:
>> Hello.
>>
>> When using e.g. ruwin_ct_sh-UTF-8 keymap (in pure console, no X involved
>> ;) ) Caps Lock doesn't work for Cyrilic letters. Shift key does work for
>> them, though.
>>
>> Looks like Cyrillic letters are not interpreted as such because they are
>> defined in the following way:
>>
>> altgr		keycode  16 = 	U+0439
>> altgr	shift	keycode  16 = 	U+0419
>>
>> But probably (judging by keymaps man page) they should be defined like this:
>>
>> altgr		keycode  16 = 	+U+0439
>> altgr	shift	keycode  16 = 	+U+0419
>>
>> This looks like a regression during Unicode conversion and affects all
>> Unicode keymaps.
>>
>> Would be nice to have this sorted out.
>
> I think you're right.

Any news about this issue?

:)

-- 
Best regards,
  Maxim Ganetsky                  mailto:ganmax@narod.ru

