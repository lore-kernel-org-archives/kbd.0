Return-Path: <juanluperez@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-0.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID, DKIM_VALID_AU, DNS_FROM_AHBL_RHSBL, FREEMAIL_FROM,
	RCVD_IN_DNSWL_LOW, RCVD_IN_MSPIKE_H3, RCVD_IN_MSPIKE_WL,
	SPF_PASS autolearn=no autolearn_force=no version=3.4.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=GPqHOTqM8intIn8ZbnnfSVnfCv9ZV5LYLZPdGnsLcEg=;
	b=w5sH3zNbTCHETJfqAt3UfTBztNyfMqefv9zy+YdPm+0x9OJo2w1rYwGh+8qscpUaSr
	/xgigDV8t1HZ+VB4PxbGNiqzjUACqVFQLyEsOpWdW2qSfeLHIqZBpiqaMMIaUi7O/6CF
	I5qek02yb36FT4pnOoS9yJqOwvh+FxD/la/LPAUKUT9eHXdpIUu5XjQznHO9ZXwmTQGN
	Kg57CgPvpAUclDMN3/V4BdxYpzn8GML0VY5j2s47ErYOeA0eTQlR43Cy2seiV49tXXZW
	ec0auNyAfAIHeK7e5OXl2hpXB9Ivx4NP9YBg4yCiS+fgFhckc1XKZ3fMCBRLBphkGp3s
	bzXQ==
X-Received: by 10.194.86.135 with SMTP id p7mr1788144wjz.89.1421667662794;
	Mon, 19 Jan 2015 03:41:02 -0800 (PST)
MIME-Version: 1.0
From: =?ISO-8859-1?Q?Juan_Luis_P=E9rez_P=E9rez?= <juanluperez@gmail.com>
Date: Mon, 19 Jan 2015 12:40:22 +0100
Message-ID: <CABOEbNtVDs5xmzU=KRQM5u9+n9v-6VF0eMDt2ofuyAk=T4y=1w@mail.gmail.com>
To: kbd@lists.altlinux.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 23 Jan 2015 09:51:15 +0300
Subject: [kbd] dvorak-es.map.gz is unloadable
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
X-List-Received-Date: Mon, 19 Jan 2015 11:41:10 -0000

I'm a gentoo user and dvorak-es layout user, there is a problem with
dvorak-es.map which makes this layout unloadable. It tries to load
euro.map but it fails. It's needed to change the load euro line by
load euro.map.

--=20
Juan Luis P=E9rez P=E9rez
Website: http://www.juanluperez.com
Registered GNU/Linux user #408294 according to counter.li.org
--
Por favor, no adjunte documentos en formatos "doc", "ppt", sino en
alg=FAn formato est=E1ndar como "html", "pdf", "rtf", "odt" o "txt".
Gracias.
Cf: http://www.gnu.org/philosophy/no-word-attachments.es.html

