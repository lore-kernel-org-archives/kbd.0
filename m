Return-Path: <stratus@tuta.io>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU autolearn=ham autolearn_force=no version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1687230656; 
 s=s1; d=tuta.io;
 h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender;
 bh=kN+GzPZDe1awaaWkgniL9psEXH9v+6wnB6stMhZwez4=;
 b=rApP0qHPkjevISwOKGon+YQU6Q1CR94EP54jJopef9aZuP48VkWDx6qHe0KRzTAp
 MjxsF87bG4aTKOdSkboL1Z98qv31e1NvyI5eB84wcpxvwODszCP1vlIfNDthXBDzA4d
 xt/ZS4lnWzrh3Z+I9+jZg5Q6+H0PEm/aKxMT9a7WpaK1j3Vak/ner55gRr/u+OUvB/q
 1Gy/fp1uR4whaj97U8QA9e4b92EzEfTd4cUGHrMBSycT7UONyLOHg7FBy0jydqkQmmk
 0CojVW7bpAtwj31PylopQSzO8Us8448kZY/wTBKSmnj5aACEZEemIBnoco6OZ+EC/pG
 yi54/oPO4A==
Date: Tue, 20 Jun 2023 05:10:56 +0200 (CEST)
From: stratus@tuta.io
To: Kbd <kbd@lists.altlinux.org>
Message-ID: <NYLm92H--7-9@tuta.io>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Subject: [kbd] OpenRC - scrambled early boot messages on console with
	kbd-2.6.0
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
X-List-Received-Date: Tue, 20 Jun 2023 03:10:59 -0000

Further details here:
https://forum.artixlinux.org/index.php/topic,5585.msg35174

It seems to originate from this commit:
https://github.com/legionus/kbd/commit/179c45f191b2d1db934ff7f9ea0df202411a78c1

