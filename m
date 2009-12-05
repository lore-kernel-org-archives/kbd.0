Return-Path: <roman.kyrylych@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.2.5 (2008-06-10) on sa.int.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.6 required=5.0 tests=BAYES_00,SPF_PASS
	autolearn=ham version=3.2.5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=JKwg5Vi+mCVZDrKZTqFu5f2tmMiOfETzr60zKRFv9mA=;
	b=jhzBiX5XUtCw3BrlUHI1G48qDXDtitccSXXMlS1lpfBw0ZybJ1PzunswqEA76fll+B
	JGMEWl7VXwCXiXtyb3GDDAcFLX1wi/dAUItbUwU52LDkniSAHn2VoNyXUx/6seNprOQh
	MwXE3IzJx4GqdV2UpP0YNOInHITVAPMbWoEwk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=Adgb4Obh1VrBMTXL86JR07DoQqT3fhP06mqwZPas+avQAOJu6P6ZNv/BjzPaxirUjm
	ShrE4RzeJnjbrUL/uPyy9ZnonC5GvF7sCjNUi+eM+ybKcN9Aj/EQjegs087pi9oCM2CJ
	ZPvG+HNphqsY/6jpZ+4VOBmuzKNcbt/6UsNmw=
MIME-Version: 1.0
From: Roman Kyrylych <roman.kyrylych@gmail.com>
Date: Sat, 5 Dec 2009 14:08:38 +0200
Message-ID: <577f15290912050408w2b277fe3l4bb30170fa0a188b@mail.gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: [kbd]  Error on 32-bit system with 64-bit kernel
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
X-List-Received-Date: Sat, 05 Dec 2009 12:09:18 -0000

Hi!

Users who use 32-bit system on 64-bit kernel get this error when
loading a keymap:
sudo /bin/loadkeys -q -u us
KDSKBDIACRUC: Invalid argument

While only very few users use 32-bit system on 64-bit kernel (mostly develo=
pers)
it is valid setup and it would be nice to be able to use kbd.

--=20
Roman Kyrylych (=D0=A0=D0=BE=D0=BC=D0=B0=D0=BD =D0=9A=D0=B8=D1=80=D0=B8=D0=
=BB=D0=B8=D1=87)

