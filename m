Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911196;
	b=o19baZNsCFqpVEmC7KrVn+8xIVNFSdidxGNU6nRf82FAz6/bI3TFFYi8G2OUSal4+26y
	 rZlwkF3BCHnbU8PpLvnpALMa7Fti8rWNv8SY6HylN2Im/We+XeNaQ1nfiLSWU4p9j93cS
	 ehFt61h1LUHG4Z3AvUwUD3uT5m18VIdHY1FMnjAz5vq6vYXwGxUIeD7WLUv/JeMwJDBXf
	 uChesV1CGrOX2dzDg0LLGIgZPIeNKLnJ/lHrTtLngWWAWk1yel4mR6Zl8vXJHg8Mp2kxp
	 rv0gD78qYzuNYLRUo04w+FKB87K9ZF2LYzaU0IxQeFwK3MDqix1YUlgjiMOMrRGGygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANiZw5tt+etewnzAJvQslrYFWZxBo+A+TFoCW+V3S4E=;
	b=ZBkxOQhoM85QGjoHNfA7jrQGX8hwmeZAt2ti+TneW8Ko4omGt9D4ortj1s4jrB/gbEKu
	 vgSvLHhK4xLgV8TcrcWAUrm8mMjL9iMIFsqGEIjIu7HFsWnBe62hEGBx4kD3OpFFS+5K+
	 f1ob95w0j4KVUCQnjJcnGg1YvGakAkGbeAokUWwZSHmdlu7SDN9wE0sBpqfwO6fmt9Vwk
	 +yvP9KlLMWJ8segHBtkPYK6jIeL7Lslv5Ng+prdJ3TgWr4S2pAApXlZ4o0Sudx7foO4OB
	 INrV0qObHJGoMSrvXsuRrv52mAXBv/U/cu6ZF/OpQQAydyqvy59mS6HYM6MN4WF+m/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QR15iJeU;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B67606A31D
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 13:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QR15iJeU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911196; x=1828447196;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ANiZw5tt+etewnzAJvQslrYFWZxBo+A+TFoCW+V3S4E=;
  b=QR15iJeU/tKcJi/kDxRQ+/jVbOIdCX+YtMXd1lwPFH1eQu6ifFx26/rV
   Nbe8+SHgEGUU8x6kS/ORrwy215PdHntOqk305R9yGBPup+N6erCwxQsFG
   Aflr4bsUlhO8KGSdC0ZPjPsI+u37hUGzE35c7XGrpwFXFONdHvIM4eS0K
   8IIBBQC+TIaFGcBLq6C5+VziHdpyIP3cjpv7FjP78CnodiCWwbT0rsrUB
   Z3EJpRPzXmJ7t5aub7u5UbzpPkqCGgUzkwvn0v66wSOJP/3UFxbnxl3vT
   Ld2deeMzxcPuNHUit1ArcO+jnHex3d1dwAzVlK5ZcrUMWTS2W0/eiZtMm
   w==;
X-CSE-ConnectionGUID: +15QNae8Qf65bRl2c1lbwQ==
X-CSE-MsgGUID: 7zN7fsNPQliAOGCiMSx8cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801667"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801667"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:55 -0800
X-CSE-ConnectionGUID: 1/7A6N3oSpqx/m/9rF4f5g==
X-CSE-MsgGUID: 8eyArOZWSWWQaeOlCxMbdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15480426"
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
Subject: [PATCH v6 5/9] x86/tdx/seamldr: Rework structure assertions
Date: Thu, 10 Dec 2026 05:56:50 -0800
Message-ID: <20261210135704.43196-6-chao.gao@intel.com>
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

Build on the existing size assertion for 'struct seamldr_params'.

Move over to PAGE_SIZE as opposed to open-coding it. Add a similar
assertion for 'struct seamldr_tail_page'. Also assert that the
resulting allocation structure is page-sized.

Group all of the assertions together so their similarity is
obvious.

Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Chao Gao <chao.gao@intel.com>
---
 arch/x86/virt/vmx/tdx/seamldr.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index bb6458895456..f82fbae36582 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -61,8 +61,6 @@ struct seamldr_tail_page {
 	u64	next_pa; /* Points to the next tail page. */
 } __packed;
 
-static_assert(sizeof(struct seamldr_params) == 4096);
-
 /*
  * Linux-defined container for SEAMLDR ABI structures. One of these
  * structures holds all of the metadata for the P-SEAMLDR to load a
@@ -73,6 +71,10 @@ struct seamldr_alloc {
 	struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
 } __packed;
 
+static_assert(sizeof(struct seamldr_params)	== PAGE_SIZE);
+static_assert(sizeof(struct seamldr_tail_page)	== PAGE_SIZE);
+static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));
+
 /*
  * How many pages can a single 'struct seamldr_alloc' reference?
  * This limits the largest loadable TDX module. It is a hard limit
-- 
2.52.0

