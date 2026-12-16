Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387921;
	b=rYxRbGOfIl+V9JuWLfwoSIPIxsIP2kmbM3GEQb5dveq6nxLbGhR9ZnTLqo83R3wydLdT
	 bJMWIIZnYLulVeTwgqashzwdajvz57LXZjNWNRwOxfwKgZLVM5NJKDQLOI8jqLf01sFqb
	 6O1hN0UXnTotK0a8hh+cYrtSQA7Y2ZuMPj2SV33uTv2P6famB+hpnoFuAdkXsMpSEGLFO
	 oMlnXvrPB7X8hw2C1JWngmkoIslTiUpGgPTubBXu19L2sAvA0AgUAGJMeJM5xpovi1OVf
	 jVqVjUKbt7uu/C3f78s05FGQ2OSAKvcrT8gtYrkqjTnNoz5W1zLKT7MXEso5/5JIlpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387921;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E4HJgiVeBu6GeRY0tffeWpmyHobetb054ixfItOWI2M=;
	b=fjeKDJqM8c9bQmOs2kURJtEHYYA6YSaTdky2ZGCxhuVzDOTsZaODiYDNM4NC9M4LdKW+
	 YkvPzUG5JTx32qtUd9d17i0G1lcnK95JtcM2x+S5qZw3poaNbYEPfPmvLN6DqywtpxR9C
	 5y/XfbC7nABzXipjCKLZ/zH4XRmQ4h3rNdiWhx2/p4AtCZAO0rZxh9K7J/buxma2UnxLi
	 vM1TnlDaAaxohHZi+MfUOZwgq3UuwheaBs8RFcZzzZ4G0DhR8i99gqKSzPJDGsYwgmc/l
	 vsRWNT7IzAgOwOI2uCEk4Icafz2NIjPv37SkcDRTUBGpxsDwZXzqLgHjzQGik8Gt+GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxBh3Yx8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3800D606A31F
	for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 02:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3800D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxBh3Yx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797387921; x=1828923921;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=E4HJgiVeBu6GeRY0tffeWpmyHobetb054ixfItOWI2M=;
  b=fxBh3Yx85Dcf6JhUkhrPlXomP1xhZf90Fmnag2DGPiMCa2LH/rh8TXkI
   uanKboCj0qDxX4/yrsEFsWpcQE1uGLIXqSLg3TtD4CmbTyXLgmIcG8qEa
   ciNG/BbkRU3Egw2M5kzxQ3qNbRRrpRkNrFCdId73AfRLL72Irlug5YVs7
   0Ao5PxoYli5z2lTwF1qjgH4ruHJ4V8Ws5RGEgNHF+7+jrAsodk66h2FZx
   YApxpdjK2QZTUZskFW818RN5eDgKkjpdpYDhDh4EYVBBEBSnOC5N3eCKg
   dLIaX/lLHNM5drRpPb2xGhdbw/IAkVhgm5XAjDLAXqacrCr3mcVodYu95
   w==;
X-CSE-ConnectionGUID: laNBToaFQKy/eIhDDyMjwQ==
X-CSE-MsgGUID: JaiyZiLiRPiCT+ngP4WgfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6592432"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6592432"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:25:21 -0800
X-CSE-ConnectionGUID: 1JQGl69QQpaGYTElOrN8dA==
X-CSE-MsgGUID: D7bJsQF9Q2mSURpphFaxSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17110456"
Received: from lxy-dev.sh.intel.com ([10.239.48.89])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 18:25:15 -0800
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
Subject: [RFC PATCH 0/3] x86/tdx: Consolidate TDCALL wrappers into a single __tdcall()
Date: Wed, 16 Dec 2026 08:58:54 +0000
Message-ID: <20261216085857.342240-1-xiaoyao.li@intel.com>
X-Mailer: git-send-email 2.53.0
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

Dave, this is not ready for you to look at. I posted it to collect
feedback on whether it is an acceptable direction for upstream.

This series is motivated by the discussion in [1], which found that the
TDX Connect guest support [2] needs yet another TDCALL wrapper,
__tdcall_saved(). Instead of adding another variant, this series
unifies the TDCALL wrappers into a single one that works for all TDCALL
leafs, so users no longer have to worry about which one to pick.

There are three TDCALL wrappers, __tdcall(), __tdcall_ret() and
__tdcall_saved_ret() in the kernel. They only differ in which registers
in 'struct tdx_module_args' they pass to and copy back from the TDX
module. This puts the burden on every caller to know exactly which
registers its TDCALL leaf uses for input and output, and to pick the
matching wrapper. Picking the wrong one isn't caught at build time, but
silently breaks at runtime: __tdcall() drops all output registers, and
neither __tdcall() nor __tdcall_ret() loads R12-R15, RBX, RDI or RSI
from 'struct tdx_module_args', so the TDX module sees whatever values
happen to be in those registers instead. Every new combination of input
and output registers, like the __tdcall_saved() that TDX Connect needs,
adds yet another assembly stub, declaration and comment, and reviewers
have to check each caller's choice of wrapper against the TDX module
spec.

All this complexity buys very little. Using a narrower wrapper only
saves a few dozen instructions, which is trivial compared to the cost
of the TDCALL instruction itself and the work the TDX module performs
for each TDCALL.

This series tries to consolidate TDCALL wrappers into a single __tdcall()
that does the full save/restore of the registers.

[1] https://lore.kernel.org/all/b87c690b-9be1-475a-a63a-eb0d7825d794@intel.com/
[2] https://lore.kernel.org/all/20260924041032.1096569-14-zhenzhong.duan@intel.com/

Xiaoyao Li (3):
  x86/tdx: Make __tdcall() pass and return all registers
  x86/tdx: Convert all TDCALL users to __tdcall()
  x86/tdx: Remove __tdcall_ret() and __tdcall_saved_ret()

 arch/x86/coco/tdx/tdcall.S        | 45 ++++---------------------------
 arch/x86/coco/tdx/tdx-shared.c    |  8 +++---
 arch/x86/coco/tdx/tdx.c           |  4 +--
 arch/x86/include/asm/shared/tdx.h |  4 +--
 4 files changed, 12 insertions(+), 49 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

