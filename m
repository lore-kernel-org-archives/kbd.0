Return-Path: <edimitro@tee.gr>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
X-DKIM: Sendmail DKIM Filter v2.6.0 relay2.tee.gr n1HJ9nQ8008096
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tee.gr; s=test;
	t=1234897789; bh=IT5rcQ7D3x3WgQ/xBgiTTannMKJ2LsVXD2/wklzlBHQ=;
	h=From:Reply-To:To:Subject:Date:References:In-Reply-To:MIME-Version:
	Content-Type:Content-Transfer-Encoding:Message-Id; b=OoF16Pr3UtD0A
	TRn1se/31fRKCWC3MANUMGYi+5n1g8ZPuAclSfnn8q97wgbRsj3q0EJ0efXMKG2aWJt
	Neo9wQ8PB0S7n7ROB5IS9Pbv/pp45GlEy12+6P21w+iAz60hSUnsR95ZQEh3qIt1Vu1
	2cjzi/vxD4tGdLacXEnjzx70=
From: Lefteris Dimitroulakis <edimitro@tee.gr>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Date: Tue, 17 Feb 2009 21:29:15 +0200
User-Agent: KMail/1.9.9
References: <200811192231.59470.edimitro@tee.gr> <49248B55.7090405@gmail.com>
In-Reply-To: <49248B55.7090405@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Message-Id: <200902172129.15576.edimitro@tee.gr>
Received-SPF: Pass (client IP white listed); receiver=relay2.tee.gr;
	client-ip=212.70.210.102; envelope-from=<edimitro@tee.gr>
Received-SPF: Pass (client IP white listed); receiver=relay2.tee.gr;
	client-ip=212.70.210.102; helo=
X-Scanned-By: MIMEDefang 2.64 on 212.70.194.241
Subject: Re: [kbd] el.po not gr.po
X-BeenThere: kbd@lists.altlinux.org
X-Mailman-Version: 2.1.10b3
Precedence: list
Reply-To: edimitro@tee.gr,
	Linux console tools development discussion <kbd@lists.altlinux.org>
List-Id: Linux console tools development discussion <kbd.lists.altlinux.org>
List-Unsubscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=unsubscribe>
List-Archive: <http://lists.altlinux.org/pipermail/kbd>
List-Post: <mailto:kbd@lists.altlinux.org>
List-Help: <mailto:kbd-request@lists.altlinux.org?subject=help>
List-Subscribe: <https://lists.altlinux.org/mailman/listinfo/kbd>,
	<mailto:kbd-request@lists.altlinux.org?subject=subscribe>
X-List-Received-Date: Tue, 17 Feb 2009 19:09:53 -0000

Στις Wednesday 19 November 2008 23:55:33 ο/η Alexey Gladkov έγραψε:
> Lefteris Dimitroulakis wrote:
> > Only el.po is needed.
> > gr.po is from a previous era.
> 
> Ok. I'll remove it. This translation isn't present even here:
> 
> http://translationproject.org/latest/kbd/
> 

...but for some reason still present in your tree.

regards
Lefteris

