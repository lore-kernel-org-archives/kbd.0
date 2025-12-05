Received: from SY5PR01CU010.outbound.protection.outlook.com (mail-australiaeastazolkn19012014.outbound.protection.outlook.com [52.103.72.14])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C77A2D5A14
	for <kbd@lists.linux.dev>; Fri,  5 Dec 2025 18:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=52.103.72.14
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1764958759; cv=fail; b=JSAtdff/zaM+Z06erDPO6uJng4C+2FKuGEF/TDbQdPWMPlPBsZb7JhhZlFMhnEh3KKMpTHRS5We1IVkBwN+mQZJu979tItZ3n11YeyDiE861EGCtD6ub4NnmCMlMwdcCzw2RpJpr1PluDCWMKMWb9/jiCQyF2eh+P3Bi9qXbxi4=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1764958759; c=relaxed/simple;
	bh=gvvZ1L+UZ/nNt9iliS/VJenTwDtnvu7tZBu0DjZR30g=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=GJiOxp3hZ7mYKdLXRClQ4dnAetKn1TRrFjfrdWmWexQXIkSEwBB5UWREBt8DsjvsNXwquDbBHWkfbNeXjG+lKPTUVdWYannjzW7IZd4mUoPlRTolQ3en7pTtdR44N6rJkeZNzydhvLqEN7zd8iW0jxHS0qqo3Ft0NxTwGH//q7w=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com; spf=pass smtp.mailfrom=outlook.com; dkim=pass (2048-bit key) header.d=outlook.com header.i=@outlook.com header.b=RpatvCO0; arc=fail smtp.client-ip=52.103.72.14
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outlook.com header.i=@outlook.com header.b="RpatvCO0"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SaLp3Hw5eeqkMUs85CwCoMSY1GTFQ2bxlshvzlbm1qYX/jwPMvdoiB+knatl/Bd7y9CweEl6cyGqmSabA6rAcQ7AQh1qVNxlrlTTSmC7lvg2s1HGmYmezdlzwNqh0pcYT3EO6ia4fRAzowHdZQnkPIEze/clN1NOiTdOF4PDmuRrtr4IiY9qH4PUS4kQ9nMdnh7v46yQRrD3dpkMJ6NawJGpIk1iFbEuD1AY4wYPNhEeOYX4vHq/u1czl13NEIC4uOxeCJaMsy6knOD8brvMsoKTKhupKC5rt2yK2ABC4qc49/G6sxkf2uKfLTt04OKZgVInKPG4DNsT7unyVtPlCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kBfGnuDzOF6l2lqNEVRJRqGxRDzcuBxd8EL5FlgGK98=;
 b=kwN3k5oQ3IV0wUh1jdfflLrn8SScqKUsTcYZUmXrm+sik7nxYaDsSkxpBZnazXW6dFC+QHmWXeWK/0Nk40UU4yGMAqpuB0UxSOJG//D1gyF/Yl1ODvfMP1BtEWE4jz2Cv0KXYiaRWgAobga7HcFqivSJbagYYPD+P4VNG7JjUQfo6Gr4pzfvW4nC9fqvC/q8RajK/5kBlFCMTHuuZH8tEYbGzuZjY3QAb2RSkuUC3UAbdlSzuFfj413wX/WpEdSsVeS7dNJ/DGYZ62NQzjmRX41uIYMdIsbuhMNBbU3ZPYHja5wJrjJfBUQ3s4lo/erEmQaPn811E5/zwBb/EotzRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kBfGnuDzOF6l2lqNEVRJRqGxRDzcuBxd8EL5FlgGK98=;
 b=RpatvCO0QIjtS100eyTkcv8VF7rWgK2SibQgF5m6gXtYGiGyEei9KXZizH84BbTxmzKEqiWhauSotarGfZhJhKa9niLmlwouhPZonYH+REzxgWZpsoo9CSaUL2xjO/TKBH8x1FIy5MzhwjslmloHSfouniaxbfQcM3OyvMU8A8k9dRkuSU8wDWKp0hs6a3/k3zZphtv+A495c6GrboJKMrb55Q05Xk6/QELwT6JaDNoPM3yPPEErQ9fzQ2s2e3/IFuHNgdIpJvQndR27DRc6bhgZIQq0qfgADi1tdj2t7rBLmEShqw2CsKF1XYxeohv/7DNWYbYGBAJRAoYVYmwEjA==
