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
	b=ylVWg9md9hztgRa+jTHrxRh1tD4CWz5f6aJWccPm10zKati7pS6ijhsaiOr5H/HAzf
	TA37dYPyWRLA3rQCk6Nvl0+BAD1POOdjsXbtydC9nyvZ/3JVFv69tQgXd+yEV17bdRJt
	myn9atMrGuIn2hxBjcdmDubZu0AMumgb4CUVNIJiMgLm5JQ4N+OZVL/bs9njf8MEI/co
	IEF7lyGitqq0vuxPYE3KQIY23pDan+fmdVKHCtZOBiyphK91CV7sHQon9o4L2x8mUwFW
	4TzPuVIp58NHX+Mp2xqxqVq++29yEF8dwGqZnRzOM5KxIGVrSp/MbAXkZbHzDB+/N4QZ
	A/hQ==
X-Received: by 10.194.77.133 with SMTP id s5mr3653906wjw.71.1422872640991;
	Mon, 02 Feb 2015 02:24:00 -0800 (PST)
MIME-Version: 1.0
From: =?ISO-8859-1?Q?Juan_Luis_P=E9rez_P=E9rez?= <juanluperez@gmail.com>
Date: Mon, 2 Feb 2015 11:23:20 +0100
Message-ID: <CABOEbNsZhGH3K+Jm=UHb-OCfGKxxf6ECs8h3aRmKBi8=P1DaMA@mail.gmail.com>
To: kbd@lists.altlinux.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 02 Feb 2015 10:24:04 -0000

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

