Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583582;
	b=BUCXki0lX1lXFx4fzzGQg7vyB5X8i3/DZfb0UWHHe+Db2a1ztv6LnA25ziwdiTpjMmm4
	 JAmaT9t6vd0DGi3wSkXAuW3Py27oTx0q9UHJWuFn9BfmsCPwhqveueecdq3JZ6FMDXk8G
	 EwtMi6sdMn78GK6Y1Q/zPyqBwKbGg8tvs/wBVttOrldQDKFpTGsE88UJNRVGJvysq8Zpn
	 2f3lmaGooOMVm6eaWvB7AMHKxbgr9/nubYOnEu/7AJHcKqUuKvhsVIG/swqoz+eMZzAZd
	 Kiho1djA2+xKnr5+C+EymySwE94qV5KtJ7wYcHe96RxHG2W8xhPTbvryVlskuGuLYBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3r+DRxedIaDodxOBd76gNAQo7R3ywfeHxWbyqo1sl+8=;
	b=K7dC+o3n4ZAvHCjBiQrXQ8H5PNm/6fwgDozmRduFy1ZGCu5lGIP1FlbY1+9SbFnWhMz4
	 /fO/8uBECnfxOw9Xo3tYbtsDdmyK2zw1DMpqlqcYn0lKAzTmywGhuwqDUNNZ5RZ063GJj
	 y+VdN6Z0FC6vF7SMfbt1+HMyVgk3IiLeyNrTuZQlRDvEjVEc3iyqVtP/8AOk0P1j1jTBu
	 RcBhKEozv0B/Gi5ZoZPaOS8YWz5d1EOpJwTnariXsvye8O6HnUNBE2fswkOnvr2YL/Zl/
	 gdAKj9i16Te/YvnHxiULHwtIOc0v8RaIqkOfkIG0VkoQ2t/0YwpII4ABAOVD5CzCWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jDlq3ssJ;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46B060A262A
	for <linux-coco@lists.linux.dev>; Fri, 18 Dec 2026 08:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46B060A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jDlq3ssJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583582; x=1829119582;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3r+DRxedIaDodxOBd76gNAQo7R3ywfeHxWbyqo1sl+8=;
  b=jDlq3ssJVZ90VEu5D/A6+egn6hDUHRShoo900yY9ndjMoo6lOm0nNbNW
   cnG5QMh66wdiHiyzmnxD6uTWBuRG2iNt5OOnMQL4y5ePrZOKg4zuRr7UR
   dyGk28GTLsHoHMX/dKMwTil66Hm+hCP0DzbuhuR3xPbrGdqxEzo8/dNkf
   4NvqlEOtYSYMyL1ueRKodluj+2LSRZeKty3eLDDB7SBSlo6JwchOmvnXw
   mKAKnD5kx+hdPWbFJF0yvqDzUgbtj5LWD4gTg5CqrLR60r7mtbWU21zWj
   uGF0c0mKJAZ/+fV9wEJ9rHs84V003g9WOX3JHVZvWFNJveP06S+W9TDt9
   w==;
X-CSE-ConnectionGUID: cWfvYp2xRvevql8dcBtopA==
X-CSE-MsgGUID: O/3+LHe/TDC2q/zPVFz3Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654513"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654513"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:21 -0800
X-CSE-ConnectionGUID: LJ/Wo0GCR9m4KDr0MouhmA==
X-CSE-MsgGUID: hcYHIWQfT52apX9ZmC485g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103399"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:22 -0800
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
Subject: [PATCH v5 10/11] x86/virt/tdx: Remove tdx_global_metadata.c
Date: Fri, 18 Dec 2026 00:43:14 -0800
Message-ID: <20261218084334.21974-11-chao.gao@intel.com>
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

tdx_global_metadata.c holds the metadata readers which were generated
by a script. They were kept in a separate file so that the script output
could replace the file as a whole. The file cannot be compiled on its
own, so tdx.c #includes it.

The readers are maintained by hand now, so there is no reason to keep
them in a separate file, let alone one which is #included into tdx.c.

Move the two remaining functions verbatim into tdx.c and remove the file.

No functional change.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- Also move get_tdx_sys_info_td_conf(), which now stays in the file
until this patch
- Collect Reviewed-by tags [Binbin, Yilun]
---
 arch/x86/virt/vmx/tdx/tdx.c                 | 83 ++++++++++++++++++-
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 91 ---------------------
 2 files changed, 82 insertions(+), 92 deletions(-)
 delete mode 100644 arch/x86/virt/vmx/tdx/tdx_global_metadata.c

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 4b0181ddc855..587e1e0ba49a 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -480,7 +480,88 @@ static const struct field_mapping td_conf_mappings[] __initconst = {
 	FIELD_MAP(TDX_FIELD_MAX_VCPUS_PER_TD,	td_conf, max_vcpus_per_td),
 };
 
