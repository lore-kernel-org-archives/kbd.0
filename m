Return-Path: <ov@annexe3.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
Date: Wed, 31 Oct 2018 01:48:47 +0100
From: "Matthieu Ov." <ov@annexe3.com>
To: kbd@lists.altlinux.org
Message-ID: <20181031004847.GA6042@t460>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Ovh-Tracer-Id: 18187505622494119093
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgedtkedriedugddvkecutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfqggfjpdevjffgvefmvefgnecuuegrihhlohhuthemucehtddtnecu
Subject: [kbd] Compose with repeated dead key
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
X-List-Received-Date: Wed, 31 Oct 2018 00:50:50 -0000

Hi list-

I am looking for a way to make hitting a dead key twice send the
corresponding character to the console.

For instance to insert a circumflex '^' I would just want to hit `^^`
instead of the current `^SPACE` sequence, which I am not used to after
many years in a X.org environment. There repeating seems to be the
default..

I am using the stock `fr-bepo` keymap (kbd 2.0.4) where the circumflex
dead key allows to type characters like '^', 'ê', 'ô', etc, often used
in the French language.

At first I tried to add the following rule:

    compose '^' '^' to asciicircum

but this doesn't help. Is it because `dead_circumflex` is equivalent to
the `COMPOSE^` prefix, so repeating it would lead to a
`COMPOSE^COMPOSE^` sequence instead of the `COMPOSE^^` expected to match
the `compose` rule?

Regards,

-- 
Matthieu Ov.