Received: from MEAPR01MB2567.ausprd01.prod.outlook.com (2603:10c6:201:b::20)
 by ME3PR01MB6241.ausprd01.prod.outlook.com (2603:10c6:220:f5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9388.12; Fri, 5 Dec
 2025 18:19:15 +0000
Received: from MEAPR01MB2567.ausprd01.prod.outlook.com
 ([fe80::cb53:6357:15dd:f51f]) by MEAPR01MB2567.ausprd01.prod.outlook.com
 ([fe80::cb53:6357:15dd:f51f%4]) with mapi id 15.20.9388.011; Fri, 5 Dec 2025
 18:19:14 +0000
From: Yutao Zhang <tommyzhang4707@outlook.com>
To: kbd@lists.linux.dev
Cc: Tommy-Zhang3759 <tommyzhang4707@outlook.com>
Subject: [PATCH] setfont: Initialize data pointer when resetting font
Date: Sat,  6 Dec 2025 05:18:43 +1100
Message-ID:
 <MEAPR01MB2567EC35DAEE4593965F884CC0A7A@MEAPR01MB2567.ausprd01.prod.outlook.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SYYP282CA0010.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:b4::20) To MEAPR01MB2567.ausprd01.prod.outlook.com
 (2603:10c6:201:b::20)
X-Microsoft-Original-Message-ID:
 <20251205181843.751700-1-tommyzhang4707@outlook.com>
