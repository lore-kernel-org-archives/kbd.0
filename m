Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECEE218AD1
	for <kbd@lists.linux.dev>; Thu,  5 Jun 2025 23:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=205.220.165.32
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1749165972; cv=fail; b=e2SL0XbwKnJr/xww4+hRJQKjjqZofl80iojvjc0JXQt3s/dkWoDwU5VW1wXZjPIphvrCQcR9b2uVrL/x4pSEoIsI3cHMI0OYfZmm6a0GJ+FWpBYu9jiPzFOCurl0VZKdalVEa9Zs25IHAZpOWF4mj8NgNGyumIx8e8iTzRU/+us=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1749165972; c=relaxed/simple;
	bh=4n7+picMtdlISwzIeG4NJCm2PNucf87p1sJfiTbnCQc=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type:MIME-Version; b=rveYgeKw4Kepr2vk5OjbF22OhyLlhRQGZtakZzCTS0ikrNyr8fqQ8i52+ofe2IeCsjgo+cT0HEKlGNyewLosKnWJEndwqJcXRhqDBDIvFFY44qFqeS7ReOD9SEjkUBrQMy+c7VXLqxLZfeLAGrgkF1sROUnh1v8gn010BVKEg3U=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com; spf=pass smtp.mailfrom=oracle.com; dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.b=SFgRXEPf; dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.b=PgMS2yEy; arc=fail smtp.client-ip=205.220.165.32
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.b="SFgRXEPf";
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.b="PgMS2yEy"
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 555Kvq58031116
	for <kbd@lists.linux.dev>; Thu, 5 Jun 2025 23:26:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=corp-2025-04-25; bh=zfg5v
	erVpZEe1eLnOpuukDE0FjBz2F4cvObHxplmUeQ=; b=SFgRXEPfVa2iNITmRPvHW
	u/g1h2LEX2gCEipk2/B4S57WYuH3I5JDROKuSVmm+cbRKbDlxEREyyWMASnL3qBO
	u7++nd+y0jT81vb09Mo5H/W0TL/GwzV06qa001mz9+dX9ZGMN5JU0cdsbCct7RkI
	RvCBHlsC2DHAi4q4jvhI1mZ3fx+Zyn7rB5OC2p2tNevvJ4nT7bcYtVPZLN2OoBJj
	f5E8ClEIaNxBSfuiATBUdcgmUvgjqE2wm3BRMfdullMpK+BsatQqxdZq6oDPPpG2
	fLL9YZq+QXrckJfuzQ6hg9zCPlJT5nPpERxoHgKqDyDFrYwBMMAhwyhFoVJMyF4Z
	g==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 471g8bq2dp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <kbd@lists.linux.dev>; Thu, 05 Jun 2025 23:26:09 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2) with ESMTP id 555Kw0NL016142
	for <kbd@lists.linux.dev>; Thu, 5 Jun 2025 23:26:09 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com (mail-dm3nam02on2071.outbound.protection.outlook.com [40.107.95.71])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 46yr7cpbaj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <kbd@lists.linux.dev>; Thu, 05 Jun 2025 23:26:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E7h18sRzZGe1qaszXzMhiiWQc4TlruaN164+I0jUPmogpsWaESEjrfaoJ3nhYN9WtoZ26PTxnspaVpJe9WQKcWOG0oEq+bf12z+G/Y0xqe4fPZ2wHSuWSAJD4H+Ovl/C/1BK3eP4YnNvVw650/UIFUKgU478QCbdSGQ1L7RwH1QqEJb6KJktv5KIwQ7PK1xvbKtHuZzyiP5v3RKwDoRUzhwcTosvKYGJQswCMl3XLg/heFUcFJvZdlt69BBO/6AvDFfzqtdwVfYusQTKsi3yCUQwWIJ5PWkz0aZDkgTvu0HKQtGiOn/QSVsi8DDBE0q+fzSg2y9VQQZs6HkAit28MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zfg5verVpZEe1eLnOpuukDE0FjBz2F4cvObHxplmUeQ=;
 b=LxsBofbIYmExld0xoMZAytH8HvcGP9bHvkBE8ZsGtG8EthP64HhCpkzyNbNqdtbZyMbHOdgesHLsp0lu+5c6cEFxZGhfNjg6uX1I56Mj9NXh+rSGmZ/MApSfBfThTHzPBFfiVdpdA/SCX65wpJWYVhkUsxV8CPRIeiA/lkUTB6ytwTrtYNdtuGKvmD903X2EVZEIO53jd5czV6ipDmxaZ+XGIwLu+URnwL514T29v6xRJL4OfUfu9EIK+uwFgdCgIaaMsdTTK/kMgmahJQ4TQEjPwZZ08h0W/3C0Ly5Qg2MrRwIPs2E9I1qAFZq86YP+G2mv/rOMCOWuZr+TvQJcag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zfg5verVpZEe1eLnOpuukDE0FjBz2F4cvObHxplmUeQ=;
 b=PgMS2yEyWQ0Edl/JRSZ1eGdLrJ07aBe+o+4u2pFRx5IrybZK6FF0AGoZl3Z7lQbOdJ7WZyi8gHfawEgprLi3BWutNEY+x9TqOBT+B/u+gtnaPewXjH7ac0L7cbnNU0SK4RLRQh36exLAMXQtgn2t8K13+eyN+zpIzpFFLUE8Wo0=
