Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387924;
	b=nAIwC7bfiLiNk4Z2Q52uEBEiKt8WESEd8YKgR5O7r4Q7BeXut/jHUlzWZtLR+4339kkH
	 gk3Q1B/9M+epmqh92vQQb/EzqVVlxAPFvU5vCR29trCIjWP/rkoyTon5KKSxBkaihdRfz
	 zqoNhmxShW3xXampb+8yD1hw1UtZSYPS80vCJ1uUUmL4XAuBqVqIgykmE0LJISCMm2Kkt
	 PtVETUXu8z6nPnlQAn0WAlUYeyJZD3YBrYZBQYHHdxjdhTDDx5cl3Z59NeUPTB+EkkJ+8
	 nHjCfoi2eQWGqHn7U1np2fbktHH30HKuXLyGKyp0J/I73XGMcwa6/f2GQOyeDBja+Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387924;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dW3AZ6PUadLrYPOftDDjLYN1nPBYYqK4J3m4JZMlCTU=;
	b=RPzRdsiJUVqu/jI3Q/kBXz5Kr0PJYd8FcJQNGdUwcPQhR1FNemTH+6IpWUHGVAxVtGz4
	 aqEClyv3d+/hFigt9OMgtJxHJ0m0eNQSTl58fh1+2n3gkuQ5LkFYnucMWXWSgMn4uJy0N
	 ZaPQRTmC1U8F1A8GAIjnGWDNwyQ+vXT2g9GdvC8spNcOkxlRcVEx3I29xUl960wc53+26
	 5r2zyIqfoAE+bqUeagH0c22nKI9A2sb3KBtgToLxlephd5h2vfeR0elJZkQ8IGqYC3QOj
	 H/ZE/J18SieT2fNWrpy39VfK9hP5Li33NzTxCRhCP8u/uCJi/yL8bQdqqz4urhsSCig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ekEgIOTR;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F376B606A69E
	for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 02:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F376B606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ekEgIOTR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797387925; x=1828923925;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dW3AZ6PUadLrYPOftDDjLYN1nPBYYqK4J3m4JZMlCTU=;
  b=ekEgIOTRdsrY9oUFTMPPYCkFe0ip6LbSj8g5EJKrcGboqgtPn66rY5aE
   U9DTbmDWg6I7gHAruKwZ/pg4HkezSGwGbZFk+tQ/bMFCCTX7BIWgd4WnK
   jKYGUaODWOcos4nAbNJGkrArVdZxfImSlAHDlXdV/wz+ewGHeoNZ5ujn6
   c8hA477c7DUMveuEgbSW2FpiJnQmtmgGgePvo3XLktGhEJDYo4MqGJCjn
   kAWThQkrsUfB67vspRubbCY/bhr48cBD6SyI2Yw2egSKfl01MTgpmcGai
   K51CU1+9Ps4uphWI9yFH/3+hqs2ustvXIELrlCCceJyFl4jJVsv/1ozeR
   w==;
X-CSE-ConnectionGUID: HE9Pw8TpT4S5I4mPwIwbnw==
X-CSE-MsgGUID: pIwYpP+fRPKx0olWKg8kTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6592436"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6592436"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:25:25 -0800
X-CSE-ConnectionGUID: dbJCFae/SwqoHvgxFSYI2A==
X-CSE-MsgGUID: m/5dRFCQQgGfYIMtT2Uxag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17110483"
Received: from lxy-dev.sh.intel.com ([10.239.48.89])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 18:25:20 -0800
From: Xiaoyao Li <xiaoyao.li@intel.com>
To: Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org,
	chao.gao@intel.com,
	baolu.lu@linux.intel.com,
	zhenzhong.duan@intel.com,
	kevin.tian@intel.com
Subject: [RFC PATCH 1/3] x86/tdx: Make __tdcall() pass and return all registers
Date: Wed, 16 Dec 2026 08:58:55 +0000
Message-ID: <20261216085857.342240-2-xiaoyao.li@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216085857.342240-1-xiaoyao.li@intel.com>
References: <20261216085857.342240-1-xiaoyao.li@intel.com>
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

There are three TDCALL wrappers, __tdcall(), __tdcall_ret() and
__tdcall_saved_ret(), which only differ in which registers in 'struct
tdx_module_args' they pass to and copy back from the TDX module.
__tdcall_saved_ret() is a superset of the other two.  Having three
variants forces every call site to pick the right one, which is of
little value: the full variant only adds a few dozen instructions to
save, load, store and clear registers, which is small compared to the
cost of the TDCALL instruction itself and the work the TDX module
performs for each TDCALL.

As the first step of consolidating the TDCALL wrappers, make __tdcall()
behave like __tdcall_saved_ret(), i.e. use all registers in 'struct
tdx_module_args' as both input and output.

This doesn't change anything for the existing __tdcall() users
(TDG.MEM.PAGE.ACCEPT, TDG.VM.WR, TDG.MR.REPORT and TDG.MR.RTMR.EXTEND):

 - All of them use an on-stack 'struct tdx_module_args' that is
   zero-initialized, so the additional input registers (R12-R15, RBX,
   RDI and RSI) are passed as zero.  The TDX module doesn't consume
   them for those leafs anyway.

 - None of them look at 'struct tdx_module_args' after the TDCALL,
   only at the return value in RAX.  Copying the output registers back
   to the structure is thus invisible to them.

 - __tdcall() stays in .noinstr.text, and the full variant preserves
   callee-saved registers as mandated by the x86_64 ABI, so the C
   calling convention is unchanged.

Signed-off-by: Xiaoyao Li <xiaoyao.li@intel.com>
---
 arch/x86/coco/tdx/tdcall.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/x86/coco/tdx/tdcall.S b/arch/x86/coco/tdx/tdcall.S
index 52d9786da308..ecf8917a3445 100644
--- a/arch/x86/coco/tdx/tdcall.S
+++ b/arch/x86/coco/tdx/tdcall.S
@@ -11,19 +11,20 @@
 
 /*
  * __tdcall()  - Used by TDX guests to request services from the TDX
- * module (does not include VMM services) using TDCALL instruction.
+ * module (does not include VMM services) using TDCALL instruction, with
+ * saving output registers to the 'struct tdx_module_args' used as input.
  *
  * __tdcall() function ABI:
  *
  * @fn   (RDI)	- TDCALL Leaf ID, moved to RAX
- * @args (RSI)	- struct tdx_module_args for input
+ * @args (RSI)	- struct tdx_module_args for input and output
  *
- * Only RCX/RDX/R8-R11 are used as input registers.
+ * All registers in @args are used as input/output registers.
  *
  * Return status of TDCALL via RAX.
  */
 SYM_FUNC_START(__tdcall)
-	TDX_MODULE_CALL host=0
+	TDX_MODULE_CALL host=0 ret=1 saved=1
 SYM_FUNC_END(__tdcall)
 
 /*
-- 
2.53.0