Precedence: bulk
X-Mailing-List: kbd@lists.linux.dev
List-Id: <kbd.lists.linux.dev>
List-Subscribe: <mailto:kbd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kbd+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MEAPR01MB2567:EE_|ME3PR01MB6241:EE_
X-MS-Office365-Filtering-Correlation-Id: 879b3dc5-b179-414a-9188-08de342acbb9
X-MS-Exchange-SLBlob-MailProps:
	znQPCv1HvwXZ5XHxNrJCjRnjimRBgM6SlOFk3y1AT1tU1b9VCQTvCZKqsvWHA7eoZtbD/ra8M4WNJkxMPOqqM0SLz/js3+vmfHHlbr+MiFW1JtXXwPrfohBnKaHhE6/yqXopsiW0uP9MawKvbXamkrvrtcwtK6YtvcrlwR+OCTj7/rA/OPiXcFrLFvW9a6kO83m587RW7R++h3VIZF0Hr7eicG7U/hVbODmhYcq4aVrz6VILRr2iNxDV1ivoy0JZFj7oMqOBGo9sx4K9oQxNLsUjWPQtIg88K2l5/713001ZEeUrW0jVlApqkofgZL++JqVd/lXfo+lB7wGloG2kbtSEP9SUlcvRNV+My2pXc89H4k/Kn7x8uSHb0KTZi/1LIbvsaDk3Wa/6WoSLS+Vsd0PzGTYtMMXSF8c/ITWmSqih9zVP9GJoHR5ZDutNrNeMzHwUPT9Sw3vXEzcbeGduYm+7RyRCCWwYTpZTBRBuFP+r5UGxZryW0i8JDVogHRZ6tfy9lgFM6uobBb5voxFk7gc1GVf+gN2oWITywPPGEnUqqdih+mkvgcnbePsA0I9YH4Mx7GoVqYguf9SX+DmDCAij67QaeMEFWZrzd7NT1Nw5vsxjzKteBzYz5C6RA/3YIdx0PcKNxxqiI8qKEHi1tuJ86Hx3GTg2nbkdtkW+PN9JbogZTA+k7jPPNAXZwTZMiZBP8JILepKP8QlnLNlTwKIOC7rh14DVaZYfuaj+b+eehE2qH/Aq6RHpDgvzWwDqKiBOfogDoKk=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|461199028|19110799012|8060799015|41001999006|23021999003|5062599005|5072599009|40105399003|52005399003|440099028|3412199025|26104999006|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?aXBvi8+/uMm7yOeZegyzEm44aVJn5Ss8EdWCEOjpTRfUTrtE3AU+p1gXMOpX?=
 =?us-ascii?Q?q8cVMfAtH4+sDSxWPrCakMY8QDdxbK5WD9XZHKJhqtwrISEAxwlXzahXLOZP?=
 =?us-ascii?Q?VOzto+wVSO15zpvbwZKAsrcPsj+p1GOXGYJnkj/ofhmSBbuKPERuPrctN3Jf?=
 =?us-ascii?Q?kn0s+TlrC9QQc2+VWZpn5MhmP3xULYqiYG9/23mbtEMAGiKqnhHZIGTdWo4b?=
 =?us-ascii?Q?r/bE2cMDXg4W0coOM9yZ6EGRUyzoyUMo91NxVUK2WE1YxS785ajk6wQXy1S9?=
 =?us-ascii?Q?geEssQRDHbv17IO56ptvYfBgjR3vcG+68quKMHyZrT7r4V4AJ5PULMmoDXyW?=
 =?us-ascii?Q?N0KF/yBo6odFfRI6ttU67/h/aQH7kfWgI3tOH+AD2nk6IhAV8jbsFpAtNO/m?=
 =?us-ascii?Q?uojNsib8hoiaEjFN7dmewRS9w4pfOoqz7L8MDSZdBqrf2D1VGINY2CqS1aT7?=
 =?us-ascii?Q?HCBaCvOFdoG7D+LOKwx+MxN36pzujUvEjxVfvqQbMCBGuUpzHAzWhEDNQEqh?=
 =?us-ascii?Q?DxUENcSUOL9XZKWsHKW3GFULEn0yY7z/zLJnDIGp4yRW6IgvuiDKG9ruHZDg?=
 =?us-ascii?Q?YlttV57Lp+5+fIOgKb5XfPwmTj3lW6BnrPPcZftxk+FKJtzHICaH+JsEFtvK?=
 =?us-ascii?Q?10THSJnuOhHFiU+rFVFpJ8gxPIlbIjaqK740k58aoHsNLIAtJhoCVdX2D6yD?=
 =?us-ascii?Q?oV7NrExT9Kfl97FKLq5ETeJjthlCawlu/t+JR24kUMl2xkR84JziSdgbU1zH?=
 =?us-ascii?Q?t3psmShpl7utcbHmjRZvwpNMteYG0Xw36YDMUMeVmtMcbj4iAAJ5gXeDpVdd?=
 =?us-ascii?Q?VG5tk3de0swihWvH37UH6f6V/45Bjt+BTjQSSqN3SuhDMILqJvtKi6xJxjmd?=
 =?us-ascii?Q?b02Y3FqjZkt9vIhvY3y/Epb7azeH0lCcvmxjVJjnQf+xK26ZByIRxMl+FzQB?=
 =?us-ascii?Q?0AdNKp1OO+fC78M7yzKoo7xGNPrGm/uXMGcu82q/ytbPHIajRf71Vz6XwsoT?=
 =?us-ascii?Q?8MgRhjRNzQkLXUkhTDQwRhJUP81sfOEpxkj5c73kpGwq3AvkCsPAb38CrVcU?=
 =?us-ascii?Q?wxEaw28VL8FS78o4ZmS3p44qSA07xzhJGyC3J5NtFinebO+N1ntknNpT4NEr?=
 =?us-ascii?Q?8LHY6ahmO+rGUrKOE9Yd8tmEiU4K+TzL3Xe0dcM5qLjSiekKglOVtLgzuOHr?=
 =?us-ascii?Q?qjTC0Y2GioDZ+fp6w46EALiy2JSL1H7owum4VzhO6b/vQVSycW8gwHaYxv5T?=
 =?us-ascii?Q?vs+kSjpYPxWugeXzDQnDUJ4B6BTKQILlIPkiw+TRTBxJ9CdjXWp5xl1fyQ1c?=
 =?us-ascii?Q?FQw=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PJ0T/LQ3R4lR9yoxA0MZobhCVOc7ksv0CAKjtRf+y0v3zJUJgBb7qZfKU0Xi?=
 =?us-ascii?Q?8UJ3Mt3/pAcS5eEvnKGAegLp1OrVilIFF0oCbCebnV05u3eXZamaNDtKqsnE?=
 =?us-ascii?Q?vXpZTGgu+BOb+HUzt7IAnHNAgNIsW5Z9mRnrlSRQFPm9VPfrSneR4wFqJHOh?=
 =?us-ascii?Q?Pc/wnh+qsZT+OjWEpIfi5qXbjCxwD6+pORlRkcg/mHa5g1EKC0WISXcLEuyf?=
 =?us-ascii?Q?hIB8GWwmKG6IzEy7I7BMhOzqLbOps39uadaKthMGhFTfkb6PD8O6HNSNnuEs?=
 =?us-ascii?Q?F1TngHFRbhI2OJ6qoDHlIONjVqOPJdJjTWyojEj4E1W6yfyLfuwxEoheZPW8?=
 =?us-ascii?Q?k6/qg7DntIuGUEGD0+voG1Ja14bJKO6dx2jJ6W4WsRfPrAJkBXGYUIimKrUW?=
 =?us-ascii?Q?E+Bui3XbeZPVrSP2q7WOlkTv/e39Kn3XAd6tr72sdwjTIKDGnPr7ljG6Wx6W?=
 =?us-ascii?Q?N5U0okC5YPUO/aZfIShLmToZ/KV1WIRYv9qNPJ2Mj9TYzRqwCmWaLbcAiRu4?=
 =?us-ascii?Q?zWVz0P/bU0m0Ay4Y2ArKt9H1fAJka3zJk+pwePTXNtVbAKhxLOZ3a4sVi+C7?=
 =?us-ascii?Q?M+YIzwGFk3ibtsOFRxxaYgmECSwNtSYyRvyiZErikNmKpq3f/WlJ5o8XK4Tk?=
 =?us-ascii?Q?kzdF8KG8hHUrEpzCaETFi5sCLogP9yOXIfLYEGzgUZXOVT5GysFXWuuMsMhS?=
 =?us-ascii?Q?L14pnLHFQXbfDbE5U5VlqXdmY/P6f/eGg2nqOhzM1IvPM7Ye9jGpzRI+Lau3?=
 =?us-ascii?Q?GkmK+TM7pBML1H3Klu9crPirRPSkZY1EZZIQRO27dybeoZHZxorb2KDTTPda?=
 =?us-ascii?Q?JbbD53eiUSKzhVic+IsdLg0s4ymQInY8/aCmf6BFqKW6IQk38o6ftsbQoJ7O?=
 =?us-ascii?Q?MErQe86S8sRxN3sJuSDu2yKbG8+lnwYU887gYjlSt8BJb+SBS2Q3tAkEorjc?=
 =?us-ascii?Q?ErBg9GO9eIOps7cuot3bDDybYx4MhFGS3F174VBnvsvIFHfJdiNx2x6l2yvk?=
 =?us-ascii?Q?hSELnvtg01mQzeMJYzq4uRUtVqHQSO7Vv6WcQEhp512r1TEXrSP+HSTeisTv?=
 =?us-ascii?Q?dBT3AexMd7qz/8z75A+OjdDKsZNJJ9PQjQgdZI0qH+9Bfna2i98mHbRO0Hnj?=
 =?us-ascii?Q?EmTOkj+T49IYE3Och8U2GEGwOCbeuueBdY0/DWPHMWN7VOQpwltY3FCkI8eY?=
 =?us-ascii?Q?90DZboN8V1y0w/LlaXEHqKQ7K7cAjmoqc/Xr6pCUp7G3SdvLn7TeB8VSdi6x?=
 =?us-ascii?Q?fgTcRRK8KOHAC0Su3lr7PfJoH+AzXgC4aQMUJbloVuDMIpp5mxxCEVNleB80?=
 =?us-ascii?Q?LSCtP/+INXWK+xdK6gOU3DuV?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 879b3dc5-b179-414a-9188-08de342acbb9