-#include "tdx_global_metadata.c"
+static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *td_conf)
+{
+	int ret;
+	u64 val;
+	int i;
+
+	ret = read_sys_metadata_table(td_conf_mappings, td_conf);
+	if (ret)
+		return ret;
+
+	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_leaves))
+		return -EINVAL;
+	for (i = 0; i < td_conf->num_cpuid_config; i++) {
+		ret = read_sys_metadata_field(TDX_FIELD_CPUID_CONFIG_LEAVES + i, &val);
+		if (ret)
+			return ret;
+		td_conf->cpuid_config_leaves[i] = val;
+	}
+
+	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_values))
+		return -EINVAL;
+	for (i = 0; i < td_conf->num_cpuid_config; i++) {
+		/* Each leaf has two values, so leaf i starts at i * 2. */
+		u64 cpuid_config_values_id = TDX_FIELD_CPUID_CONFIG_VALUES + i * 2;
+
+		ret = read_sys_metadata_field(cpuid_config_values_id, &val);
+		if (ret)
+			return ret;
+		td_conf->cpuid_config_values[i][0] = val;
+
+		ret = read_sys_metadata_field(cpuid_config_values_id + 1, &val);
+		if (ret)
+			return ret;
+		td_conf->cpuid_config_values[i][1] = val;
+	}
+
+	return 0;
+}
+
+static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
+{
+	int ret;
+
+	ret = read_sys_metadata_table(version_mappings, &sysinfo->version);
+	if (ret)
+		return ret;
+
+	pr_info("Module version: " TDX_VERSION_FMT "\n",
+		sysinfo->version.major_version,
+		sysinfo->version.minor_version,
+		sysinfo->version.update_version);
+
+	ret = read_sys_metadata_table(features_mappings, &sysinfo->features);
+	if (ret)
+		return ret;
+
+	ret = read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
+	if (ret)
+		return ret;
+
+	ret = read_sys_metadata_table(td_ctrl_mappings, &sysinfo->td_ctrl);
+	if (ret)
+		return ret;
+
+	ret = get_tdx_sys_info_td_conf(&sysinfo->td_conf);
+	if (ret)
+		return ret;
+
+	/*
+	 * The kernel supports using TDX without DPAMT, so
+	 * avoid reporting failure if it's not supported. Don't
+	 * try to support buggy TDX modules that advertise
+	 * DPAMT but don't expose the metadata.
+	 */
+	if (tdx_supports_dynamic_pamt(sysinfo)) {
+		ret = read_sys_metadata_table(tdmr_dpamt_mappings, &sysinfo->tdmr);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
 {
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
deleted file mode 100644
index 1a39d96fe6dc..000000000000
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ /dev/null
@@ -1,91 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Functions to read TDX global metadata.
- *
- * This file doesn't compile on its own as it lacks of inclusion
- * of SEAMCALL wrapper primitive which reads global metadata.
- * Include this file to other C file instead.
- */
-
-static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *td_conf)
-{
-	int ret;
-	u64 val;
-	int i;
-
-	ret = read_sys_metadata_table(td_conf_mappings, td_conf);
-	if (ret)
-		return ret;
-
-	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_leaves))
-		return -EINVAL;
-	for (i = 0; i < td_conf->num_cpuid_config; i++) {
-		ret = read_sys_metadata_field(TDX_FIELD_CPUID_CONFIG_LEAVES + i, &val);
-		if (ret)
-			return ret;
-		td_conf->cpuid_config_leaves[i] = val;
-	}
-
-	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_values))
-		return -EINVAL;
-	for (i = 0; i < td_conf->num_cpuid_config; i++) {
-		/* Each leaf has two values, so leaf i starts at i * 2. */
-		u64 cpuid_config_values_id = TDX_FIELD_CPUID_CONFIG_VALUES + i * 2;
-
-		ret = read_sys_metadata_field(cpuid_config_values_id, &val);
-		if (ret)
-			return ret;
-		td_conf->cpuid_config_values[i][0] = val;
-
-		ret = read_sys_metadata_field(cpuid_config_values_id + 1, &val);
-		if (ret)
-			return ret;
-		td_conf->cpuid_config_values[i][1] = val;
-	}
-
-	return 0;
-}
-
-static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
-{
-	int ret;
-
-	ret = read_sys_metadata_table(version_mappings, &sysinfo->version);
-	if (ret)
-		return ret;
-
-	pr_info("Module version: " TDX_VERSION_FMT "\n",
-		sysinfo->version.major_version,
-		sysinfo->version.minor_version,
-		sysinfo->version.update_version);
-
-	ret = read_sys_metadata_table(features_mappings, &sysinfo->features);
-	if (ret)
-		return ret;
-
-	ret = read_sys_metadata_table(tdmr_mappings, &sysinfo->tdmr);
-	if (ret)
-		return ret;
-
-	ret = read_sys_metadata_table(td_ctrl_mappings, &sysinfo->td_ctrl);
-	if (ret)
-		return ret;
-
-	ret = get_tdx_sys_info_td_conf(&sysinfo->td_conf);
-	if (ret)
-		return ret;
-
-	/*
-	 * The kernel supports using TDX without DPAMT, so
-	 * avoid reporting failure if it's not supported. Don't
-	 * try to support buggy TDX modules that advertise
-	 * DPAMT but don't expose the metadata.
-	 */
-	if (tdx_supports_dynamic_pamt(sysinfo)) {
-		ret = read_sys_metadata_table(tdmr_dpamt_mappings, &sysinfo->tdmr);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
-}
-- 
2.52.0

