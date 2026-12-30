Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594374;
	b=n5+WZotTo838T12E6WDJlDI5q6DMlgjlnjYLFLu5aP2fyG7v+Y6QxRnDzRpnUysUNdHi
	 2GSDn8NK7xny8Snboru8ixhtQ8RSni7Kn4+srs5pdT7izGXBYAyDvMld8pNjtK3K7/CLp
	 vgNb3eBK1KNZcVqpNbe20Eakj7mJaSnTlWGl6+hbBK6xBQDUtTrKTXWMoOeCkWHKOXv5J
	 eLlYYWl7H2GoX+5Cu7XBnl3jptZUnQ2cScCZUtr9BL173t5002FTTYkStTSxMz9Q6M2VC
	 MzsP3D4hYF2bPrE+wT7vEa13nnidyHYwftxR8r27J7b4ARYJVTb0TiDgi/2NoEabVQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594374;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C5DrHUymNlUSHEaUS6s/qMNsmPY8oUxmAJ6UpYJPPVo=;
	b=dA47QTi+smKKZC8LeLwu+NQpVdT9gBTE07Ho3EifcYczJfh3KD4RTHOZ5+cwwMl+G5Cx
	 soXP6LTz08TeEDKr4GjAQFsr7BqExw5D4ECkZDe75VP5gLthu4KjvXw2N915Ng+tFaHZ4
	 vBHZ9o0qZoKbwPH5dNhd6yYcPVCuFWranX51gXzJ/D3Jxd0YnEBb8LLdXhItrJFD+sSMk
	 TB6hszHqa8Wye8lr0s1T6gvRWYt6x5kubpn4/14HNmfcDYuME1ySN1uI9cZ8SUwORHjz+
	 7iCz8//S7rymklvx2xxDacbhp5uUphD+VFELPnrnAWJBcxScMboyvi7v6GY4T/x8HLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=l0PWhWAf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010038.outbound.protection.outlook.com [52.101.56.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53408606A686
	for <linux-coco@lists.linux.dev>; Wed, 30 Dec 2026 01:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53408606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=l0PWhWAf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gob+M879RXMc0+p4TeDWkSePSPwXeHIS1CvqrTOgpAdMStAi1g/20d+bm3PHCt1JF1UQw4vV3QOQJXQFsMraqbkcDGvXtLDy2KE8gl19JudF6S0IWIB7pVP+/HxBj9W7wgZ9oRo96pL7LsHe9oRK9+fxYoyeH+ez5mtcDcbycy7EofA4DrtO7gWtTvqT9JGcOGNDyobfY8G4GX1cc8mO0RQXo0XYRpVD6ojEfnxPhwDueWSAiqkg2KVi2uR2PPNqvza7I7swcurnB019SwiErj6E3DwLsf/I8iDBWg+3WOu2vzKU5ldNfN6AAyFS3uTcYcQ0yv5J+8vS3ADNqU/FTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5DrHUymNlUSHEaUS6s/qMNsmPY8oUxmAJ6UpYJPPVo=;
 b=TLCnVVQNJhV3gGdH5Zbiscs+6wFpEvzJNbtQvSnhE5WdP/pdhegS48Vww73MTVRDAwFigMHq98Wz661EX2jyGgNUgXQRomr5iqmNT4AXCvlDjl98qL922U8FV4KpmMDRJBazAcaWJIEwoKs6oN5q+5UfUZDzvtOHS4FjPzM6XVlWI6K15TUD+/SMu3rLmRxghGjwRkI1lGtvV4VORfBymEicYIy30bIPh/92meB2ZD02xtwt7UzTqrrncaVKRfNoGLm2MPk+1CGU52x3v94D5fHcZAYh6Tp+HFv+jJNyx7nKwUfPVngJnUX5IdWiYpaxsYR1yVJEwPUBMKI+LPaeaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5DrHUymNlUSHEaUS6s/qMNsmPY8oUxmAJ6UpYJPPVo=;
 b=l0PWhWAfNWlnHhRwGDBqvjZCty1sW6mc2Exzq3F6YBWj11rn0qvdp+VEcd5Rbwb8ZJ+DHQ5kwpmc7074taOaNyZn9pPa7MWWAlPak8nh2Ine5h9OvJW9Y7GQdUNZFebWQ3OrfM0X2VJtukxRj90StC1+4SruXKW2C1V+zMm7US8=
