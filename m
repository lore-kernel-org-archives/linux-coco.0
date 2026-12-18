Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583580;
	b=G92tvd9pZ5tjwoKEER8OyLv35pZloTLJ/FSYlaNXNVzBW7+beHLdsxZJaZGSUWcyzc65
	 d7J4Ju514XYEnnuSul6/j//4ZX2M6vvqYh7ETF69y6F/0wdYFFZFFmI9or36ZKPfm+0Ui
	 3ep1repi31MyQa7zZE0YnVXV3bm3tOh3wxxYaM5CLQtORzxyU5vslLziLSZVp7xlIR/YH
	 QU5EVmc5e4/8Vj8bf6YjU5cd2J5Ec/MsbtcWNttwkOQG0woFERDmIk41QemHImk/Tw65E
	 XizwFik2UkA4WNfp5C4d/KrdTKPZ/D6PslMGe85G8dvi7Q3EqmTqf6xDglO55lOT3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583580;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1O3BtcYwuUZxt6ClQYqCGXRJ0qn8Ts2ctC61sUcDaTY=;
	b=QkSnP/shLb5JVjZuk/EHG8AfGpQCHpjT4blzSquZ7cmD9LE1eqWuVeMZ/4pHwrhw7NFV
	 i46I/DDKncsbg5Zz2+NL/CRWqfo9pu+ANr1p7PWZL3373CIvv+clvHgHNmEezcIU6Y3Wz
	 P5encjnVCnBT7H3fkde6ZCGUffVSNkE0kID2CTaNME7LaTxatBrfERJqtMrvq/n2yWhRm
	 ABdZb2FFp467/YlBCfOEos33e3+u+LJaZuM6cibPil0vMZW4PaW5BQNqU3sj5xqWQjW0f
	 78yHT5iDPJLw0cRq0xLrin3y81Zj7IvsA2ZiSx+1OUimBAyJK8ArVDcIXJlzMHfknyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVD8K3VE;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDF2606A331
	for <linux-coco@lists.linux.dev>; Fri, 18 Dec 2026 08:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDF2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVD8K3VE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583579; x=1829119579;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1O3BtcYwuUZxt6ClQYqCGXRJ0qn8Ts2ctC61sUcDaTY=;
  b=nVD8K3VE9AhoxC5TjoP4jrvJ1KG1Q4AqEPolIBK0n1Eg4dUbURGxc/qg
   OJimD0fVTv2Ui+9KM/FItlkrj31qBuOh8Wdibdb0fciCiCf2XSSvXBLF5
   RmrXjMW3f/g6ri1bYvxX9MSMQW3WBqY5ghB8BEXYrahRLxANwfQMxLxpC
   OueU3K8Iq9aYgAL8FSBPmgeoVt/osQXg2mEuuwbmLmYKkJBHOX44Ng08y
   T1QdGaEClLs9YsagwcffKmn8e2aGK7JHmXGj5xnDBdqU4FQb5aXN8nzYs
   G74o9EiZjLlogLwDSQwGjK9aURY5USnEFd5tQSwXs4gfB6IA2kJ5/j6O2
   w==;
X-CSE-ConnectionGUID: lA38UZKhRoiPCVaNhT55lw==
X-CSE-MsgGUID: ZMo5XMx6S7iKUMk+kUpnrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654489"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654489"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:19 -0800
X-CSE-ConnectionGUID: nyHElQwUTTy7g8fbnKSlFg==
X-CSE-MsgGUID: ChnXAlgkTD+DUf/CrwTYCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103387"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:20 -0800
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
Subject: [PATCH v5 07/11] x86/virt/tdx: Convert the td_conf metadata reader
Date: Fri, 18 Dec 2026 00:43:11 -0800
Message-ID: <20261218084334.21974-8-chao.gao@intel.com>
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

The 'struct tdx_sys_info_td_conf' has several scalar fields plus two
CPUID arrays. The arrays have a fixed capacity, but the number of
entries to read is variable and reported by the num_cpuid_config field.
A mapping table reads a fixed set of fields, so it cannot read the
arrays.

