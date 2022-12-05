Return-Path: <SRS0=K5TJ=4D=aquilenet.fr=samuel.thibault@bounce.ens-lyon.org>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,RP_MATCHES_RCVD
 autolearn=unavailable autolearn_force=no version=3.4.1
Resent-From: Samuel Thibault <samuel.thibault@aquilenet.fr>
Resent-Date: Mon, 5 Dec 2022 01:13:26 +0100
Resent-Message-ID: <20221205001326.6q5kh5t4q26x7whk@begin>
Resent-To: gregkh@linuxfoundation.org, jirislaby@kernel.org,
 kbd@lists.altlinux.org, linux-kernel@vger.kernel.org
Message-ID: <20221205000739.583233140@ens-lyon.org>
User-Agent: quilt/0.66
Date: Mon, 05 Dec 2022 01:07:39 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, kbd@lists.altlinux.org
X-Mailman-Approved-At: Mon, 05 Dec 2022 13:14:51 +0300
Cc: linux-kernel@vger.kernel.org
Subject: [kbd] [patch 0/3] VT: Support >32x32 fonts for hidpi displays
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
X-List-Received-Date: Mon, 05 Dec 2022 05:01:52 -0000

Hello,

This patch series adds to Linux and kbd the support for fonts larger than 32x32
by dropping the oldish VGA constraints that don't apply to fb-based consoles.

Samuel

