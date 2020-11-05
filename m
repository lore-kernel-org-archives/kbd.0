Return-Path: <herr.valentin.mann@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
 DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FROM autolearn=ham autolearn_force=no
 version=3.4.1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=to:from:subject:message-id:date:user-agent:mime-version
 :content-transfer-encoding:content-language;
 bh=RCH2ADGVmwwhQu3SvIEUC8SHJQa/Xt+lkdc3e4LBF6w=;
 b=mMqZRYu4dq3p4TGZTvTJFtVsz9Ayx7YPO9mi6zpNJGrVHWvJNTsGbonaSe3b3v3f7j
 eVdBtu0V2DUvR9e7u5+scTYLe9NVXnoTosdd27S7bX6dgp7nn/ZMc3Bmax62iapUV+vY
 KLpi4pXN2WOdQHGR3BoJQAz4kc43pii826pK+nUqrN+bLJs2nmVmVoZ8iFy4kf99xskd
 oxlY0v9mpj2yF8o7yfcS5Kew3daFL4Xu7xccqj8qlFNuNw38SPa4/S/yoxQuK3pDpGCF
 wl9vwTljbPQbpaY7QoOILzQGQTB1SkOI+wMj/OIR2xtdPLmLmbaVheE+DLhMlBesla6V
 uYGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:from:subject:message-id:date:user-agent
 :mime-version:content-transfer-encoding:content-language;
 bh=RCH2ADGVmwwhQu3SvIEUC8SHJQa/Xt+lkdc3e4LBF6w=;
 b=bvH5D87gsKSGzjXctzSypioJCxJA0R4WM34favQD8z1IomYdC4G7vUVpIUzYuHLle8
 As+yVsNkXT568depqALZuhP1PDOC1hOwfw+8tnP5ZHc+KHosBxALB1pZ1NoCrBlFbZHD
 fFp0hhO11BgSpX//meox0Xo6hXpEXsdR8Dv6EUzhWXyWHGn58jtxk05MAp7oNQnNhcKE
 +syoBE5W4oGrbzEUjC6RHMXkJH11XrSgu0ownRA6yRIksbWAphejsje/oAitlDrzsmJj
 gwIISg6K2i7Int3ZAL/ROL4IWm55v0SOi3HnVAmXyPSl45Gt0jUE6aHBHZPtNAQCR8n2
 RGpQ==
X-Gm-Message-State: AOAM530eYyAWAYnMRhgwykOqlugSUkwERfAZ+EoFEGlj9RwTJ8j+d6iZ
 tVergnpLnAggRIENKENV2V8vnAxkxufKSw==
X-Google-Smtp-Source: ABdhPJxNFF/WgLKS2xiF/bauS7DwWuzUVgwR5UdlVxs7vDy2zAK0kMBeHiS0oDNXBZYUUEUuFvCY+A==
X-Received: by 2002:adf:fc51:: with SMTP id e17mr4642176wrs.45.1604606426538; 
 Thu, 05 Nov 2020 12:00:26 -0800 (PST)
To: kbd@lists.altlinux.org
From: Valentin Herrmann <herr.valentin.mann@gmail.com>
Message-ID: <1544e108-8691-3782-ea61-aaf7b67bc793@gmail.com>
Date: Thu, 5 Nov 2020 21:00:24 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.3.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
Subject: [kbd] Adding Support for the neo alternative bone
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
X-List-Received-Date: Thu, 05 Nov 2020 20:00:31 -0000

Hi list,

would it be possible to add support for the keyboard layout bone, an 
successor of neo? If it is, I will gladly create an pull request to the 
repository.

Thanks,

Valentin