Received: from CH5P221CA0015.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::9)
 by CY3PR12MB9680.namprd12.prod.outlook.com (2603:10b6:930:100::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 01:32:46 +0000
Received: from CH2PEPF000166BF.namprd04.prod.outlook.com
 (2603:10b6:610:1f2:cafe::71) by CH5P221CA0015.outlook.office365.com
 (2603:10b6:610:1f2::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 01:32:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166BF.mail.protection.outlook.com (10.167.252.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 01:32:46 +0000
Received: from aiemdee (10.180.168.240) by satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 19:32:28 -0600
From: Alexey Kardashevskiy <aik@amd.com>
To: <x86@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-crypto@vger.kernel.org>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	"Tom Lendacky" <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>, Aneesh Kumar K.V
	<aneesh.kumar@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner
	<lukas@wunner.de>, Jonathan Cameron <jic23@kernel.org>, Kuppuswamy
 Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, "Tycho Andersen
 (AMD)" <tycho@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, Eric Biggers
	<ebiggers@kernel.org>, Michael Roth <michael.roth@amd.com>, "Luiz Augusto von
 Dentz" <luiz.von.dentz@intel.com>, Simon Horman <horms@kernel.org>, Stephen
 Hemminger <stephen@networkplumber.org>, "Jakub Kicinski" <kuba@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, Randy Dunlap <rdunlap@infradead.org>, Alex
 Williamson <alex@shazbot.org>, Vinod Koul <vkoul@kernel.org>, "Christophe
 Leroy (CS GROUP)" <chleroy@kernel.org>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Takashi Iwai <tiwai@suse.de>, Sanyog Kale <sanyog.r.kale@intel.com>, Timur
 Tabi <timur@freescale.com>, Rijo Thomas <Rijo-john.Thomas@amd.com>, Alistair
 Francis <alistair.francis@wdc.com>, Stepan Ionichev <sozdayvek@gmail.com>,
	Alper Ak <alperyasinak1@gmail.com>, "Pratik R. Sampat" <prsampat@amd.com>,
	<linux-coco@lists.linux.dev>, "Santosh Shukla" <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>, Ackerley Tng
	<ackerleytng@google.com>, Fuad Tabba <tabba@google.com>, "Xu Yilun"
	<yilun.xu@linux.intel.com>, Alexey Kardashevskiy <aik@amd.com>,
	<aik@ozlabs.ru>
Subject: [PATCH kernel v2 2/5] crypto/ccp/tio: Do not ask the TIO code for the SEV-TIO command lengths
Date: Wed, 30 Dec 2026 12:30:34 +1100
Message-ID: <20261230013037.2314048-3-aik@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261230013037.2314048-1-aik@amd.com>
References: <20261230013037.2314048-1-aik@amd.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BF:EE_|CY3PR12MB9680:EE_
X-MS-Office365-Filtering-Correlation-Id: f678cd25-4586-4b07-f509-08df6614cec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261021123027099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Rm7hCoAMRVgqAg7No8dm/qQv99bRzm9pynVn1as8zO7UAVro1T/XRbYFaqbtHAe/flDDFiXQtiHEy06JoC3blgPLoKLPRE2hUjp+tZHTSRWInQ6SV1sl0MKEFAAImEIp/2yg/jHeuMkMY3As1ovDJxi8ZDenTqk057SiZAJmdNEwsOJXj8Z2HV7bk7+/pQGZbNtGSZo792gO02aq0hnDBaWxpolcUPK7snw8iy7ZlDEOnuhMHqCNaDdwGfNQOkM/DCr6aSGg14QUt2oX4wv3NHxW1JaS9XPsAUjV35AVByiofyYjJ6CjeXNzW9QUH7Q2a9hwr8KbwXAIffI8VfRRkk4OS0ADTaVnGYLCyX9yQXcV555Jyw8Utn4VGtysLIabiH86GonK2OYvNtX5y10A3tdEgDS7pCu9YtgNf04K4ezdeRU1wdF/Ac3KQq+lKZNsF9VVcKTM2+tkvpBw1h6VHbHusfqQm2o4sVryaIOZ0GseuBMhzvoSrpTJah73PCPln2rlSg0aTdiiuCslnJOLEPmYSwxwPgw8ojBtF3FHsa5Vt+vV53CQsw3xHhhrTItE4GLdtp0JaQBwPAf87Z+nzv7tdqD8cq8TlR409RyGwGsUXcMH6uOI0QszrabpaXhvgtvAZSUujpRX3G9+E9FUjEFdtQDaKCZxv4dpB8Y0lvgmYFkJyeLAQ9Hntry8ppHLXMqfmfvSI1JDS31L91yj4Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wE5nyalqknAKZDq5286uHpGVt79h6L5MZ0IE0TVKPApIz2aVuP1cgcPHh9uTwPXN/N0dwrRDlIlCLDbqpIbnNSZ0mPwmt0ReDxKLcxfAysjCLZnHL4QvTXiPdYV1O3tOC6tJKKGZTND4smpN6n927ZrLWj9657fS5lMIX5C/Tj27V2+KsXd/1BRoDrPaOOeI+/LS9/YTXCaGv8wwQcKzYYaSUA1Mf4K/QVCbjnJJydpHoWm6xY3K/HKTcs1ml6UTIrtKUCb8AocokvMQMpxTntf21v6RKVv5oIJG3CydhbfHcbcm1M/Vnds9NRpFUL2C7HJWdHKrnLYmMRrooRonfZOvMKHeH1mYZSQpFauRpZEEY10X+p/D3Z8EKnfNLOn5GcarcKNXqAjm+1QHD+s5yqWnHzz0JCWQIvXJ2p20bKAgiEZcxD79xsyOrkdo0TUr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:32:46.3581
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f678cd25-4586-4b07-f509-08df6614cec2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9680

sev_cmd_buffer_len() asks sev_tio_cmd_buffer_len() for the size of the
command buffer of every command it does not know, which makes ccp depend
on the TSM code and its list of commands.

SEV-TIO commands start with the length of the command buffer so take it
from there. This is done only for the SEV-TIO commands, i.e. up to the
new SEV_CMD_TIO_MAX.

Since the length now comes from the caller, make sure it fits the command
buffer page. sev_cmd_buffer_len() checks it while the length is still
unsigned and returns -EINVAL, __sev_do_cmd_locked() fails the command then.
Remove sev_tio_cmd_buffer_len().

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 drivers/crypto/ccp/sev-dev.h     |  1 -
 include/linux/psp-sev.h          |  1 +
 drivers/crypto/ccp/sev-dev-tio.c | 13 -------------
 drivers/crypto/ccp/sev-dev.c     | 20 ++++++++++++++++----
 4 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index d5e596606defc..6dc07f4b9b1a1 100644
--- a/drivers/crypto/ccp/sev-dev.h
+++ b/drivers/crypto/ccp/sev-dev.h
@@ -84,6 +84,5 @@ void snp_free_hv_fixed_pages(struct page *page);
 
 void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page);
 void sev_tsm_uninit(struct sev_device *sev);
-int sev_tio_cmd_buffer_len(int cmd);
 
 #endif /* __SEV_DEV_H */
diff --git a/include/linux/psp-sev.h b/include/linux/psp-sev.h
index fab62228f9817..4f8060931517c 100644
--- a/include/linux/psp-sev.h
+++ b/include/linux/psp-sev.h
@@ -150,6 +150,7 @@ enum sev_cmd {
 	SEV_CMD_TIO_DEV_RECLAIM		= 0x0D3,
 	SEV_CMD_TIO_DEV_CONNECT		= 0x0D4,
 	SEV_CMD_TIO_DEV_DISCONNECT	= 0x0D5,
+	SEV_CMD_TIO_MAX = SEV_CMD_TIO_DEV_DISCONNECT,
 	SEV_CMD_MAX,
 };
 
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
index 0dc314e28cce6..83856cd98551c 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -847,16 +847,3 @@ int sev_tio_dev_disconnect(struct tio_dsm_data *dev_data, bool force)
 	return sev_tio_do_cmd(SEV_CMD_TIO_DEV_DISCONNECT, &dc, sizeof(dc),
 			      &dev_data->psp_ret, dev_data);
 }
-
-int sev_tio_cmd_buffer_len(int cmd)
-{
-	switch (cmd) {
-	case SEV_CMD_TIO_STATUS:		return sizeof(struct sev_data_tio_status);
-	case SEV_CMD_TIO_INIT:			return sizeof(struct sev_data_tio_init);
-	case SEV_CMD_TIO_DEV_CREATE:		return sizeof(struct sev_data_tio_dev_create);
-	case SEV_CMD_TIO_DEV_RECLAIM:		return sizeof(struct sev_data_tio_dev_reclaim);
-	case SEV_CMD_TIO_DEV_CONNECT:		return sizeof(struct sev_data_tio_dev_connect);
-	case SEV_CMD_TIO_DEV_DISCONNECT:	return sizeof(struct sev_data_tio_dev_disconnect);
-	default:				return 0;
-	}
-}
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index ba0325979f61d..6f37529a9cf0a 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -200,7 +200,7 @@ static int sev_wait_cmd_ioc(struct sev_device *sev,
 	return 0;
 }
 
-static int sev_cmd_buffer_len(int cmd)
+static int sev_cmd_buffer_len(int cmd, void *data)
 {
 	switch (cmd) {
 	case SEV_CMD_INIT:			return sizeof(struct sev_data_init);
@@ -253,7 +253,19 @@ static int sev_cmd_buffer_len(int cmd)
 	case SEV_CMD_SNP_COMMIT:		return sizeof(struct sev_data_snp_commit);
 	case SEV_CMD_SNP_FEATURE_INFO:		return sizeof(struct sev_data_snp_feature_info);
 	case SEV_CMD_SNP_VLEK_LOAD:		return sizeof(struct sev_user_data_snp_vlek_load);
-	default:				return sev_tio_cmd_buffer_len(cmd);
+	default:
+		/*
+		 * SEV-TIO commands start with the length of the command buffer,
+		 * other commands which are not listed above have no parameters.
+		 * The length comes from the caller so make sure it fits the
+		 * command buffer page while it is still unsigned.
+		 */
+		if (cmd >= SEV_CMD_TIO_STATUS && cmd <= SEV_CMD_TIO_MAX && data) {
+			u32 buf_len = *(u32 *)data;
+
+			return buf_len > PAGE_SIZE ? -EINVAL : buf_len;
+		}
+		return 0;
 	}
 
 	return 0;
@@ -863,8 +875,8 @@ int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
 
 	sev = psp->sev_data;
 
-	buf_len = sev_cmd_buffer_len(cmd);
-	if (WARN_ON_ONCE(!data != !buf_len))
+	buf_len = sev_cmd_buffer_len(cmd, data);
+	if (WARN_ON_ONCE(buf_len < 0 || !data != !buf_len))
 		return -EINVAL;
 
 	/*
-- 
2.55.0

