Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911194;
	b=n+QQv1JD/YhiWnjcdPa+7+SwTwxHLzz5QrLnuQGxGjKQsTrdS5uRwSEief3xwXJtKqUk
	 Ks84pvX65aIcn9k2b7REp8cTBr6YemY7eNv/qdBgo/PFJRvyxme18D23DRriXCoYb6FwJ
	 KufKm8JwL1MyXRPFrQl3YTUTNrWvL/uL7PJWlOsKnsO6vfamV6c8nbpDHIEzB9RiqvUA/
	 5CggPP364oZQfoprbxHscUCMq7V0zQCwCPTn0WYegru3skerltjLniN92fEQMPcYTyMU6
	 DtQesJpzx1krFoqe78df5o6CMFKNXWfFJveQ5rNh/KPm+OWnCaDS+JVppA+b+3MW95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LwiCv2ngyuo4+8G6JBbnb1rfRcBNNQEpTaGJ+xMt12E=;
	b=x/m6dO/YCNGrRZR4ZexuiTzgoZaF54xGx4pxQaAd6mbedGnwN3YzvJ9628gyo93sdFeQ
	 0mBmWRSwL3RsZTURYtk4qdr5jV1u2l/tUNSRuHCpCtPRSNxKXoT1JYDSW2LDDmR1SRvs+
	 n64YMkPVmdmMh4wgD/uEGHNak1T8phbSpH2xxbTtyFHHHPH0iw5L38QmFZfvYvqv68EO9
	 P9bTf2GZTbO5gGWOmVXOoZwUJ7WiNQHUIPu7rvNRXIxWaOGMHPHYb36mTZvD8y8XUflQ6
	 xWQm5EfW7cAgfIEPRl8UWivJweCb+278ZctAKFHij36mPtM3VofsxzblqUUiT3mvdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=enIrGL3K;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52992606A692
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52992606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=enIrGL3K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911194; x=1828447194;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LwiCv2ngyuo4+8G6JBbnb1rfRcBNNQEpTaGJ+xMt12E=;
  b=enIrGL3KHuUFqahRtVgreUv+86C/LuVp+dCyTxDp5BTndSAFtpmnvLOs
   vUXwAGCsul7j8KUw3WWzL9boxliOPZl3B8GcztqaUB4RGq5hDvh1nR/y3
   SmoI4zQjRGTok+k+wDiyhqjBSK81V0pg6Z6k150/hhP7946x0uhhwjiv2
   NyxXreHQo6361E4/H/qFEcAaOioQzu7BnLQhBkJcpize1jeU8DqmJD/k1
   ZAofhBhjJpMcsslqmf0LLXucNVtl40+DYtyexdnTrBzyiggCq8valXE0U
   OcTOEXWuri9WAqpJAaYA22ntO3zN9GKfkKfkJdfbJChoz5zR+DnERG4MJ
   Q==;
X-CSE-ConnectionGUID: Ujc0x8zVQsm3DNDPvResWQ==
X-CSE-MsgGUID: YCKY4Hm8S86GkOJfJn5x6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801655"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801655"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:54 -0800
X-CSE-ConnectionGUID: Vx4rDnacRYesNQ/nmpG3+g==
X-CSE-MsgGUID: NvkenasvQa6bs9bNQZC5Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480420"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:54 -0800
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
Subject: [PATCH v6 3/9] x86/tdx/seamldr: Move to new loading ABI on old P-SEAMLDR
Date: Thu, 10 Dec 2026 05:56:48 -0800
Message-ID: <20261210135704.43196-4-chao.gao@intel.com>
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

The new module loading ABI is identical to the old except for one
field in the head page. The new ABI repurposes the last
module_pages_pa_list[] entry as a link to further page lists. This
will reduce the number of module pages that the "root" 'struct
seamldr_params' structure can reference by one.

Prepare for the new TDX module loading ABI by declaring that field
unused and reducing the maximum number of Linux-supported module image
pages by one. This essentially lets the new ABI be used on old
P-SEAMLDRs, with a trade-off.

The trade-off theoretically affects new kernels running on old
P-SEAMLDRs, but only at exactly 496-page TDX module images. In
summary, TDX module images of this size:

<=495 pages: Works everywhere, before or after
  496 pages: Breaks on old P-SEAMLDRs when this is applied
 >496 pages: Breaks on all P-SEAMLDRs. Not supported by Linux (yet).

All >=496-page cases will work again with new P-SEAMLDRs at the end of
this series.

It would be _possible_ to support both the old and new ABI in the same
kernel, but it would require checking a feature bit and some additional
logic for the "unused" field.

But, no 496-page TDX module image has ever been released. Not even
close. By the time they do get that big, everything will have new
P-SEAMLDRs.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
 arch/x86/virt/vmx/tdx/seamldr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index a7cfdc873e9e..ad80ce087c00 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -24,7 +24,7 @@
 #define P_SEAMLDR_INFO			0x8000000000000000
 #define P_SEAMLDR_INSTALL		0x8000000000000001
 
-#define SEAMLDR_MAX_NR_MODULE_PAGES	496
+#define SEAMLDR_MAX_NR_MODULE_PAGES	495
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
 
 /*
@@ -49,6 +49,7 @@ struct seamldr_params {
 	u8	reserved[104];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_MAX_NR_MODULE_PAGES];
+	u64	unused;
 } __packed;
 
 static_assert(sizeof(struct seamldr_params) == 4096);
-- 
2.52.0

