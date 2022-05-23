Return-Path: <pthom44@live.com.au>
X-Spam-Checker-Version: SpamAssassin 3.4.1 (2015-04-28) on
 sa.local.altlinux.org
X-Spam-Level: 
X-Spam-Status: No, score=-1.9 required=5.0 tests=BAYES_00 autolearn=ham
 autolearn_force=no version=3.4.1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JBIuHv0yFtx79hwd+he7gjzV7E4no3ivzkFD09h2vbZ+i5741tuiKmslRa9MOdjwhwnUQKnruCp2071HqAC+uMmbRw9ZwyGF3fSuUpkRfcOFpc3ogggp+A+nKJ54EACWDopaY5Jcz49dBz9N8z/B7FE19lb17hkQXNulKO7rdHKVkDwyhIyZ9YtZWn831RFsBjymXDLZtVedkmEPVNjv3J85ClNodcUYk+DrqHsQNUWKm8j7sHbt9059xXYka0/BPr7vzOt6T6lZHxk0qO//9V3je4ZCD1a44Jm1S4njD5Zs9LxK1kBa96vVVB37pfbSaGDehtkpcJEo/hoe1cQF5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4sYVUnNcvaPj3TTV+41OnLNA/6PPOWcvOdebTyz5Puk=;
 b=BvXwyYd35ZuJiKej0s8hJSEydGXWCOU0rUvw/1RTIKMt/qShDZu1bi9+EJIfpzQRfy+dR81TmgRi29+cVHcX94c/nqanv7sJSZIukUNM7JlKxQfnYydeNVnd1gPWuePpJo46okyNexBQAgbncrLCCDXQF3CYKqFHjR+u3ltID6zq668dfidHyFdcJgw72nerK/D0V7h3vIyS9v7MlXOvpOpEaF6aL+5cvxBYckbemC+sxe8w22Pt8rPFKmjINo7XOVEmG9Xn4rUHnBeUnjmzwW60kOT4fieT8SQmcsCCqjdGKywSxvKw7Uyo5Eg4tiInX/kBhRYbKbKX3RJB+OgP9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Message-ID: <SYBP282MB23822FF4083EA4671C275EBEF7D49@SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM>
From: Peter Thomason <pthom44@live.com.au>
To: kbd@lists.altlinux.org
Date: Mon, 23 May 2022 11:26:30 +1000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.1 
X-TMN: [Zp3WugV0tJAkQKzj4+bM6j8ksqB9f91iniEyk/hX9KtP9uTDmUe13Oa1zUjKNFuHz65n38sxozw=]
X-ClientProxiedBy: SY6PR01CA0033.ausprd01.prod.outlook.com
 (2603:10c6:10:eb::20) To SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:119::11)
