Return-Path: <pthom44@live.com.au>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Uk4OipFuOA/t0q9/GMdIjMm+Tv5+nAwoDTw0toROZLIRlFfkZv6AEi4hYoEPuRbrZIegOeYs4I/tp21qPBlBjhO8CmtDBhmHNrNn1hTzIl32UQ6INNT/U4uWJZ5YX8Dqdmy0irg6vDqJ9yZQJk0jDfklljLuEuYKHKKT8dJkSv44G010snz8jPGInmfETg5Dh/cNr8H3aJedZ8oWDV06J1XOiLPAPlPTKYd+WhUxfn7Rn2t/XSzDvoomq/o691V8ENoneKomh8ZdqCab/LxuiK6DIxThs56k0chwxR9HEF5iDFTkGS4ea9Rb2tTp9Zzg+rZSSeQWwvHXiUlr+nylxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vxnyf4WxSaZrVzmbzzZ9D2BQikEur1dBRS/IPP+s5xQ=;
 b=T7EK9vH7cNEKBNneMqo1YIPSXn8aR083wQBsPxEfOlJpuFqwA2BjtqVJuBHIHA7RuzuNunFKeCIKIACF5mMw7iCogyJktu0NvxHgguKR78ASaw/hw9guB5I87jM2oJpmoj3djcH2UwsfS+627C74H7Vm4fOsUXRd7VwtXtkSLyvx7EFVH6YN0loFj9WW9T1ms1CiTdZwDVHm3s67qtG+DeDlsnLTqolpMy0koVpj6mSY+Ot2Zz1N+vn6xa6O+clJTGHjxDSHz9sLmIDBV4UyVs/UP9mqyiI39b/LFCUbo3P68vog7iND5Flw62w8yNDUABQkMJKn03XUEUgubbtz6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Message-ID: <SYBP282MB2382065B7012C71570E79B6EF79E9@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
From: Peter Thomason <pthom44@live.com.au>
To: Alexey Gladkov <gladkov.alexey@gmail.com>
Date: Sat, 06 Aug 2022 08:05:53 +1000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4 
X-TMN: [HDDDIxq6TvRqH5iBHPnunZw6ScEkkVXxPscapBFbzD4V0fOvlzLC7Vi5Kc7AWwy70Tw/jY6GMGk=]
X-ClientProxiedBy: SY2PR01CA0012.ausprd01.prod.outlook.com
 (2603:10c6:1:14::24) To SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:119::11)
