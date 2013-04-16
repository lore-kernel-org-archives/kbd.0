Return-Path: <ganmax@narod.ru>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	SPF_PASS autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narod.ru; s=mail;
	t=1366152932; bh=pVjydnSvX75gQbc8JJgYMFHdBR8kPt7CkkpOtfcKqiA=;
	h=Message-ID:Date:From:User-Agent:MIME-Version:To:Subject:
	Content-Type:Content-Transfer-Encoding;
	b=fKrGyhzEnWWYPTuYw3Ox4wlzV9TcyYB5DsuY9tDJMSjc4FP/wrLvjyFZzf1qkMM7x
	2Cc4EKNg8uUEht6MXcIUJJVRNhLj90YKu4cc6SqQ30DdR6ak1elf582RSTDqwJJCk9
	0tpsgDWpOK7RqaZhP7BenjK7Pw7rmTYdkQzgUeU4=
Authentication-Results: smtp16.mail.yandex.net; dkim=pass header.i=@narod.ru
Message-ID: <516DD6E5.8090404@narod.ru>
Date: Wed, 17 Apr 2013 02:55:33 +0400
From: Maxim Ganetsky <ganmax@narod.ru>
User-Agent: Mozilla/5.0 (Windows NT 5.1;
	rv:17.0) Gecko/20130328 Thunderbird/17.0.5
MIME-Version: 1.0
To: kbd@lists.altlinux.org
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Subject: [kbd] Caps Lock doesn't affect e.g. Cyrillic letters in UTF-8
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
X-List-Received-Date: Tue, 16 Apr 2013 22:55:44 -0000

Hello.

When using e.g. ruwin_ct_sh-UTF-8 keymap (in pure console, no X involved 
;) ) Caps Lock doesn't work for Cyrilic letters. Shift key does work for 
them, though.

Looks like Cyrillic letters are not interpreted as such because they are 
defined in the following way:

altgr		keycode  16 = 	U+0439
altgr	shift	keycode  16 = 	U+0419

But probably (judging by keymaps man page) they should be defined like this:

altgr		keycode  16 = 	+U+0439
altgr	shift	keycode  16 = 	+U+0419

This looks like a regression during Unicode conversion and affects all 
Unicode keymaps.

Would be nice to have this sorted out.

-- 
Best regards,
  Maxim Ganetsky                  mailto:ganmax@narod.ru

