Return-Path: <random832@fastmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.7 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_ENVFROM_END_DIGIT,FREEMAIL_FROM
 autolearn=no autolearn_force=no version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
 mime-version:message-id:in-reply-to:references:date:from:to
 :subject:content-type; s=fm2; bh=sILV1JEW26c23kxPHFsHRcs1NbPFvrt
 ZDy2dPHrTQ9o=; b=orE3gKNffBl+SIQYN8KSq63DyyLF4gUE50o5uS0sOuuddj0
 YI6KC04LMaWHCuhmsfysG13XaC3yun4kp7kB2AOlWwIFlyXqY5PDR6+G2pVNpF3O
 NM4lXPhzL+cIe6VTQUp9xPfQ9cbJhPH+fca8fJYIeE3loYo2tZSAKD9fpJv1dDvv
 X2T5CmZjY+PW+Q1/Y98k5t1v8n6jxqd4FDXqlGcZLRpJc+0GVP6B2QlZPzFpdgHu
 Yki7btTD1GDwYhaSmZnbKGjkAsSelKic1Hl7OxuAMiRFI3EBBO1Y6rAX1H0Jbncf
 YeYw80RJHRTMpX4gkY+poHayyEXZboheemUuf5Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=sILV1J
 EW26c23kxPHFsHRcs1NbPFvrtZDy2dPHrTQ9o=; b=HqfAdFEx9XPYsH3cR0bvhl
 QqYEZQvcM0sUG8qmyuHvrtKkoPLcoBZmuogd7qZHgu2IlKANivS1C/jjf4Mwu/7s
 zLFpG1x5XSfqlOe3myTEU5nJUR1H+4YpUJMG/UaG7T7CVGGcUq+AzwEwIxD3wXef
 ULBgCdQtUOVxboV2QbyWGbfQCem6QMhpJ1RcvMuv4ig0jR1N/jYxNANXeLqAt+3F
 565YpdMIcKtRoaLFqc6kI+7DBVYj1ubBbv/apypwPbSuNCmAjXnsvJf5quqQLsaW
 SyZZdxpckSHi9dw3FVg7mJHvtecwV7xp1odsaKBA3nestqmifF4KHMFAY4bLDDaQ
 ==
X-ME-Sender: <xms:U_lVYAKRcKuFfm3SvBXWCl-RQxUxllcJUFsKzH8Baw_bMQ46_lD97w>
 <xme:U_lVYAKmA9OdYlKYb73AmUXD2byP2Tsfm-jAbyhmF_vppLmbf-dQdvUiaAykrzJDg
 Y6dYZRBz76wCbU6>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduledrudegtddggeejucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpefofgggkfgjfhffhffvufgtsehttd
 ertderredtnecuhfhrohhmpeftrghnughomhekfedvuceorhgrnhguohhmkeefvdesfhgr
 shhtmhgrihhlrdgtohhmqeenucggtffrrghtthgvrhhnpeeifeevtdevleffhedujefgje
 eiffffheelteeffeehleekueehleefueelgeduffenucevlhhushhtvghrufhiiigvpedt
 necurfgrrhgrmhepmhgrihhlfhhrohhmpehrrghnughomhekfedvsehfrghsthhmrghilh
 drtghomh
X-ME-Proxy: <xmx:U_lVYAvT69wBOXXDTFEQEom01F8m2papksDDu38dIm-C2VYo9XjL_g>
 <xmx:U_lVYNYpDE1lVMK30kBbZokngOietziIfUIMINQbtqmLAmsEUwiscQ>
 <xmx:U_lVYHbYTx3D6LqeWm3FHD9WH4S3iTDz2kN6MLvxzGkoxKZT20qpQg>
 <xmx:VPlVYAlaLcPgz4oyzoYjG4j30xt3Y4Pbwh_1uZfUZ7CUKWRurDFDCg>
X-Mailer: MessagingEngine.com Webmail Interface
User-Agent: Cyrus-JMAP/3.5.0-alpha0-206-g078a48fda5-fm-20210226.001-g078a48fd
Mime-Version: 1.0
Message-Id: <a0492864-ff77-4638-91e3-2b0d5518388c@www.fastmail.com>
In-Reply-To: <20210320092852.ydqqinnqfhuo3k5j@example.org>
References: <CACnij5edOguVuJiYFvvFhfot1SCOAkegxg3gK+kfi7fW4ZDKHA@mail.gmail.com>
 <20210320092852.ydqqinnqfhuo3k5j@example.org>
Date: Sat, 20 Mar 2021 09:31:41 -0400
From: Random832 <random832@fastmail.com>
To: kbd@lists.altlinux.org
Content-Type: text/plain
Subject: Re: [kbd] U+f000 and above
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
X-List-Received-Date: Sat, 20 Mar 2021 13:32:10 -0000

On Sat, Mar 20, 2021, at 05:28, Alexey Gladkov wrote:
> The keymap you are trying to load is not valid. The linux kernel cannot
> handle keysym greater than 0xf000. You need to fix this and then the
> keymap will load.

What exactly is the correct way to define a keyboard that uses characters in the valid Unicode range above U+F900?

