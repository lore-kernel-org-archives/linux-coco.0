Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911198;
	b=cqY/TDiO0uC/M6oeK7zxEeQvCAg3IZvYMtcp8Oyy5cNidbmtc+mh0oDtH31v7b6iWFh+
	 O57yP7/oJGWze36r6KJs4JVYF2T5EjAlCdrnpCFLoXyjlYxp/Za5CT2mFr68g6joaX1ZS
	 l0i6t445YnvE3SNFeBStFlu1Ggat6eOrQhJWYR7DQ88nLyzS2rOPCOFtMH1dmvJ3/kv5x
	 KSG+cHguDkVPgo429hpmyu/tkY8G/JUzf8T/bBJvdznY6GUVlnHgXFeas3xJF3JTtQxOO
	 9iGLeUVayPNxjG8hTXB/Z/0eJs1mBvJ6KVUwgJACbdovEv9G6auwluudzK/4pNZj97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911198;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qdx6I/D1mNYQYs/ezul7D4Dk+8dUd9GDsjWbUeZgwYo=;
	b=jNQMZzIbw/o4goRb1Obey6C0GLZk43dFFTsNrX+njdX3//YV+OYiLHNcoQ2aV/gGbNfu
	 YIPljgn/JBf0PIRMiNxtqs9gPYFAVLJlB7RppfBOEnJTmRjgF7WFRDscKWDGnulJ+U1hH
	 kJvc93n0sjhFMBDK6UiFDAzlHza1TGqhOPX6znA4JuSpIrWmaNQONlQhcb8LLyLrT3jXC
	 ZYe2548A2QAHK9RpcN4H+NyS6Rs6TTtlX19bea3hv2T/Cw54SxcEVrv3Evjork7CoLMnZ
	 QO2J3m+ONBvNfUNpdddqRdDEaH5Q4opmTnd3FIUgPPzkiuzAFt0uODn5shwWoa7fhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NG/hESIP";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3856606A695
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3856606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NG/hESIP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911198; x=1828447198;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Qdx6I/D1mNYQYs/ezul7D4Dk+8dUd9GDsjWbUeZgwYo=;
  b=NG/hESIPBs7wKCtze3ACN1wpNKxZHJSZFZ8A5wT5AIcdbUBP1op0taFS
   HmsrQTO8b8kYQeLZPi4swYf1AQMsIPeJGRU2Y6Vr8m4yvWE/DiecmOVU4
   XS9j4dHV1BzvGkRvJGggYnmW9BK3vxNscSNBMv+7ghNzmKfH9VVvopHQl
   3/BHHVXErKM1Vs3KBtMAB/ItZwuoFbE4fKQkggD5FEM7Vk0oGKNs5lXSU
   doVxm0wEkgEQLEem6r5Wrpmt2GWBKmmYkJnESMuzQg5P/YJyjcCTukTWA
   v4kLULk8GQMWJBX0ZmMLvekEDc/zSvhQDvfgyDzEC6VlGphaKV4TochNL
   g==;
X-CSE-ConnectionGUID: C6jjKWu+TO2N9ov434NOjg==
X-CSE-MsgGUID: 8PVYXsXCSdeMbXJLsZiYWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801688"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801688"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:58 -0800
X-CSE-ConnectionGUID: FYQ4wE2MQkeZk+dvZrTkOA==
X-CSE-MsgGUID: 1wOVi8stR7qj4jkUAFHm3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480436"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:58 -0800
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
Subject: [PATCH v6 8/9] x86/tdx/seamldr: Add space for tail pages
Date: Thu, 10 Dec 2026 05:56:53 -0800
Message-ID: <20261210135704.43196-9-chao.gao@intel.com>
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

Now that everything is in place, tail pages can be supported. Add some
to the allocation structure.

15 tail pages means TDX modules can be:

	495 head pages +
	15 * 511 tail pages = 32640k

So a wee bit shy of 32MB.

15 tail pages is an arbitrary choice. That 32MB limit will not be
reached in the foreseeable future, as upcoming modules are a little over
2MB. Small modules leave the tail pages unused until they are freed at
the end of the update.

With 15 tail pages, allocating 'struct seamldr_alloc' needs 64KB of
physically contiguous memory. That can fail when memory is fragmented.
But even if it does, the running TDX module is unaffected and the
module update can simply be retried.

It would be _possible_ to allocate the structure with kvzalloc(). But
it is not worth it to make TDX module updates work in that rare case.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
Changes from Dave's bigseamldr branch:
- chao: in the changelog, explain the choice of 15 tail pages and
  address the memory fragmentation concern sashiko raised on v5.
---
 arch/x86/virt/vmx/tdx/seamldr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index a7539f051915..7994c1d89422 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -29,7 +29,7 @@
 
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
 
-#define SEAMLDR_ALLOC_TAIL_PAGES	0
+#define SEAMLDR_ALLOC_TAIL_PAGES	15
 
 /*
  * The seamldr_params "scenario" field specifies the operation mode:
-- 
2.52.0