X-Microsoft-Original-Message-ID: <c792744d2481f5ddfbc8bfcd0419291f19ad0c99.camel@live.com.au>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 70597ca7-45b9-43f0-589c-08da3c5b449e
X-MS-TrafficTypeDiagnostic: SY7P282MB3833:EE_
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 0++iyiFyPQyrvk4JaiIN+nw61hPyopRjzRLLHUbiQeD8oKO+uB7RDKwU/u0u8fjxmx6VKaEw9jDbg/oZ+o8mq74X6AgEmiR2I2BIP2mlgM1KonOy9gyKC42RalnS0LJyasJ5ayfoTUOsPMibj1RzMB5/9Zogs4a5pZTSXX8en+iunvYNEtKNnLzRacG/g1uu4FekUG/uBYj5Jipsf7VXJ+1TkuRRbfF42iGEyijWBrWE/NwOG30WmAiWQU8uTNiHWlYV+mgDts5szI4es+JyxIu+SruXHkHSwlSlzuWVfW83SCuPXCBKexyMParvyldiRe10kHx0oczcJRT85JWeeyyUxkYD2pLH2vIzze/vc9jwh4IbTnrP9iL/Zq1xLEITUO/H8m50iTf4fSTMPo4QZDZov3w+S7SoQ5dgj0gXGufV1XOBiijeBQfa0G1PT/gyOQNMUWQE6jJ7uEFRD6dEBAysq7e5WuHPQB7s/VnlEdNcrUOnY5X8jH9Lgy/jVjYbiOPv/Is1H64Rp8sFJkCG5zjm+gazbjghrYsRUtvnkOiErF/XjoTsDFvuU2/RFqi43+8hnQdBysBG0LarLkPtaCWJhB5A+VvGXuRxW9jWlAYRp2unn+6YxW+yyWxSBcPw
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZGhjaEtISjBnamRESU5PMXFrSWxwemM3YWx4QVFxdmptVU5JVklMQ1hnK2Zt?=
 =?utf-8?B?QVh2Vjdldm5XUU44VkIzYThMMUY0aUNyV1VJcHhSS0I1aUR6UyszM2V2QzFy?=
 =?utf-8?B?djR3SGtSNlZGcmtQQmJyWXdVRXBmZWNZUHB6MitLWU1FWWEyaURzK0ZOSXcv?=
 =?utf-8?B?QWRJVE9FZEh1YWg4bWRZZHdXMCtkQ3I2enR6R1dlWmsvdDFXY2szdTEvK0hO?=
 =?utf-8?B?OEQ2OGNoWXg4Ymg4RWdBeSs5TVh2UlJKNUk0Y1duNms5MkFRZWU3Y1liekpM?=
 =?utf-8?B?ck92aWdoNUw1cDRSUXhISi85SVVoMmtBUHFaYnpJQlQybEZ1emlCLzVUTDhG?=
 =?utf-8?B?UGFpUHdyVTYwU2xxMXUxdzdYYy9rM3pycTJhQnl4NkthaHBEckQwTXE0S2Qx?=
 =?utf-8?B?N3hhekd3Nmx3b2M1MVlnU3B5ZlBxVXR3TjJtMWVzSy95bGIwUUlic1FYTGdY?=
 =?utf-8?B?citGNmRzT2swM1duRFpGcnpiREprNStvdzZ3bEd6U29ZY3IxbWpXTzZkb3hR?=
 =?utf-8?B?K0dGQVpyVWhiY1d0YlNxOTBIZjg2Q3N5VElPcGYrTmZsNkV1NjU4SHBEbW1K?=
 =?utf-8?B?UDBXaG5OVkFpbi9FY1kzekIvMXlSNHBiTXZydVFMK0ZBb3psWXd5KzBLSk12?=
 =?utf-8?B?RU9HY2FPSDVuNGZaRjQ1MGU5aEpQMmxpOWJuYkxwK2hFbGpSWGRpT3ljVmhZ?=
 =?utf-8?B?emNXWWRKVmY2eWhWd0trTWZVTTZ0QnRaRm1QdG03azRUTDFXamNydkVVUnVh?=
 =?utf-8?B?YncwRHVJVnJDUlhTZjN0UjdsSVNaaTBDSmZjUGQ4UGMrVXRjSVU0Ri9lQnNP?=
 =?utf-8?B?dFY5K0dUVEFUTVZYa045WmdxVS9FeWxaNm44YmF2eE41VEIvaU91MjNrK0Ri?=
 =?utf-8?B?SHJHa2Z5Z3h3a3FrblhuQWNyUGFJNGc3ZnJ6OThoUFEzM2RVYkM3b0FCSVlm?=
 =?utf-8?B?aWlmRk54eUxxVWdNQlg0ZmZ0Q080eXZJYy81ejh1MGxqbml5cG05ZVpIcjdu?=
 =?utf-8?B?TnM1bCs2TkIyTmgyUm9Qd0prRW50TGRIV3BMOEs3UzBGMFYwQm5nOG12ODdm?=
 =?utf-8?B?bWhPNm9sWVpmQ2syREMvb0JkNlk4VUZDSDBtUVQ2ZDRZTVd6RFFtK1RBdGtS?=
 =?utf-8?B?YWZ5TVJMTDFHeXRuNThPaGVuMXB6dzVxTDNxU1cySG5LTEdpa01BMCtTY09l?=
 =?utf-8?B?Y3RNd1M2Y0JPVG1rR3A4TFQ5S3hRcTRVS3M0QzBoMWpqYnpiQ0dlUnFweFha?=
 =?utf-8?B?TmVMVWx1YW5NVW9MVVg0UnZlMUM5WHd3cUVnblZVZUxsVlQ2Q0hzUkNwQ3ZW?=
 =?utf-8?B?N3ArRUhFdk1INXRKR0VybEJ0UFZLS1RKaStEU1NlNzB5KzlHbVdvWEtsZ1Fm?=
 =?utf-8?B?Wlk1ajlnY2h2NmhVMlNWdXB2T1QvdHNBTGs2ZkFUNlQzeTRKTm9FY3U0YzNM?=
 =?utf-8?B?MDRRY2NWRzZtalBxcTBCY25jNjU0eUtBanBMT2M0dW84YWJiK0FaejZkeURa?=
 =?utf-8?B?TXhOKzVBSTAwYkF0bUljSTA3NXF4UFFnb3ZlQjNSQVg5VW9uWUMwZS84TGhQ?=
 =?utf-8?B?WWRvM0dzQldpWW5zb0QwMGtwU24wUktZT1FEYi83Sjk3NTlNUWtseHFaT2hn?=
 =?utf-8?B?Wmc2TC9TTm8rcHBjTXkwd0VoSFRsbjc2T2w3dXRmZ09TZGw5M1g0L2UvOThv?=
 =?utf-8?B?c2JzZFVMT2dqRTl1eG50dTBEWHV3QTA5aFYxdzZMRW0yK0RWb0hmRENHVFlB?=
 =?utf-8?B?RXZXQmtxWXdGQm1Ib29XOUs5YXYxbHlxcGMvZmdwN25tbzRvcjVsSmdWZGhh?=
 =?utf-8?B?WjNRV1ZQVEl2ZjVWTm1lUmdXV2xWOHFvQmY1VWVHc3JCUG8yNDhPN2VTaDFm?=
 =?utf-8?B?ckRsZlFZV0QzTTY0aklVV0RudHFWNlU5R3NkQVByeFJERVVxMlFOR1VuVXkx?=
 =?utf-8?B?djlFVEs3Q1F3VzN3SUtYK2h4NHMrWDl5Njc2cWhUQ3FrUDBCaEN6enAyNUZu?=
 =?utf-8?Q?AJ/kYruj2F8V2CDC7jDR8ZZZfFfIIY=3D?=
