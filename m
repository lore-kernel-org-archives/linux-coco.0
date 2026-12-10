Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911196;
	b=DKywWeBN8Cm3CPZImpWVmYJRsjkCIPYmK9h6/HrpaaeNISnZnKadCfN1K16mysoCGemF
	 eZekmA5c4mWRrTa5IfSh/3kWRPrH0T3ZL8OiOQIJ8HVcY6sPlYeACYKkwpviKQv3FR9bs
	 frRbVZvElFN8uUPa3slL4JMNqJeKXm4SeapZlKavup5yiT5tUnWSlWq9VxC5WiEr3PrjH
	 yuL5iI7GM2sJ376kFj82E4+vFul21/7ClUjLIYlyh/1jO7/1cK7jx28kZCWe3V9EfxInZ
	 ZHXiyRvynhfNGay+ovGqeL1D01rW0sAoX7hXP1INDcYpXlzkWmRt7CniG1N4rE18cBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qDwofsT7VJhuKdMwDByIIm6E+JL0hZEmwttvtWnpiEA=;
	b=KJXKV5EWPlQjiHRBo4zEk/0HbeRjm4qfds4/B3CsQJwNSJBY3TdnG7D5L12Kh1gv4ONB
	 LvYr0b+8KdbojAe+2qKD/fHFYJiYtLQhJ/nYZT4DUi76fSACNHP2Gkv+XlpYkmHEBZDaa
	 nwETuHT7HWR8YhfdrHuoD4kXpJ0CSpxgvS1/kZ8z7NN3z0Nlejossof21uPdqFBCImZsI
	 1HhHVNddRGTt00rEtdveoDUmdAi0rkwhHv1nuLdALIiJvBTTr4ZWUkFyJ9rAnTFg4XdVC
	 1TLsAalqSKRv4+90OyoN+AVNudrglu5OR3DAq8KSc4/hiVldzV1Lu5beFIc0+0P7KTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bwNtCcgl;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549E2606A6B2
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549E2606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bwNtCcgl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911196; x=1828447196;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qDwofsT7VJhuKdMwDByIIm6E+JL0hZEmwttvtWnpiEA=;
  b=bwNtCcglyCIjBAc6lzT8MbPnk0a47C36wKnxd+bNzdjH6Ob50grpuVEj
   g2fJ+/90DSsIyVVidqUyLbYlyj4KoPsuuwna6uouCi7x9XW7uin1O0SZc
   pXhNS7slG/K/FlqYbaO4OwLmop0/oVPKvfJJ8n/xVsPvqFYsIYYtDexuA
   n5fGm6GDyWBEr34b21CbZbB+6YQ0QvyvL3Cmo2+0mf3vk5klIukJ6K7IC
   XU/FQ1FDZH0Wx4qNoQy7HcynLunESWoI4+ZZIjUJuOqgrbHIJ54Mjhdxz
   e4myvO3D2m3LqA0iCpkeK/rIGpcWEFviG3NucEeBIrD1yaM92NP2O98NQ
   g==;
X-CSE-ConnectionGUID: 4ApEtfGQT5KL9QjxOuMXKg==
X-CSE-MsgGUID: mztKEqQtS1CailvQAcV3ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801674"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801674"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:56 -0800
X-CSE-ConnectionGUID: on11iOkMT4e05nHDU/Q7mQ==
X-CSE-MsgGUID: p2MUK75USCiPZnZ2Fsu9DQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480429"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:56 -0800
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
Subject: [PATCH v6 6/9] x86/tdx/seamldr: Comprehend tail pages in module size limit calculation
Date: Thu, 10 Dec 2026 05:56:51 -0800
Message-ID: <20261210135704.43196-7-chao.gao@intel.com>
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

Now that tail pages exist, larger TDX modules can be loaded. Comprehend
this in the module size limit calculation.

Note that SEAMLDR_ALLOC_TAIL_PAGES/nr_tails is still 0 so this has no
functional effect, yet.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
Changes from Dave's bigseamldr branch:
- chao: drop the leftover comment, fix the struct name
---
 arch/x86/virt/vmx/tdx/seamldr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index f82fbae36582..b7907e7f9d1b 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -76,13 +76,18 @@ static_assert(sizeof(struct seamldr_tail_page)	== PAGE_SIZE);
 static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));
 
 /*
- * How many pages can a single 'struct seamldr_alloc' reference?
- * This limits the largest loadable TDX module. It is a hard limit
- * inherent in the P-SEAMLDR ABI.
+ * How many pages can a single 'struct seamldr_alloc' hold? This
+ * software limit constrains the maximum loadable TDX module. It can
+ * be raised by bumping SEAMLDR_ALLOC_TAIL_PAGES.
  */
 static int seamldr_module_pages_limit(void)
 {
-	return SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
+	int root_capacity	 = SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
+	int single_tail_capacity = SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE;
+	int nr_tails		 = SEAMLDR_ALLOC_TAIL_PAGES;
+	int total_tail_capacity  = single_tail_capacity * nr_tails;
+
+	return root_capacity + total_tail_capacity;
 }
 
 /*
-- 
2.52.0

