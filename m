Return-Path: <kristof.ralovich@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=5.0 tests=BAYES_00,RCVD_IN_DNSWL_LOW,
	SPF_PASS autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=748SDhz1pqD2P6XDbOKQ+EKBdlLgH8MvQI6NLkmam0I=;
	b=gaqOJYkpku/uCu5r4uyZ/eLWaLoJ2kh/LttwhLlyyTjMrN6GFQmRtjt2YwwDUYfcdW
	naUuvTUuBC6ckzgqnoT+5rM6VT7lm6HpmDODvfbJxoaIcLgMkXhlf7+LQybIBIrardi4
	XsWSHCM14hNsJ3EagXSlQ/bRa59MoHYZr1EUHWVit6n/tNBTPk4xT4dvt8Ej/IDcEmrQ
	ywb7iPKEAZ5KYNGoz4/faiE9pSYZUJxYCQFYYikSFpo8AImeqpv3XMkxi49auY38qTsd
	aFgKJs+JtuJ0Gp/f4drhDgGZ+CTEhcWGuUpMT34/XilzJ9xcJP5bNlyAL5Q5Zk5u46QL
	VyRg==
X-Received: by 10.152.144.103 with SMTP id sl7mr36546008lab.23.1358255801617; 
	Tue, 15 Jan 2013 05:16:41 -0800 (PST)
Message-ID: <50F556C3.7080400@gmail.com>
Date: Tue, 15 Jan 2013 14:16:51 +0100
From: Kristof Ralovich <kristof.ralovich@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130106 Thunderbird/17.0.2
MIME-Version: 1.0
To: kbd@lists.altlinux.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: [kbd] Binding Ctrl+Tab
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
X-List-Received-Date: Tue, 15 Jan 2013 13:16:49 -0000

Dear All,

I would like to assign the "Ctrl+Tab" key combination in Ubuntu 12.04 
linux text console (not under X11). My end goal is binding commands to 
it in emacs. "Ctrl", "Tab", and "Alt+Tab" works dy default, but not 
"Ctrl+Tab".


dumpkeys -l shows me the following output (truncated)
...
0x0009    Tab
...
0x0809    Meta_Tab
...
Control_i       for Tab
...
I guess I'm missing a definition for "Control_Tab" in this file. But [1] 
indicates that "Ctrl+Tab" is not possible under the console. Could 
anyone please comment on this? If it is possible, how to activate it?

In case this mailing list is not the right place for my question, please 
direct me to the right list!

Thanks,
Kristof

[1] 
http://stackoverflow.com/questions/4335277/ctrl-tab-key-binding-doesnt-work-in-linux