Received: from SA1PR10MB7634.namprd10.prod.outlook.com (2603:10b6:806:38a::17)
 by DS0PR10MB6125.namprd10.prod.outlook.com (2603:10b6:8:c7::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.41; Thu, 5 Jun
 2025 23:26:06 +0000
Received: from SA1PR10MB7634.namprd10.prod.outlook.com
 ([fe80::5d7d:6585:d28f:3d9b]) by SA1PR10MB7634.namprd10.prod.outlook.com
 ([fe80::5d7d:6585:d28f:3d9b%5]) with mapi id 15.20.8813.018; Thu, 5 Jun 2025
 23:26:06 +0000
From: Yifei Liu <yifei.l.liu@oracle.com>
To: "kbd@lists.linux.dev" <kbd@lists.linux.dev>
CC: Stephen Brennan <stephen.s.brennan@oracle.com>,
        Ramanan Govindarajan
	<ramanan.govindarajan@oracle.com>
Subject: Failed to set font on some Linux systems when boot up
Thread-Topic: Failed to set font on some Linux systems when boot up
Thread-Index: AQHb1nE23LdqmnWeRkqdaWR2BKpCGg==
Date: Thu, 5 Jun 2025 23:26:06 +0000
Message-ID: <C59703B0-B4D7-499F-8866-586CD334DC83@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR10MB7634:EE_|DS0PR10MB6125:EE_
x-ms-office365-filtering-correlation-id: cbeb0fe8-6784-472f-8797-08dda4885893
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|10070799003|38070700018;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?F2xEr9ilosAj+k128fytndOWZC+zU5eW04t6DCqtWymJJMgAzOUSdevLi5FN?=
 =?us-ascii?Q?Mc4OsVKYENBlxZu6oZ0NgCmCWEXSHviggDfE0VqFzrXAciuMHMu1pt0Lnvdx?=
 =?us-ascii?Q?80gheYhjW/cYW8mvMIDJL+bf8+xjUW9KMOhSVwlKdM2vVU2pm5+AHEOmsrUs?=
 =?us-ascii?Q?KISpStNLlEq/s+F60lDHIfS+iOjIdgSUagJzPNHZKAAXrYyTrp92KdVOmEWK?=
 =?us-ascii?Q?M9D1SzGbBhXz0lwko1rppLwjxeh1T/Qz8Y0q7JB4FguG/2qvR0CMiOFjhBfo?=
 =?us-ascii?Q?J201RMtLhFg8r8LRgJaywT+3P/bfElmgGtyDcmqbzsnY1FvPhw8eS/tiFnFo?=
 =?us-ascii?Q?5jZD/pKa55R6Lr7ABCollh3TF8N/XxQbqGWJNWW8ForUkOzoyGxQOCEUWkzo?=
 =?us-ascii?Q?pwM+GjCLkkBuWIb+D9767/DspJjbUAqRihMidviCDwbVjT+X1hjOR963yp7Y?=
 =?us-ascii?Q?BzfUZQa86rbU9ZimBCS/cH4pl+Q9kqe7MOGcdFmcYU6FEm4f6ythWscOqDts?=
 =?us-ascii?Q?8tx6Nst9JzsoHxe02agLqyZP2ahrs55CS6t6ohnt1+A1GiUYSg+guZvfw/H8?=
 =?us-ascii?Q?6ay8wagWw+740r88ftvamtjCgiUxrBJEU8eMNPpBDat4pSIdR7FWUiZ42Irz?=
 =?us-ascii?Q?pqHEB8unjAZh2YaWAapLGedjRyFDnYuO+Z9U0OLZ/cV208WdqT8WbXicdrvi?=
 =?us-ascii?Q?qtIilCTAkGEfqKuU9Y6+ezaNoeH9Ue1ALz/GmXymueJDTVrLMca6TL0hgVFT?=
 =?us-ascii?Q?qs/veOwlL91asrmAEBPotWQKcOtZhfznjxp3MA0pIBENepslZ8WCItltt+4+?=
 =?us-ascii?Q?e7pAVAY5/wZeEuDoGj0zKFpInwk/COTsAh6SrtdWZwSZC2AsdXTLGGva6D+T?=
 =?us-ascii?Q?Yzm1CQkvgQ0NkO5X9gPrQHXzBZ+p2hhVR2Fm6XxDpnKe466eG3g3w6sI26dm?=
 =?us-ascii?Q?UpozOv5kQyUiw7P78my9QimNy2/v0rSJ7DJyjRHWhAO7GfXGDV1ZNWfqWgo7?=
 =?us-ascii?Q?ROM7s2T8bo27RGjTlXskbQJ7gSCwDXWrghbMogEZbOQX/E3NNMOIZTEsPg2q?=
 =?us-ascii?Q?8bbGhppuxFS34NEaL2crGhEvIL00IDP2zLvEjnuR/FGiapTG9YKgsXsWn+kz?=
 =?us-ascii?Q?olXO1EEMYlVXRz3+pCOYiZz2Kgilm5NjYCRCPRVzVmQCBE11S7iyZKYdbU+F?=
 =?us-ascii?Q?D6awV78K3+FOkeb8wgWeMpxV/cY+CIiDGcsBwGDZINitKa5FdXIymBNg2/K5?=
 =?us-ascii?Q?4QMRA6BYbIkizV2fe1MD8xEIKw4Ne+RxKFQtUxZy2+DjKFVHmKAAvA4ptpiA?=
 =?us-ascii?Q?RdPv0vQg82xOJHrbDETs9H3xDyoIeSmUFw92RZXoWL/gDMeskVaSXrsqZBmn?=
 =?us-ascii?Q?Q6B7fbM3BoXN4jkomkXnAicUCDmtCVSRRJoytfRq1DZv1Ost2m3m+X2hAEqR?=
 =?us-ascii?Q?332Nvb2zvjs/T98UktFybsE7Ztc6soY4mvwhMtl2YgAymMmwDWRYYwfpcBSZ?=
 =?us-ascii?Q?8T5YbjNDbyo+0Jo=3D?=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR10MB7634.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(10070799003)(38070700018);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?8cCyBurfRuMa5cZaGbQ1yL7treY8aFRH3yQ6DSAmiYctDUS6nFJyV5BD5ycn?=
 =?us-ascii?Q?BGQgnvoq4y/FVPUhT3BW6vJycYLQ0brR/Czd+5KCWRgwn5mUCLEaDCZLnChO?=
 =?us-ascii?Q?Pt1ne/tJaedS8iiJ2gpklkY1mMykCRFXSI8mzgPm+WdWDOrxc+bis8p4nrlS?=
 =?us-ascii?Q?SUKT6rUvxEtJganLM/Q3fuK8lIQvZYShXPO+bvYO6srE1IQDC564L9QCnd79?=
 =?us-ascii?Q?6eqWpsgcOc3OUhRoTc0W/oVXTqurs5NG6Rf357Q4sSyFJcpdOCFqyvOZUuJ/?=
 =?us-ascii?Q?i0WLS3TPaA3JRnS/gxQDrtNw+MwcaUty0y76h7z2TiuYTLcUxC/wKa0bEGOC?=
 =?us-ascii?Q?wCI4zKNH8qfAGJ5zUunCmkfmL4+9+I7nihka4La8ecrGU3ztTm+drUkk8WpV?=
 =?us-ascii?Q?1+GFQDBVegM7mo3R946dzpJjCau3Ki+ajf6aQJySc/jqWs3X/VM8ylwuP9/j?=
 =?us-ascii?Q?b+xo9XFl5mmaMXBfLuRVqM53dkq87O1+9+ah5lmDIWqvD6sfQIN1QunEPof7?=
 =?us-ascii?Q?qGk5LmjMBz/dfhoOtwMM9NgCJ/TN0SZh44HQfOAUHLEOpU20pp1CwMz8dbVR?=
 =?us-ascii?Q?GzEebF9ztXuqwGMIqMrrS841bz2d0I7C7vp5bFghVMDrc6s2iK7yMDPbL6oM?=
 =?us-ascii?Q?ViLaCuPWuPgtTteh4rAlxw3PnGBIKxOK1dOIcrIlHS71ZQiyBS7cfRdpCAlN?=
 =?us-ascii?Q?VHmAgIv2Eg06GDLjhm90KpwN3d/VRU0hGzl30K0Pp2QpeiVvHlNcS9Y9FOj/?=
 =?us-ascii?Q?nb94Ea/YpatH3kVNr6N4XrWgdAs8+QN7WQMd3aKzREzMD0oIAUJdAnu/NRpW?=
 =?us-ascii?Q?uWZi3xPlNviTowmoDoQ4db2bt2xLZ6JNSytT06ehbXoB5WBvku/eEVTH5btS?=
 =?us-ascii?Q?XQKYRWrPUSJuKiGuNSzgycakkE33N1Ubpm/Uz3am4RFsEguLgTYQmz6pFm2y?=
 =?us-ascii?Q?mMqSZ9kuPhXQ1DklWJXlqZf71JArG92p4DxTlLdGBEr1ceSq6qXLN2ZONgJq?=
 =?us-ascii?Q?tFlhRNogWRFb1ISyWX5Kx3yljd3wfz0fPvaUYcWWMFe87D3fa/N7qLVyrIbf?=
 =?us-ascii?Q?ZrYjnpgSTPJZZ6f5G1Eix9yY6xR/mlhxAXvWvg9XpP2Wl+nB29lnRNqcWgZT?=
 =?us-ascii?Q?c0EO4Gc+Jtlqs523N3z5bjd9LHANX9ATGvBnQcH5Ea99j4G1M3OjTsz6Xu2I?=
 =?us-ascii?Q?Ohw3pYG+fUNU7UjMiCD0S6HaWRDdNEnGrB+2l1OyC2kuxv5tNLS63/8H5OYE?=
 =?us-ascii?Q?PjIHkPkYHdmvD8fPsHseJYBV6hUpQ/N0napn/mDV9O/UGdprBSkFX6hHzuqT?=
 =?us-ascii?Q?3hM+0gv3RLPJgRhoEULkUkcHFGrnXwlV1Xe7SpNtFp9bnrZEsRmnKIWdb0Eo?=
 =?us-ascii?Q?QoYvPqZNvzNV0+ZohZqbCsxesW5SJiyGrIUXp1gHEqsOcIbDGkzot9HswYr+?=
 =?us-ascii?Q?d/3jYF1LMSk05Lp6kppKQJp2RSIn4somLb3Txzv5t5kQnFdeai0/wMvpUrJc?=
 =?us-ascii?Q?GeHI9hdobbStMVLtxGhCa4yBoT+HqpAgG6v7Nf4AXXrPQH7byx+ltO72akqX?=
 =?us-ascii?Q?gM8Ry3MbCY0A+TmDyrLLZXLGQzeJXaCbRfHXY15yNVmUaL9uH0dAmGcdDIF7?=
 =?us-ascii?Q?UxmldK03Jb0aBWYL8mtk1M0=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <C6EEA980FAA6964FB36FD6A852344FDB@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	clfj2KaqVkTGd1gKcAHHQ9IKaSciYthulyVPfn6SPUIfRUtizb+XLnT29R3PnKB7c65ZcMbxeQqJ7WjVdpb35dS9t1UTsCMuJy3kScFxnQCFFfrA5NGRgBhHwe/Rjame2NiynpXqeDtmKbx+ZR7FXd0Ooe5OpLG1FjNqzgW79wJG0YY2p37WCkXWsmmt2NGneWwLL6B8Epg7GVBQUEtbAHxwth2VVkcjyeLOf4go+AejpV8rFoFqj4sXUHxXABjJ095b2eMxfjBf1czxJLFi+XI518wzVw54XH/CdTtZDMmoZvQpnu0HLOdh8SxPk0IUP3Z0yaaT0r0zohw/tCgD52WJgYRWwB+17PR0fuFZnqnoO7nAzyrV4bDfbUiEPojA0BDsmxiS02UUUdk3lfkDyQpHuPdmv4AljxVYP4miE4xfZKbbQqikOAfaySe0GZY+NAIkp1TRkvHUkuqFUweqaK04SGlS5sEgBsaAgyHIo/P5+5CPpqLBwHDH+5q+iw3ShHknFnH40kTwgr7hHGdm4PkzG1J1US/GYOS+Z5jtcu8kEZjhPTEndpk10wCbZ5BADqVRQ+3zdeFvNpJEEQZPsb6r/w0FrFpOQfzPIzx8YzY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR10MB7634.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbeb0fe8-6784-472f-8797-08dda4885893
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Jun 2025 23:26:06.4905
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ljoJtvBAMLKWLFR7AY9bhHJdqDgO/arVr0QH8GAg0alGwQ029ivwpFnIXoj0EA75JokLirLZQLL98U1DsFDD2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6125
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-05_07,2025-06-05_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999 mlxscore=0 adultscore=0
 bulkscore=0 spamscore=0 suspectscore=0 malwarescore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506050212
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjA1MDIxMiBTYWx0ZWRfX8t3WUc415LiZ QR9fAtvEJFIGry0NqN0HyXMTO2HhurGxQePy4yI7Okk4A7Sv7RMpQzooFmOHSkgIgEMjssBtBif 42g4RkbPBvKympOYquu8KWcyq3/AZ0VqOCBi1q8cqFObIOwQW/7FmcsMUCTAv4vV42nN9LVnUr3
 6tUa1dM/gEP2ST42NW1QJjH2i2I+h7B0/j/SqIuq5IeDmatJIKLVnRIsRDc1OPs7MlIn3DF6n76 k8QNvnU2qaW4Dg1fo0Bu3PKGZNT7APYOETscG740ByTGiLTM5Tkd7xQXicychmFjlJt+cT7wG5E XSvOCq2bzRn4JfpvU+ObZdT3smJ4tBX6/hhujqUuLHDwvbd8+OfC4nt7g6C7aMXr0f6olbRBS1J
 5q5qeWZ17zAO9FVyqmZi8Dck6zKRxZgua30los+okoNgLeEXzmoGiNfxV4rwX8um/0iH8OPF
X-Proofpoint-GUID: hrxP1N9PdIfV8XioT1pjUIjER3QbXZSL
X-Proofpoint-ORIG-GUID: hrxP1N9PdIfV8XioT1pjUIjER3QbXZSL
X-Authority-Analysis: v=2.4 cv=H+Dbw/Yi c=1 sm=1 tr=0 ts=68422791 cx=c_pps a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10 a=NEAV23lmAAAA:8 a=saSjzsjsJR_Mk7QYg2wA:9 a=CjuIK1q_8ugA:10

Hi kbd maintainers,=20
We recently noticed that there are some error messages printing to the cons=
ole when system is booting up.=20

systemd-vconsole-setup[1545]: setfont: ERROR kdfontop.c:183 put_font_kdfont=
op: Unable to load such font with such kernel version=20
systemd-vconsole-setup[1523]: /usr/bin/setfont failed with a "system error"=
 (EX_OSERR), ignoring.=20
systemd-vconsole-setup[1523]: Setting source virtual console failed, ignori=
ng remaining ones.

There is also a similar discussion at: https://github.com/void-linux/void-p=
ackages/issues/45216=20

It is due to that dummy console does not support setfont operation. In the =
kernel, there is currently an option to let frame-buffer (fb) console to de=
fer take over the console for a smooth and successful boot at certain situa=
tions. The fb console will take over after there is actually a text sent to=
 the output, text with a high importance set in /proc/sys/kernel/printk. Be=
fore the takeover, it will be dummy console which does not implement setfon=
t function.=20

It looks systemctl will continue to try this until it succeed. Thus, there =
should be no functionality impact to the system but some error messages.=20

There is a kernel/grub param side solution for this. We can just disable th=
e defer take over of the fb console to avoid those messages. But meanwhile =
it will lose the advantage of defer takeover.  Would it be possible to get =
a fix for these messages at kbd side? Maybe block the error messages when i=
t is on dummy console or block for a few of seconds after the boot?

Thank you very much.=20
Yifei=
