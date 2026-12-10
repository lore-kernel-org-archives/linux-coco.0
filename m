Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911195;
	b=UmcebaW0/PLcurWvk2o/t/2h1t7PL5BX4wUyTMncWhvTXs6rdiREr4KZZmv3Hyz1FSR3
	 7VynBwRP/GKiMWuvX1HHHcKTgNMRj8Z2DHg7bv6JGT7Am53VqXPOcRkXTD6YLchqI64Ky
	 j0mLI0NyV/mUVay0wyLMl0ExdeDG1+NW8UPw7STfuUfwMzom0cZRG36DOJKYsRw+OBb7R
	 /gQ8D72rzpjnwbk8/Zm0Lgemqo6zICJyT9ogdIwS2Q5G5EOXTdic/+tvDbageHGjUBMyk
	 tAyz6QyrTL4L0GyKyefCoJK/674tuYIcPoeaJEtnBqOQwvpSkDUQ8hr+kIGfJjpNKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XbiHZsfI3R5UZ3OUzi16GeJ4XP8lDb2cryJ+ma+1N8Q=;
	b=gPRu/CiAdcBkIMHyQigHTQawVuCS3GCCw7LvAGXnHi/+ZqtxNtvPWtrL5GKOOYeS3ImZ
	 Iuvjgw4Ld/qbno2LPRg5ISq7CJUQ/NLLN3y8DSkNESRaGC8GhJzXF6/tVsWFpQT/F+NAM
	 yVKp02PVIZTa5WBAFllmMXnrNvZpB4xFbFPdBtLOU8Xdy1SHXijkt66c9YBEiBSEx0qpn
	 NM3ggEDgr6F40cop8bqYp4Ebc/EzIMoZqQCgR8DDdDD/QgmkKO15gxoC2P4SELH/YzmKv
	 SM0PDniULPbs/ey/aI0ltnpNxFgFd2uoN076Uv0PtqrI8DHRBgdAanKt7J8ZFDYO3LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YgaiZBAO;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3F2606A69E
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3F2606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YgaiZBAO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911195; x=1828447195;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XbiHZsfI3R5UZ3OUzi16GeJ4XP8lDb2cryJ+ma+1N8Q=;
  b=YgaiZBAOnRd2A96Ik9xWKg+rrKfeQsrnH4H7w/pd4PTfTR6/OxLjM2o+
   LdsZA/dY6+Jrc+obfwZ7WW75LBwTLllSIHfII5WS61/07H9QlueQ/4GGb
   iGk06M1Bw4JjpubCNmd+uWIS8iZPaLhUqZXXFk/gH7NDOBblXg/mz052R
   zmu0SLl+PvhjLid/+p+CJ/fpdXHn016Upif8IPPYYFdSiDWcvs9muTdRI
   GOfLjkvbNvSAmajRJo4/zLIWKru5PpT/PJpAIpHU6eDH3V2ZjosyREPy/
   Ryz2jp4nxXKDo5Mp2umLOj1UrIpdVlsUdlvYnqMMiE28+8pxJNIH2jiqe
   Q==;
X-CSE-ConnectionGUID: sIST+vA0T7iwtMlRnuk8VA==
X-CSE-MsgGUID: 8lLA8NJaTfqzxX/HHEvR7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801661"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801661"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:55 -0800
X-CSE-ConnectionGUID: W7/wEHdBQwWkcn4s82KUFA==
X-CSE-MsgGUID: akxQIG4lTBqEaMj6vI0THg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480423"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:55 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@intel.com,
	arjan.van.de.ven@intel.com,
	binbin.wu@linux.intel.com,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>
Subject: [PATCH v6 4/9] x86/tdx/seamldr: Introduce SEAMLDR tail pages
Date: Thu, 10 Dec 2026 05:56:49 -0800
Message-ID: <20261210135704.43196-5-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261210135704.43196-1-chao.gao@intel.com>
References: <20261210135704.43196-1-chao.gao@intel.com>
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

From: Dave Hansen <dave.hansen@linux.intel.com>

The new TDX module loading ABI links tail pages to the head page to
hold more module page addresses.

SEAMLDR tail pages are a "fat" linked list. Each page contains 511
physical addresses, plus a pointer to the next page.

The old and new structures are something like this:

	Old layout:		      New layout:

	+-------- 4KB ---------+      +-------- 4KB ---------+
	| other fields	       |      | other fields	     |
	| other fields	       |      | other fields	     |
	| module_page_pa[496]  |      | module_page_pa[495]  |
	+----------------------+      | pointer to next page |--+
				      +----------------------+  |
								|
				      +-------- 4KB ---------+<-+
				      | module_page_pa[511]  |
				      | pointer to next page |--> ...
				      +----------------------+

Add a structure for the tail pages. Rename the head page array length
macro to mirror the tail page's naming.

Leave the number of tail pages in the allocation set to 0 until
all of the infrastructure is in place.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
Changes from Dave's bigseamldr branch:
- chao: in the changelog, introduce tail pages before explaining them
---
 arch/x86/virt/vmx/tdx/seamldr.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index ad80ce087c00..bb6458895456 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -24,9 +24,13 @@
 #define P_SEAMLDR_INFO			0x8000000000000000
 #define P_SEAMLDR_INSTALL		0x8000000000000001
 
-#define SEAMLDR_MAX_NR_MODULE_PAGES	495
+#define SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE	495
+#define SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE	511
+
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
 
+#define SEAMLDR_ALLOC_TAIL_PAGES	0
+
 /*
  * The seamldr_params "scenario" field specifies the operation mode:
  * 0: Install TDX module from scratch (not used by kernel)
@@ -48,10 +52,15 @@ struct seamldr_params {
 	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
 	u8	reserved[104];
 	u64	module_nr_pages;
-	u64	module_pages_pa_list[SEAMLDR_MAX_NR_MODULE_PAGES];
+	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE];
 	u64	unused;
 } __packed;
 
+struct seamldr_tail_page {
+	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE];
+	u64	next_pa; /* Points to the next tail page. */
+} __packed;
+
 static_assert(sizeof(struct seamldr_params) == 4096);
 
 /*
@@ -60,7 +69,8 @@ static_assert(sizeof(struct seamldr_params) == 4096);
  * TDX Module. Simplifies allocation during module loading.
  */
 struct seamldr_alloc {
-	struct seamldr_params	root;
+	struct seamldr_params	 root;
+	struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
 } __packed;
 
 /*
@@ -70,7 +80,7 @@ struct seamldr_alloc {
  */
 static int seamldr_module_pages_limit(void)
 {
-	return SEAMLDR_MAX_NR_MODULE_PAGES;
+	return SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
 }
 
 /*
-- 
2.52.0

