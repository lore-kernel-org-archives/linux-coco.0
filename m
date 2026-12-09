Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808148;
	b=KazFXNOj1/LyISCfE9/2Cp8c161tC/2ZyXzqG8+oXk45DTX9U8gqsJayIyHzTKmt6E1q
	 FRluCh7Y3HxaT1drFlMb7+UvDjlv5vMI8AbVU9e6eolqFa5JJP35u1PNCBH/pxnzRNIpk
	 FbunxCiXdqk0w6feRrgZDGPSQVj8mnoQbCz/ekezoCipJlKLZsNI6M/HvcZGuLCJWmY4j
	 txgYDoU6BhGk1+gIJwciW+ZIkwxfJQLFRomPZP2sDS+cY466e0SSDXULOXqpnNI/Jx57P
	 lOtuRblzcYk6APsG+Qgl1USCBWMmngo9rUOTNSOl7DswgjVSQ6foQwHCoDoXgmNBxWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808148;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yP8vT/O/DOQYCrZEvR/nKDVn+KSaeoEj3h9C16KntHg=;
	b=EUI/VpRtl1gOpLSuuNZfO1P+o/Ld0azqirIdwXOiVgO1eyOMvRJ29QfsXQ1QwnabvCYO
	 c5MIEVppUVXaTWIMQVdPsD+F/Yx7vhccMw7fojERnqbRfGRLI9HuBmXQfD8gV1bpYOCiU
	 2uDSEYo95EAp0KPtLbDITZelxWUhnCBkOsDkHXqbzD3coyP8I4VdBREe2+OKQmpyaAIjC
	 jv+OwhGJvZmBpUSde1bYjDBrBjMKoNoyVGllcqSECVo2WUpyptnJGUgACHxkvYLPSO+z/
	 JEdivWj3Og7dONakF8Itb7KEwofD1F8jFe8sku8gQejWmiL8mdM5jzfALMSWF3vTeLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=09TPZGfO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013030.outbound.protection.outlook.com [40.107.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5FD606A32D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 09:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=09TPZGfO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W//v/Q7dduWogVeqUGZpN/OERt2faPLnC8+LYdI2j8+udzq/8Ucqr+TIcVQL3hycuqBPtM8S8fUIDurc6viKFuaiE363BIfRn+zgFB/Hw8OsQVLa3TdDEGeJN7B7Jn8UvrLagwVyRnokaBUqcteW2js+PX8R5dqC/iPa/bRdnlWxuMiuBrlFe4SdG2IQ9ZgumDHtwyy69P2yYz7Ff+AR4Qrntq6SRvm56jJ9BJZk24CWk3dZ2mIsA4ujXCthMlPHXD0fCfUOFmb+TyoDWsFtb6YVNJUrQB7xPfzLWfVAhtonbyxZd2l/MlUQ9fmry1aIdOWjSd82lUfr8YlE4FpK/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yP8vT/O/DOQYCrZEvR/nKDVn+KSaeoEj3h9C16KntHg=;
 b=jR0JWVOIuHtBzRnpJzRfdIr2gVYJ92nusbbeJeHU8mLR9Sx4/h2KWTwMqqWKKUAe8d4ZBtrCFIoFBDuRsMADR7rWokh3e1Qs4Lret5/cN9YSb3AfT67yJvmkm1yE+xehLbKNWk+9v04UyXzC+oWEdrgJlWg7f4cDzoWgZWXqvXUHhRG1uaTb/1Cl20TAle7ijLcQauqgSVaPze/YaJMK5GGlXsToplzFr9qyqb4y54I/qgq4e3bEs3ixCf8RxERVNkzxfzQsOsr/+9lQADhtPBqz7LBkg3CNmShut1eBqnvnhB++Hf+MzIwNWXYR/7iAqoXlATiz4n6vANAmqaWQog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yP8vT/O/DOQYCrZEvR/nKDVn+KSaeoEj3h9C16KntHg=;
 b=09TPZGfOJ6CcgM+yitLGt5p2wTN30wKx76yf0FOAxHR/B8QdMaagiTEDX1g53I516SWhHhLv56xjDXsPXl9e7xkRD+b6Bzuk1kEC8A9ZlLN7txQRzw1BVeDb5ITu9yQ9cFhQ2sITQPUVApKYgTsVXc9TBcWrG5CpJO/UpVjxRVs=
Received: from IA4P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:558::6)
 by DS7PR12MB8273.namprd12.prod.outlook.com (2603:10b6:8:ed::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 09:22:21 +0000
Received: from MN7PEPF0000014B.namprd04.prod.outlook.com
 (2603:10b6:208:558:cafe::50) by IA4P220CA0008.outlook.office365.com
 (2603:10b6:208:558::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 09:22:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014B.mail.protection.outlook.com (10.167.254.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 09:22:21 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 03:22:21 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 03:22:21 -0600
Received: from [192.168.88.3] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 03:22:17 -0600
Message-ID: <59cb9e71-4a1d-4464-af00-de69cbe09f2c@amd.com>
Date: Wed, 9 Dec 2026 14:52:11 +0530
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/sev: Fix string I/O count and retry in
 vc_handle_ioio()
To: Yuhan Ren <kh05ifr4nd98@gmail.com>, Borislav Petkov <bp@alien8.de>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Dave Hansen"
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>, Ashish Kalra
	<ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-coco@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
 <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local>
 <c1f74a53-18c5-49a5-a14b-54ed226fa409@amd.com>
 <CAOFUVe6Q91S_rFP90mYxzVG8jv79zgUK6GDC-pYf00a8iLhZ+Q@mail.gmail.com>
Content-Language: en-US
From: "Nikunj A. Dadhania" <nikunj@amd.com>
In-Reply-To: <CAOFUVe6Q91S_rFP90mYxzVG8jv79zgUK6GDC-pYf00a8iLhZ+Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014B:EE_|DS7PR12MB8273:EE_
X-MS-Office365-Filtering-Correlation-Id: 8472f31a-56fb-4d5c-3cf7-08df55d5edd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|921020|261102123227099003|10067099003|261028144727099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|13003099007|18002099003|22082099003|4143699003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZIz6mYNHUs/6X70DBdI+vbrHzMBk5E6uX0AR8zph0bXWCqx4/Kj+a7EE67jtRHD+ZUdTcv8FCRQpwfDl7W+mWCzKlD4rAlUBXgfje0nOgFt5P0miICsKlducLF3YVnsNwbrfc34swYJItSgKQwf80JkCC95a0UqT24zQLqRuFGalgvfU/yqQmb1kx2QiSJuArk/wy24CErneHhWuh95ht8HY5Xp7GoVTNNiSco5rxIsfGvLf5R0++rtOcHAM7TFFtVso/aVlapEAMyONzz2tqz41CzzmSw7qndwBeYZ/16DsoempKADrZRGQX4mkKztKhBDeRuOnQ4ChptWL2gtIuS+uoyCh8vez5T9hi2uD/R27GzTpqDC77XdI+6xEncWCgj4hK70nPIGw/HbpZunYwmYjcROnkt/85zqNihIw25/8+igMFNVlYW5cpzNxEGC7rTFcwIWCvDQb6jARn64FVM7lGuj8YmYBGrke5amF3ZbeonjfQhPB8n2HQcc5WnfzXUIiSH6j4oeq5s4HF6JOq3SrGz502T6bIHA7Zbk+HQie48VV+AjQfL1C2eNFZLrh/TLDvPEHixWPI3uwFblTwVKMTOoNEIS5EG+xWBeeky1yYjuNVK0e+QOsb8bb7JG9m30ih8tC+XG2qxuOpbkMN3BSqv8pxfcjTYX4yU4hw8du2Brghv+ISEWK2uhqFwuSgL84hWCU1xygsFXTTNxigWz7ZiTz/C6KjtGMKrexADtyMN17IpolFSuDiyHPpcY5
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(921020)(261102123227099003)(10067099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(13003099007)(18002099003)(22082099003)(4143699003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kUPn7XtoYcpvB7XmMDVa8G+ZrSdRehaZ/LP6LB/4o40VinQJk+fFD3U8r//FkrfJqN+RMl7TLbrakh8tiZJZrRAZkoGf4w4fHOlDXlmpdTCUtjQE8hFGbQ4A+vHsnJSx45HoyvpRPkeWo7SFK5ElO5GPV6QPSH2XqBdZ1PYE8MEtAUKlvewDxnzmC/lgGXFD3iH9W/2X6AAOniDacWWxFf/eC3O2sBr3tcoQmEQ+PaFaHBemfuoP4A3dhsgKaa+MiMU5PAcccmlnjbpJJGdno/K+20ZXHw+hmQVesdpqs6uIxSAHXzf7ANNtI9PS4WPkUgIVPcMAbLtOlZ5wTfOjjaAfsC82rr9GkFbSdwX0WzI4khFRu2LQa++tTQ0fz3PBc5DP69KUvOxGN0EBYMOmTOcIuq/D9xlcenjg6AdLdnvvtusyRIqeTobkT7ZqZolV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:22:21.5900
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8472f31a-56fb-4d5c-3cf7-08df55d5edd4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8273



On 12/9/2026 1:01 PM, Yuhan Ren wrote:
> [You don't often get email from kh05ifr4nd98@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> On Wed, Dec 09, 2026 at 11:24:20AM +0530, Nikunj A. Dadhania wrote:
>> On 12/9/2026 10:02 AM, Borislav Petkov wrote:
>>> In any case, Nikunj says tools/testing/selftests/x86/iopl.c is enough to
>>> trigger this. Can you confirm?
>>
>> A correction here - iopl.c triggers a different bug, not this one.
> 
> I retested on v7.4-rc6 (292ac9b693fa) in an SEV-SNP guest: the iopl
> selftest fails on outb 0x80 as Nikunj noted, and with ioperm() both the
> non-REP insb overrun and the 64-bit REP insb livelock (RCX = 1ULL << 32)
> reproduce unpatched and are fixed with my patch.
> 
> One thing worth adding to patch 3/3 (ioport_insn.c): since it already
> maps a PROT_NONE guard page after buf, an #ifdef __x86_64__ REP INSB
> case with RCX = 1UL << 32 and a short alarm() would catch the 32-bit
> op_count truncation livelock as well (unpatched hits SIGALRM at zero
> progress; fixed advances into the guard page with SIGSEGV).

Sure, I can add that as part of self test.
 
> My vc-shared.c hunks sit above line 406 and don't conflict with patch
> 1/3. I can send a v4 with a shorter changelog against v7.4-rc6, or
> Nikunj is welcome to carry it in his series -- either works for me.

Happy to carry it, but let us see what Boris prefers.

I would also split it in two, one patch per bug - the non-REP
and the count truncation fix.

Regards,
Nikunj

