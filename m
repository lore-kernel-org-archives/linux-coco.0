Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583579;
	b=F+DL4yeWREkpLAxIqCwUrkVMatqPhyP3aL3oK9F4zf8j8oizf8Ymenk953dOVN3TDm1c
	 GXbfMtnJotWa+c+vW75Vxn69WwQ6DLS40d+JugNibp0x4Izf7wi5oRxFT0oU1jiJWTL2t
	 qumWlWYbOafXh224oafjk9PCVzJVX1gi/ortQe16UEm2h6L/KfV8Ej+HhmrczmXhz8cHa
	 MWMYNzjHl8v2lWh7vpNHWsgZIzWoFSqiYs/uAE4/AjKcQyaouYPlA/E7sms4R/4fxwurc
	 fqY6gDnBGI+rGGjZqTjFWjzXIbgxmxLikbq7+vW2GJl1bAJnHvc2cUAaI8vqkqPX3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583579;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d1QOqINoGDj7UGGp1iiZ2YiSFif70vMzQjySlTPfSfA=;
	b=H6WEUtpXEzGzIfn3Yb+tD7nzGfUWCS1V/Nh0xASma7g593IH3tenlXBGycGIRq7uxZ5j
	 4QuivTI/z2tyL2AkHZDfp8/WM+C0OD3zUCOV7Nu3RFcubpA/WZ3fhrZvtzCBEQD/b+Daf
	 1boO2dSOHp3SZNZ627a9083ijQTiYYaxENncbfNsAWhJy1gMXjfwmkRKtxXSP/enC6mzH
	 N7krXpcNuI/jAPlHHMpaRfY1mB8v5YJc+EbKYTH4i3rb9KeUdyalqtRF1R1yh95vLqjRG
	 g8iwm1oXUsqop1409GJtrNEIg26Zq3jM39d/pHFIFd3O3tLVyDa1gXY0VnPkAEWu19A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMYv6Z+y;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8BD606A6BB
	for <linux-coco@lists.linux.dev>; Fri, 18 Dec 2026 08:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8BD606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMYv6Z+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583579; x=1829119579;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d1QOqINoGDj7UGGp1iiZ2YiSFif70vMzQjySlTPfSfA=;
  b=jMYv6Z+y/nZQo2Uy08ENCvp+0Dgi22bAKkDbvkUzQYisGz4Uhtpzbm/K
   6Jz0jEQHqPdTKldleoJYN30uS8wIXUhd7O2FF5E8ALTyyx4LLv/wPseWa
   Fh1zQLfEMKWy83dzqkhJhQpQ1wAmMQ1nBiF6TPgTJ+ZdtUoReoMy2k9XR
   8kz+/o036bi/gx77e+cas+USP/eDNGZ548Hg56TOvk9SdQKeCvay2lZ98
   5Iqo93nwkvDwUSICA0b4T7Zzb1kvOswGAGA432QRLBqGp9e3ZxentI5de
   1WK76BD3mxvgBfLsgGPuG6/pnjWC33F9fj41rfq8hZi8c2ylPxCVo65qV
   w==;
X-CSE-ConnectionGUID: Du+3bZzGQZSykjXXM6TbnQ==
X-CSE-MsgGUID: GG90Ll81TzexaqkAfcVmJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654482"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654482"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:18 -0800
X-CSE-ConnectionGUID: ep8FWnSQR9u3RQVqJ7gFBg==
X-CSE-MsgGUID: BBUWw69eSkuP/5MXXryWAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103383"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:19 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@linux.intel.com,
	chao.gao@intel.com,
	binbin.wu@linux.intel.com,
	tony.lindgren@linux.intel.com,
	rick.p.edgecombe@intel.com,
	nik.borisov@suse.com,
	kas@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [PATCH v5 06/11] x86/virt/tdx: Convert the handoff metadata reader
Date: Fri, 18 Dec 2026 00:43:10 -0800
Message-ID: <20261218084334.21974-7-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218084334.21974-1-chao.gao@intel.com>
References: <20261218084334.21974-1-chao.gao@intel.com>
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

Continue converting the metadata readers to the table-driven helper.

Add a mapping table for the 'struct tdx_sys_info_handoff' and walk
the table to read all its fields.

Even though the structure has only one field, add a table anyway for
symmetry with the other classes. Adding a field later then becomes a
one-line change.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- Collect Reviewed-by tags [Binbin, Yilun]
- Explain why a table is used for a single-member structure
---
 arch/x86/virt/vmx/tdx/tdx.c                 |  6 +++++-
 arch/x86/virt/vmx/tdx/tdx.h                 |  3 +++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 13 -------------
 3 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 8dac851699e7..73f0d5df9d77 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -467,6 +467,10 @@ static const struct field_mapping td_ctrl_mappings[] __initconst = {
 	FIELD_MAP(TDX_FIELD_TDVPS_BASE_SIZE,	td_ctrl, tdvps_base_size),
 };
 
+static const struct field_mapping handoff_mappings[] = {
+	FIELD_MAP(TDX_FIELD_MODULE_HV, handoff, module_hv),
+};
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
@@ -1394,7 +1398,7 @@ int tdx_module_shutdown(void)
 	int ret;
 	int cpu;
 
-	ret = get_tdx_sys_info_handoff(&handoff);
+	ret = read_sys_metadata_table(handoff_mappings, &handoff);
 	/*
 	 * Handoff information is required for proper
 	 * shutdown. Refuse to shut down without it.
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index 8bd8928c1802..720e301f599e 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -78,6 +78,9 @@
 #define TDX_FIELD_TDCS_BASE_SIZE		0x9800000100000100ULL
 #define TDX_FIELD_TDVPS_BASE_SIZE		0x9800000100000200ULL
 
+/* Class "TDX Module Handoff" */
+#define TDX_FIELD_MODULE_HV			0x8900000100000000ULL
+
 /* TDX page types */
 #define	PT_NDA		0x0
 #define	PT_RSVD		0x1
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index cdf0c648e5b6..87ecb2cc8741 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -40,19 +40,6 @@ static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *sysinfo_
 	return ret;
 }
 
-static int get_tdx_sys_info_handoff(struct tdx_sys_info_handoff *sysinfo_handoff)
-{
-	int ret;
-	u64 val;
-
-	ret = read_sys_metadata_field(0x8900000100000000, &val);
-	if (ret)
-		return ret;
-
-	sysinfo_handoff->module_hv = val;
-	return 0;
-}
-
 static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 {
 	int ret = 0;
-- 
2.52.0