Add a mapping table for the scalar fields and walk the table to read
them. Leave the arrays as they are.

Annotate the table as __initconst as it is referenced only during init.

Signed-off-by: Chao Gao <chao.gao@intel.com>
---
v5:
- Move the CPUID array rework into the next patch
- Drop Binbin's and Yilun's Reviewed-by tags due to the split
- Shorten the changelog
---
 arch/x86/virt/vmx/tdx/tdx.c                 |  9 +++++++++
 arch/x86/virt/vmx/tdx/tdx.h                 |  8 ++++++++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 18 +++++-------------
 3 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 73f0d5df9d77..4b0181ddc855 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -471,6 +471,15 @@ static const struct field_mapping handoff_mappings[] = {
 	FIELD_MAP(TDX_FIELD_MODULE_HV, handoff, module_hv),
 };
 
+static const struct field_mapping td_conf_mappings[] __initconst = {
+	FIELD_MAP(TDX_FIELD_ATTRIBUTES_FIXED0,	td_conf, attributes_fixed0),
+	FIELD_MAP(TDX_FIELD_ATTRIBUTES_FIXED1,	td_conf, attributes_fixed1),
+	FIELD_MAP(TDX_FIELD_XFAM_FIXED0,	td_conf, xfam_fixed0),
+	FIELD_MAP(TDX_FIELD_XFAM_FIXED1,	td_conf, xfam_fixed1),
+	FIELD_MAP(TDX_FIELD_NUM_CPUID_CONFIG,	td_conf, num_cpuid_config),
+	FIELD_MAP(TDX_FIELD_MAX_VCPUS_PER_TD,	td_conf, max_vcpus_per_td),
+};
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index 720e301f599e..ccb899671f5a 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -78,6 +78,14 @@
 #define TDX_FIELD_TDCS_BASE_SIZE		0x9800000100000100ULL
 #define TDX_FIELD_TDVPS_BASE_SIZE		0x9800000100000200ULL
 
+/* Class "TD Configurability" */
+#define TDX_FIELD_ATTRIBUTES_FIXED0		0x1900000300000000ULL
+#define TDX_FIELD_ATTRIBUTES_FIXED1		0x1900000300000001ULL
+#define TDX_FIELD_XFAM_FIXED0			0x1900000300000002ULL
+#define TDX_FIELD_XFAM_FIXED1			0x1900000300000003ULL
+#define TDX_FIELD_NUM_CPUID_CONFIG		0x9900000100000004ULL
+#define TDX_FIELD_MAX_VCPUS_PER_TD		0x9900000100000008ULL
+
 /* Class "TDX Module Handoff" */
 #define TDX_FIELD_MODULE_HV			0x8900000100000000ULL
 
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 87ecb2cc8741..824fe265c375 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -9,22 +9,14 @@
 
 static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *sysinfo_td_conf)
 {
-	int ret = 0;
+	int ret;
 	u64 val;
 	int i, j;
 
-	if (!ret && !(ret = read_sys_metadata_field(0x1900000300000000, &val)))
-		sysinfo_td_conf->attributes_fixed0 = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x1900000300000001, &val)))
-		sysinfo_td_conf->attributes_fixed1 = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x1900000300000002, &val)))
-		sysinfo_td_conf->xfam_fixed0 = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x1900000300000003, &val)))
-		sysinfo_td_conf->xfam_fixed1 = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9900000100000004, &val)))
-		sysinfo_td_conf->num_cpuid_config = val;
-	if (!ret && !(ret = read_sys_metadata_field(0x9900000100000008, &val)))
-		sysinfo_td_conf->max_vcpus_per_td = val;
+	ret = read_sys_metadata_table(td_conf_mappings, sysinfo_td_conf);
+	if (ret)
+		return ret;
+
 	if (sysinfo_td_conf->num_cpuid_config > ARRAY_SIZE(sysinfo_td_conf->cpuid_config_leaves))
 		return -EINVAL;
 	for (i = 0; i < sysinfo_td_conf->num_cpuid_config; i++)
-- 
2.52.0

