Received: from smtp.kernel.org (aws-us-west-2-korg-mail-1.web.codeaurora.org [10.30.226.201])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725F9110B
	for <kbd@lists.linux.dev>; Tue, 19 Sep 2023 09:28:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21CDC433C8
	for <kbd@lists.linux.dev>; Tue, 19 Sep 2023 09:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
	s=k20201202; t=1695115685;
	bh=wxkG29FcJNGeR6cBnfty8T+xpaYiFUBKBXruHIHLEGk=;
	h=Date:From:To:Subject:From;
	b=ZNdx0A/nbf+KYok8Zupg1ZrdSzNlExCoqIFweHg8UclMvczwgK6HoKv33XgNJ81oX
	 LG3wAi7482QtM68CBkk2nWD+YwxITzpVMsxmb9dIdMgeU5r4+8KGiQ9wazMj+UEGUb
	 M1yBrsuFrl9mGb3bsvEVT0mttDUUypg3EfmU/j7VlaM+uD8R8v3z8xnmXIp0yX4+o0
	 XcxTTWo24luS4Ud4GjsgM4yHdI66rDBl4xXNDHI5aD8pFJTkHqKiiKkPxK4xyXErFj
	 4bQawLNtZJ62T7BQczfD/XZoZuz9EYtcU4WfVGmIRl54Y6AVUKX6opVodst6bNGBL9
	 JyWRXoGNA5m3g==
Date: Tue, 19 Sep 2023 11:28:01 +0200
From: Alexey Gladkov <legion@kernel.org>
To: kbd@lists.linux.dev
Subject: The kbd list has moved!
Message-ID: <ZQlpoWXOuiPrs9kC@example.org>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

The kbd list has moved to its new home. From now on, please send all
messages to:

    kbd@lists.linux.dev

The old address is still functioning, but it will send back an
auto-responder message saying that the list has moved and that all
messages should be resent.

If you notice any trouble with the new list, please let me know.

-- 
Rgrds, legion

