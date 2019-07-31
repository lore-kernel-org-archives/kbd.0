Return-Path: <gladkov.alexey@gmail.com>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.0 required=5.0 tests=BAYES_00, DKIM_ADSP_CUSTOM_MED,
 FREEMAIL_FROM,NML_ADSP_CUSTOM_MED autolearn=no autolearn_force=no
 version=3.4.1
Date: Wed, 31 Jul 2019 12:39:24 +0200
From: Alexey Gladkov <gladkov.alexey@gmail.com>
To: Linux console tools development discussion <kbd@lists.altlinux.org>
Message-ID: <20190731103924.GB4417@Legion-PC.fortress>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
 protocol="application/pgp-signature"; boundary="IrhDeMKUP4DT/M7F"
Content-Disposition: inline
Subject: [kbd] [ANNOUNCE] kbd-2.2.0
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
X-List-Received-Date: Wed, 31 Jul 2019 10:39:29 -0000


--IrhDeMKUP4DT/M7F
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

kbd 2.2.0 Release Notes
=======================

The kbd-2.2.0 is available at

ftp://ftp.kernel.org/pub/linux/utils/kbd/
ftp://ftp.altlinux.org/pub/people/legion/kbd/

Git repository
--------------

git://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git
git://git.altlinux.org/people/legion/packages/kbd.git
https://github.com/legionus/kbd.git

Feedback and bug reports, as always, are welcomed.

Changelog
---------

Alexey Gladkov (6):
      tests: Do not use glibc-specific functions
      Update travis-ci
      libkbdfile: Improve log messages
      loadkeys: Close kbdfile pointer after processing
      setfont: Do not close kbdfile until the end of processing
      v2.2.0

--
Rgrds, agladkov


--IrhDeMKUP4DT/M7F
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIcBAEBAgAGBQJdQW/cAAoJEKRaulRM/9Q0ElAP/1jl49NQOBj0OF1K1Vk6p2Um
4LcC71ScNWTSRKwUHSI+j3B1mWbrGNKTG/tAnAFbzMCv4bxD8XMws0ivPT5E1cST
K8qTeWeXfBhI4pGkDNGmxIaxFa8Osou+fHWI8Hd8IFEbVq4T41xPi8gaQqHXWuIc
3Z/awsj8Ge0RHvSAzJw5SCdBmtJltap6R8/494QpGvHY3KndIcLxgBgt/p0yO30T
Bb/DU4QSxUvhsDVT6CP3O3gV26HWZP8dTX/ErjY6th96AQVDag4+W+VHcvm35Tck
LuGtBzA0ObSLm5OX48qOKdU5ggCtkD/73PScRUMjoHQaiL9q1cIHiNh0zIKC/3ho
eTMaf+8g9mhQoA60HlpW8myVDCu6/n4ASdTsJp3RfYXNt3W5SQM5v0tFZbK4AK8e
9C7c76FVGHiVRXbDsiJ2LCA+91IFLfD1ecaOfQzMiiJQFAs85UwANbcEGUVe8hlP
Ss1jjM4aDSD/7MeFJNGjtGWvigWdfCbNT/ADj5J4trN1xy7chBhAOLCtQoIUoBTv
trzp+EWHqQW6ZHNLuRt/iwkYKnboxRGwHGFuKCYDmbA+V4Qfn4/JeuBTRbPjtkT9
28gtceK5UfJhAvAPLAH8+DGjJffXoQNYA7kScWYpXgMtD27hxRZwHyColqUZOqwB
uxfnRMGQ4hz8ckJe86c5
=ge5N
-----END PGP SIGNATURE-----

--IrhDeMKUP4DT/M7F--

