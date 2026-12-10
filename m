Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911197;
	b=fUFiOVTquY0y1HuIR3xYwuOcNpjL7kuTRcd8nhu2k5XFsX6krwySoSVjSx8Nx3PEJWbm
	 /twaHXzP+KKf+watPcd2+9hFHpDQawOVmOZVWVZZiRqmHS1NRbDc+xurbxzYx1UFezHnO
	 uLHBCCtuJaDSiqVZIJlcyb7dEB8lwQ2mxdNBUX9FL3IIsk1BmCAC5goNOTbuxNmAtlZg4
	 QEl2FGMShFONjbaf6SG7yXi3QvWxCgQ9o2dLEIOaD4+V2n7ec3WRG3CE0ZTShRrV0EP12
	 IFSoZPEx2sJ71KcRhdIeLW324cLzEXYzSqRVw3MfCdModtwocJZlKUx4wI5lZnR6Sig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S9YLrIzp0kj93BzDwibf8ThW1IFDvT1C/8hZIsqqBVc=;
	b=f63XbA3AZ5+rjr4wMVQWlHU5zrf4YcZNOAUPzgJioQqr0xFDTrgZECIvKbCPfwBJj7Kn
	 ohKaGg+XDNKdh7uzRULrAWT53SfTQqXbSZDyjAmXdIHOI2H57q7ty0A1tt/Ue4S+MAaF5
	 mLRwou95dgakGenNfY7tNz80zpwvA3NfnYtNIBE42onNMKgNUmjrayOvH0cPzj3UBTeDk
	 /XEN0OrLEVqf9Y9Yb2nZayE0iXKrftyBgORQuzt8ExeO6iW6ZJ/JWvtZSJjBVWsBmQkf/
	 nCQWn3eldqj1KDO6LxYjZAP+gq0/ciiySadsyikyYhkUis00Y6EtfKFTQjp6N5dFTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aprZA0YA;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A917606A687
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A917606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aprZA0YA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911197; x=1828447197;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=S9YLrIzp0kj93BzDwibf8ThW1IFDvT1C/8hZIsqqBVc=;
  b=aprZA0YAdIrxzd9UvU+gnXOcNj3ACP42CkKIIT3OQckpQwzj6ZyO7EFr
   Thcpf2hOooYcbzTyQGbjiDC9jzoVlXGcoldvWtlf9VaOm0+psOcWdolEH
   DNekWgPTudpWKtdOZWmNv/ypx+nlMITKLvF867kNxpq0JesORa37W/jUd
   atWfvjo3G/5ozV1FPcbt9FPFCJnh4oNhNpk/w9Hu0teXAIyt2HmN8hMq0
   Ah/Fthkcgv90ig2aXwOgPxZPoHZ5R+xzyMMumgm48nZ7o+ZXfPMjJyVAP
   JbeehBH6Zi6zTcmvEAEiLKp/iNGWz54feO6ZJkFHc6wFGH3nRw31ZYkm4
   g==;
X-CSE-ConnectionGUID: hE+V3OBiRYS7iV8fYQSpjA==
X-CSE-MsgGUID: +H03X8GpSHuMCtVJ7rMfUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801682"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801682"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:57 -0800
X-CSE-ConnectionGUID: Xne7c/XPQRyXEHfHpod54g==
X-CSE-MsgGUID: YbMczpPlRGuydwPDJlJ5aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480432"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:57 -0800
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
Subject: [PATCH v6 7/9] x86/tdx/seamldr: Add tail page population for larger modules
Date: Thu, 10 Dec 2026 05:56:52 -0800
Message-ID: <20261210135704.43196-8-chao.gao@intel.com>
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

Currently, TDX modules are limited to 495 pages. The new tail page ABI
breaks that limit.

Create a helper function to do that. It uses the "old" 495-page space
in the head page and then falls over to the tail page space. This
arrangement will (soon) allow for ~32MB modules, up from ~2MB.