X-Microsoft-Original-Message-ID: <fc8ba4822aa8fb64adc274952810928001b8b9d3.camel@live.com.au>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3887fbd6-cbfb-4529-ccf4-08da772eac63
X-MS-TrafficTypeDiagnostic: ME3P282MB3602:EE_
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: I7GDGMI121YE5BlYwQj6mcnhGpSt2Y0OMHEzwch5QqrkZM7CT+odzLoRrn3bazfbUsNdl2aqYgknB1y3k6ssu5tsmoldwssmBmsFG1rdrpWlC7GmwKC566b3y3YISrU6oGiaLLntRZ/HrHj28AqzZJI+lKbA97PN3+gnDvq5KkMVEmuNlspgqqm1fZ3xvuBRgw4FZsuWzuoIF1nQax6zjfY11+cA0PV9atBYuKQywzKgwChNhApwR+XpW1qjAev+9hJRFJ3dL/i1cbwc4rj7/u/8ClufCHJXUA5bXnOwoaE2EhQI9BQ8MpeUlLklXeVKMAJGVHQUv8So1ze9ODUEnv2Y0ZyLh0DdhM7Am85MPPxQtqb9aOnsqtXSchxVF29x37NMI96VM4eSRzCW+wa12p2g/KrvU4GjZq2OBNOvlAXeO3E86mld9iJBzm+/h27Gz04KQgXJmLOeOwYXmM5uqa7MTeK+R+GqEBToHxkFNGUTBmqk7p8TjCMLLBm2okBtCJ6uJXaY/uFkQqEqleDJunFQS16q+Wvef7l0VtOtM7gEZIygdg7IAXWtPEWHqPgMrpMzbwHprLo7Xed90aRji1dRZtim15BNHae5wdfKqng=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUoya1B3MnBJMGpvcjdnbG5Oa0d4Q0hQSUYyT1JYZ01rQTh3cStoQWxQOVVk?=
 =?utf-8?B?Yzh0Q3ZwUEZaeGh6emt6elZtWTdYNzU0OWVBM3UrY1haNDBqQ1ZiTmsvMS9w?=
 =?utf-8?B?cXVkSGp2SE8vUmN1WDRjRTdxY0VCZkVmYURjblg3OHlOWlZvYVBuNVkwcVpj?=
 =?utf-8?B?ZkcvWTY3MzNFTlhjaUpPRGVDVGFLVW5uaXFsbW9GOFR6T3p5SjJDYko3MlhP?=
 =?utf-8?B?VS9nNWF6bTJJL01tL3RUM3lENFp3Nis5N0lHempjR0d0VDl6dnZMY2ZOS2tm?=
 =?utf-8?B?R1NOY0N6bS9vSURnSkhUbW0yRjJDSHM4cU95OExMVDV6UXFiemx0R0N0YWpo?=
 =?utf-8?B?V2hvME9KUzV6bWYzaHJzTEJvUHA5UkpRQ3hod3Zpcmhkb2xnd0hHTUJoN3Nw?=
 =?utf-8?B?Uy9XcjB6eTdZRTZHeUsyQlJqcDBpeGxPWlhoNEorNmZHL2h6bEZoU1YxWVVJ?=
 =?utf-8?B?Y1hkSkZ1MmhrTkxpYU44ZlY3ZXlnZEVtS3VhMXp1cTBCQStnQmFFbXdSVDVx?=
 =?utf-8?B?RnZveDM5dzl6YndwazB2UDJtMGxjTURYZ0g4UUp6VWNVeVBsTUdjUHRQUXRY?=
 =?utf-8?B?all3ekZNblFhQ0kzZUVhV0Y3RnNMVmhlTUxTV0d0Qlh0MEZXZ3QralpqcWFK?=
 =?utf-8?B?dnVzc2hsU05FRGEzYnl0b2dzc3o3UmxJbGZoRVpYS0dGLzB2ZytES1MySEF5?=
 =?utf-8?B?V3dSZ0diOE5YaVM0dGlpOXdPVlUxT1ArajFkaERxUVh0Q0M2d3dZRllySFdw?=
 =?utf-8?B?ck9iWGplNDdiYW9ZbGJKU2lvTjVQZDBzZDFXMWJsZ1RPQzVVSng0TnV3ODg2?=
 =?utf-8?B?NjJaRUh1M2VDTVE0QTBQOEI0MjBkdEV2cStid2t2N2xxMUV4QkU5VXQxS2h4?=
 =?utf-8?B?LzZOUUpSV3pLZ2IwaUw2ZHo3T3h4SDNJSjVhbUZ3NVF3UGNoMDFwR3AwYkZp?=
 =?utf-8?B?REhRSnJUcnUyZEFoZDErNG5jZDQycVlYdFk0UVJ6Yjc0R3RtbllkMGc1NXBh?=
 =?utf-8?B?UEZubzVHZ3NOOHJZcHJYSHVNRzFCV3BRVGlkczFuWWZIMHpSdzRVSkZPclJm?=
 =?utf-8?B?S1BnaitFNGs4M2tEOHNkVWtUblI3NURPc3piTGlITEtndVFGSUFrQ1JLTVNY?=
 =?utf-8?B?d2I3RmRqdWNPcytOZ0szMXRlbU1JVlBxT3hPUTU1aE52SStNeDBta3l0eSs3?=
 =?utf-8?B?ak1EY0FEanMycDdiRG1kaFlKVW0wanJadnpLN0FnL0duSml1cG9teXViczFj?=
 =?utf-8?B?TDZZaEtKNG42L1JkcjJGdUNVRTJteFFSYjFRMlZMc0svaFJYa1dWZDZJZEdK?=
 =?utf-8?B?SFljckJaVUNGUEdXc0NDdUNISWdrc1gyMk1USllzamQxQXJiQ2FwMFZXNkVn?=
 =?utf-8?B?RTVnY25Vc1lWN3BEbnZkMVR6WFpJWXh0RXFiOTBlLzN4Q2tRSitTb3BWaWpJ?=
 =?utf-8?B?S04zZVlqNm1pazlBNGRmTm5IdXJ3a0UwT2FIM2FSclJVa3F4V3FyeUp6NXVk?=
 =?utf-8?B?VGI4T3JBZXhzYlJUNEQ4cHpuWUpDbFNpbzd6RjJpaGp0ZVBKU0hxWGNoeHJ0?=
 =?utf-8?B?WGl5aWRORFlUMG1VeWlhNzk1cjVCUCt4anNYTkVoSUFGVjFSK2hXQkRBSnk5?=
 =?utf-8?B?M2c2U1N0NlNhQnFWcGhQZzAyZUJYMzcveC9EcmhhdjV4Rzl1NUJJZ1BBcHRL?=
 =?utf-8?B?SDVKOFE5ZUZ1WWw4cjB6NGZDcUkxRVRtYVdNZ2l1eU9yOVhrbEtFQWFIWWQz?=
 =?utf-8?B?RnZGWWxpNDdjajBwZVZOL2pPd2tDeEE3cEJBY0kwdE1EZCtnVjJhekFHRlhG?=
 =?utf-8?B?aXdXZGx0ZEw5eHJmckdNQT09?=
X-OriginatorOrg: sct-15-20-4755-11-msonline-outlook-746f3.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 3887fbd6-cbfb-4529-ccf4-08da772eac63
X-MS-Exchange-CrossTenant-AuthSource: SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Aug 2022 22:05:57.2331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME3P282MB3602
X-Mailman-Approved-At: Thu, 11 Aug 2022 13:29:45 +0300
Cc: Linux console tools development discussion <kbd@lists.altlinux.org>
Subject: [kbd] PPKB map file v2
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
X-List-Received-Date: Fri, 05 Aug 2022 22:06:08 -0000

Hi Alexey,

I have made some changes to the pinephone keyboard map file after a
user found some issues and I haven't heard anything back for a while so
I'm happy to get the improved file upstreamed.

Here is the link to the file:
https://codeberg.org/HazardChem/PinePhone_Keyboard/src/branch/main/tty/en.m=
ap

I hope you have a great day!

--=20
Regards,=C2=A0

Peter Thomason
Mobile: +61 458 738 370
Email: pthom44@live.com.au