X-MS-Exchange-CrossTenant-AuthSource: MEAPR01MB2567.ausprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2025 18:19:14.7390
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME3PR01MB6241

From: Tommy-Zhang3759 <tommyzhang4707@outlook.com>

When resetting the font to default, the `data` field in the
`console_font_op` structure must be explicitly set to NULL.

Previously, this field was left uninitialized. The kernel treats a
non-NULL `data` pointer as a pointer to a font name string. This caused
the ioctl to fail with -EFAULT (Bad address) because it attempted to
read from a garbage address.

Signed-off-by: Yutao Zhang <tommyzhang4707@outlook.com>
---
 src/libkfont/kdfontop.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/libkfont/kdfontop.c b/src/libkfont/kdfontop.c
index 8f132ff..4f1f0d2 100644
--- a/src/libkfont/kdfontop.c
+++ b/src/libkfont/kdfontop.c
@@ -46,6 +46,7 @@ kfont_restore_font(struct kfont_context *ctx, int fd)
 		return -1;
 
 	cfo.op = KD_FONT_OP_SET_DEFAULT;
+	cfo.data = NULL;
 
 	if (ioctl(fd, KDFONTOP, &cfo)) {
 		KFONT_ERR(ctx, "ioctl(KD_FONT_OP_SET_DEFAULT): %m");
-- 
2.52.0