The 'next_pa' variable is a little funky. Normally for a structure
like this, one would keep around a 'prev' structure pointer and use
that to build the forward links: prev->next = cur. That doesn't quite
work since the head page and tail page have different types. Instead,
'next_pa' just points to the physical address pointer that needs to be
updated.

The "full" behavior is also a bit weird. populate_module_pa_list(),
does not return errors even when running out of space. It just stops.
It relies on the:

	header->module_nr_pages > seamldr_module_pages_limit()

in init_seamldr_params() to avoid truncating images.

Note that the ->tail_pages[] array is still 0-sized, so this has no
current functional effect.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
Changes from Dave's bigseamldr branch:
- chao: fix the stale @param reference
---
 arch/x86/virt/vmx/tdx/seamldr.c | 58 +++++++++++++++++++++++++++++++--
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index b7907e7f9d1b..a7539f051915 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -53,7 +53,7 @@ struct seamldr_params {
 	u8	reserved[104];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE];
-	u64	unused;
+	u64	next_pa; /* Points to the first tail page. */
 } __packed;
 
 struct seamldr_tail_page {
@@ -180,6 +180,59 @@ static void populate_pa_list(u64 *pa_list, const u8 *vmalloc_addr, u32 vmalloc_l
 	}
 }
 
+/*
+ * Write the physical addresses of all module pages to @head. Use tail
+ * pages if space in @head fills up.
+ * @head: root of P-SEAMLDR ABI, points to all module pages.
+ *	  Links to tail pages if space is required.
+ * @sl_alloc: Used to find the tail page storage.
+ * @mod: Pointer to module image in vmalloc()'d memory.
+ * @mod_nr_pages: Length of the image in pages.
+ *
+ * Caller should guarantee that @sl_alloc has enough space to hold all
+ * module pages. If this runs out of space it will silently truncate
+ * the list rooted in @head.
+ */
+static void populate_module_pa_list(struct seamldr_params *head,
+				    struct seamldr_alloc *sl_alloc,
+				    const u8 *mod, u32 mod_nr_pages)
+{
+	u32 nr_processed, nr;
+	u64 *next_pa;
+	int i;
+
+	/* Fill in the head page list: */
+	nr = min(mod_nr_pages, ARRAY_SIZE(head->module_pages_pa_list));
+	populate_pa_list(head->module_pages_pa_list, mod, nr);
+	nr_processed = nr;
+
+	/*
+	 * Point at the previous page's 'next_pa' field.
+	 * This is filled in later on if a tail page is used.
+	 */
+	next_pa = &head->next_pa;
+
+	/* Fill in tail pages until all module pages are processed: */
+	for (i = 0; i < ARRAY_SIZE(sl_alloc->tail_pages); i++) {
+		struct seamldr_tail_page *cur = &sl_alloc->tail_pages[i];
+		const u8 *pos = mod + nr_processed * PAGE_SIZE;
+
+		nr = min(mod_nr_pages - nr_processed,
+			 ARRAY_SIZE(cur->module_pages_pa_list));
+
+		/* All module pages have been processed. */
+		if (nr == 0)
+			break;
+
+		/* Point the previous page's 'next_pa' to this one. */
+		*next_pa = __pa(cur);
+		next_pa  = &cur->next_pa;
+
+		populate_pa_list(cur->module_pages_pa_list, pos, nr);
+		nr_processed += nr;
+	}
+}
+
 static void populate_seamldr_params(struct seamldr_alloc *sl_alloc,
 				    const u8 *sig, u32 sig_nr_pages,
 				    const u8 *mod, u32 mod_nr_pages)
@@ -191,7 +244,8 @@ static void populate_seamldr_params(struct seamldr_alloc *sl_alloc,
 	head->module_nr_pages	= mod_nr_pages;
 
 	populate_pa_list(head->sigstruct_pages_pa_list, sig, sig_nr_pages);
-	populate_pa_list(head->module_pages_pa_list,	mod, mod_nr_pages);
+	populate_module_pa_list(head, sl_alloc,
+				mod, mod_nr_pages);
 }
 
 /*
-- 
2.52.0