X-OriginatorOrg: sct-15-20-4755-11-msonline-outlook-746f3.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 70597ca7-45b9-43f0-589c-08da3c5b449e
X-MS-Exchange-CrossTenant-AuthSource: SYBP282MB2382.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 May 2022 01:26:31.9452 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P282MB3833
X-Mailman-Approved-At: Mon, 23 May 2022 14:23:00 +0300
Subject: [kbd] PPKB map file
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
X-List-Received-Date: Mon, 23 May 2022 01:26:42 -0000

Hi KBD,

I made keymap for the PinePhone Keyboard (Linux based smartphone) and
was wondering if I could get it included into the package. I have
included the links to my repo for the keymap file:
https://codeberg.org/HazardChem/PinePhone_Keyboard/src/branch/main/tty

And the phone:
https://wiki.pine64.org/wiki/PinePhone_(Pro)_Keyboard

The whole keyboard can be moved apart from the meta key, space bar, and
the enter key, so I used that basis to write a map that can be adjusted
so the user can move the keys around and still get the configuration
options that they should expect from using the internal firmware on the
keyboard to change what the OS sees from the keyboard.

Pleaase let me know if you have any other questions and have a good
day!

--=20
Regards,=C2=A0

Peter Thomason
Mobile: +61 458 738 370
Email: pthom44@live.com.au



