Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814751;
	b=XTHvqnvfRv0o5y+zvoD9Kv+E1TqDg84UHr275Zo21l6oy5qiuwUr6h/7RVmEoz39/299
	 iUGaIDFqXLs5KoS3JHRswOZGVBNknS4qS3tRS5bXmwWjCfcjGeUQLSrp9WAJTeWGpg91c
	 Kq5XDc4MvCWFNmb2m2oP0Ud/3dwtsdKOhQF7ZUuaPnBYTwAyQrkl7RVkbbukLnpANu5rI
	 XcsGqW+f9bqvdBUi1e7fc52iAsnPoOt1D0ATBHf9ofjl6bmtIhnKp113jepOW/ACKwi6B
	 QgfL8TIsqIYtiZjjOJogiVKO1ZkqT/uO1WqL1fUyHGDb32sTQvX6OxecNCve3b+i6vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814751;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=JHz+TSDubU6lekF9GP0aD5K7ljWRMQMWo9QmkmWJ6yQ=;
	b=j0KfJzp3WCmuAnIqU6M+Cnx6HbrQNfiNAPlP7MABpi5YD2bHaI+DrOrMQbG48zURxH6X
	 TYiwAYNj+/C/oY0wkZwadN0VAQLaXaAi/KdphWHaJsnaLaiOkTHg82L7Kiyst5BJhDHsW
	 n4OetQIOz5mVu88Nuh8+NeG9UP4Sx0li7zKdod7Ru2YXLpY/dZ14fsZKTXutWfcnKAwZd
	 m/PCNsbZ6Rc0BH8KyV8Z61212/Yxtud8SixvwgPslovH45Qvfs4S5bCk/LNEn+aqfyTRc
	 O6qA3GaI6nD0xAV9eQ/wmBiPB2hilY2b/A5lfAm1kK6r4d8n+/LHkn5c4WEckG8Pxjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="iZ/qVjYa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.8
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013008.outbound.protection.outlook.com [40.107.201.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4009606A32D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4009606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iZ/qVjYa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f5TMTYBxArM3vFDg9LukzQPYTMyekQR2idC+pJkrYQz94kxK2iX0xMmhsAUFkE17ZLDY4d0ftRR0KakLTDp24M8krKInRIN7qS8lDt9OleIB2C50Gvj8lDmi9pNznfEzkVoJh1dOthLOHvK5QklSzcobXPp49nxCSA+pNje7KlGOGUDRB026rCLLqL88XQomV8iEtbubiJmst2Ccvusgwo0TgxnBYzzkR3RJJ2ckYA2yNrKk1USROroOJcKMzPuhlTlbDKbObbuuw4tXA+Yw6SP91F+LfoNxnpiaIV5lLa9yKBCdt6DTn1ww3i+sEir7bKFTyIvr/BMCszPwxshKTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JHz+TSDubU6lekF9GP0aD5K7ljWRMQMWo9QmkmWJ6yQ=;
 b=k8QV2Rw6aTXGKrwbQXGTadTewOAYvZxk5msP5joumFS/BvBjX7t8InKkX0koLoV8nOoMGlYqphUf76B9T4TEHvR+yq1T8qawhxtPSW0bbfDQyfER8mOx6kIaYN2bEZbuzEKPl/fVBfauktVzEzWQzRtKMO7YpOQ/oUxSN44HZU61SRNpGO1R+vZ4n8u6EGx6gu0QEwOSsKowQKfjjeC3rPv6brepHb0FXk/kw+rsfd8yyCyJSqiImMj7wGH5i9tfW0x94Wfor2kdRIqEaMe+nyKilajmLniUtxPcidMHmBDGCACHQE5eedwnQn3Sv4DA5TnwyeWsAREadAo2KLR1cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JHz+TSDubU6lekF9GP0aD5K7ljWRMQMWo9QmkmWJ6yQ=;
 b=iZ/qVjYaMajum4AcYsdfDoHvkAxasJ0ZVYl6H2cbHUjgBU7agGpNOO47QsDwFImYBoGIvr3/Q3ujwb82KCwfxO3oTF6hsRzn9FWF82+U+KEeNEaLe6mRZUFIqNlslcYOFsvdTyJDmvwwgZb0LzEpCJpqAhKWFuPUiofbnrrBh/s=
Received: from BN9PR03CA0490.namprd03.prod.outlook.com (2603:10b6:408:130::15)
 by MW6PR12MB7086.namprd12.prod.outlook.com (2603:10b6:303:238::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:12:26 +0000
Received: from BN3PEPF00022BD5.namprd03.prod.outlook.com
 (2603:10b6:408:130::4) by BN9PR03CA0490.outlook.office365.com
 (2603:10b6:408:130::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 11:12:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BD5.mail.protection.outlook.com (10.167.248.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 11:12:22 +0000
Received: from gomati.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 05:12:19 -0600
From: Nikunj A Dadhania <nikunj@amd.com>
To: <bp@alien8.de>, <linux-kernel@vger.kernel.org>, <thomas.lendacky@amd.com>
CC: <dave.hansen@linux.intel.com>, <hpa@zytor.com>, <joro@8bytes.org>,
	<linux-coco@lists.linux.dev>, <mingo@redhat.com>, <nikunj@amd.com>,
	<tglx@kernel.org>, <x86@kernel.org>
Subject: [PATCH] x86/sev: Release the GHCB of an offline CPU before AP creation
Date: Wed, 9 Dec 2026 11:12:06 +0000
Message-ID: <20261209111206.119777-1-nikunj@amd.com>
X-Mailer: git-send-email 2.53.0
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD5:EE_|MW6PR12MB7086:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d3be71e-c906-4785-7904-08df55e54c51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|5023799004|261009223027099003|261021135927099003|261021121427099003|18002099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	e0zct9h0CfViC2qLtHchVcFl/24JVnvO/5OGjnLkY8Ss+7u1kP0bzBtM1NHPMAHPEhWoXQ+kf7NFIy9U0iqMDzV/kbp6hqaLcOwgvh90RGX1PyGpJiWKTaY1EmTbpiFgAvTRxKFqGnV4S4xBxp0W24LGFRjOdr2NHBKcVA2QzO+MAV7BHBylYisieHWc/nKglVkY/7lcdxlNGxVNscVBF2RC6Of8EwdnTM0ni5kgRrgnkamQinNjRx4VCnPLALYhz+GA69C1R4Zpj4EKnfjSwYZC1w1VhBOqhERz9Qja1z0WMpTz1kL0HOkLIhtob04sdzT2ye87VmHhnb6+ubTiv5oFI3bJi1br6RthukNa2fZv9eVaLILHp1QFLcutzGsAZIRUfY2DHWwbLqVeMUiZsE2CMIKU9o+S9FAGadPGXeVdggxx/rTzGnUQcUURKhOZP4oZZ7gxrQ3rxOiB/3wUwh2/pvn/hRXhdABahsY0eHPtPaYVbGk46eA98dGaiFNNt8PejapYe2DFMVC0XprQ5vUdyDHHes8B9TqqDcpSvIkSLumD+HlTRGeh/qLcBdzhxW6vcDE/Ay5V5pH2RUSbaoZaAXebkuHN5YK9DV8xfqHru2k6rwPN06OHiykjXkwkx8DrGoCbSGz29hgjWJQaaSLwfT512tE6l2VeRBkfRNe4jirELE1LuuQiBHwtRTqCqK/uqG7VsO6jvRYMtjBoWA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(5023799004)(261009223027099003)(261021135927099003)(261021121427099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LlF4WTpBpqHKsttVFtXwO+MUSt76NNZLn54k6BYXOCOZX8rddfZh/kv4bzZ/lz2+gBR+Hv9EAPndVOunf+bzTWtWL4EVLnk0jWWhwx9voRAmyKP+POg6Vs2l/1Oaf+jZLwP7nC/9luPlYYZCKf2TICMgZ2vHQhm/8SC+9PQyY0JdjcY8tWm9g2Uvtl+0qjRQbf+fP5skQAPhgJPQlF1MWEdUzVnz6fE9I4vo2Mif41K8W0Ur34MGEkUy1ziAwcLDK6ef24e3lhFaxk4rVTCHyejlH78T7TS0FxZFM78r5mBVemhVuvpgRcMYcAOlJAJDO++LO50h188z9HXB0ACYYFEkR3vaincNMJ5g4mvW63+aX14zVq4F9ewQLRgOd73JxfGUq5jKRuBHoF1JDuJ5ZD+tIpI6IREkHKkh7i8fKXzSKB9+bTKRwJGRO6S7cxjg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:12:22.5750
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d3be71e-c906-4785-7904-08df55e54c51
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7086

An SEV-SNP guest panics when the kernel brings a CPU online the second
time:

  Unable to handle #VC exception! GHCB and Backup GHCB are already in use

sev_es_play_dead() stops the CPU in sev_es_ap_hlt_loop():

  sev_es_play_dead()
    sev_es_ap_hlt_loop()
      __sev_get_ghcb()              <- gets the GHCB
      VMGEXIT(AP_HLT_LOOP)          <- under SNP, the CPU does not return
      __sev_put_ghcb()              <- not reached

Under SNP, AP creation starts the CPU again: wakeup_cpu_via_vmgexit()
builds a new VMSA and starts the CPU from it. As a result the CPU never
releases the GHCB, and ghcb_active stays set.

The CPU then falls back to the backup GHCB. When the kernel offlines the
CPU again, the loop acquires the backup GHCB and, for the same reason,
never releases it. Both flags now stay set. The next #VC on that CPU
finds no free GHCB, and the guest panics.

Do the work of __sev_put_ghcb() for the CPU before the AP creation
event: invalidate the GHCB and clear both flags. The CPU is halted at
that point and starts from the new VMSA, so nothing holds its GHCB when
it runs again.

Fixes: 0afb6b660a6b ("x86/sev: Use SEV-SNP AP creation to start secondary CPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Nikunj A Dadhania <nikunj@amd.com>

---

Reproducer: In an SNP guest with 4 or more CPUs:

  for i in `seq 1 5`; do
    echo "offlining $i"
    echo 0 > /sys/devices/system/cpu/cpu3/online
    sleep 1
    echo "onlining $i"
    echo 1 > /sys/devices/system/cpu/cpu3/online
    sleep 1
  done

Without this patch the guest panics at the second online:

  offlining 1
  onlining 1
  offlining 2
  onlining 2
  smpboot: Booting Node 0 Processor 3 APIC 0x3
  Kernel panic - not syncing: Unable to handle #VC exception! GHCB and Backup GHCB are already in use
---
 arch/x86/coco/sev/core.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index eb2e853e950aa..0149aa905c2ca 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -757,6 +757,7 @@ static void *snp_alloc_vmsa_page(int cpu)
 static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 {
 	struct sev_es_save_area *cur_vmsa, *vmsa;
+	struct sev_es_runtime_data *data;
 	struct svsm_ca *caa;
 	u8 sipi_vector;
 	int ret;
@@ -864,6 +865,19 @@ static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned
 		return -EINVAL;
 	}
 
+	/*
+	 * The CPU in sev_es_ap_hlt_loop() holds its GHCB. AP creation starts
+	 * the CPU from a new VMSA. Therefore the CPU does not return to the
+	 * loop, and does not run __sev_put_ghcb() to release the GHCB.
+	 *
+	 * Do the work of __sev_put_ghcb() here, so that a free GHCB is
+	 * available at the next #VC on that CPU.
+	 */
+	data = per_cpu(runtime_data, cpu);
+	vc_ghcb_invalidate(&data->ghcb_page);
+	data->ghcb_active = false;
+	data->backup_ghcb_active = false;
+
 	/* Issue VMGEXIT AP Creation NAE event */
 	ret = vmgexit_ap_control(SVM_VMGEXIT_AP_CREATE, vmsa, apic_id);
 	if (ret) {

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

