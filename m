Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241710;
	b=ANvHv33KHSRSLapfJpmANYIyWzfDN0zytYvXWbGLkMF/bpScVx7ivdkFpP2xHuiilOJ2
	 zVKlXwCMm/aSm4irg+zH7/BHDR+3CJWcTXNZBkvY8lpFH9ef2VOJsikKpFp06cvmAF4gU
	 SvAxF8/ykwMjRatNHLzY/oMotYYd/pH4r3QiGpi0xjnsC7YgK7duQXpWotWh7jAPYr/JK
	 gzXl7gvDm7ayMJVdbXQEEC88EWbQ9J1ny00OqkIKpV+g7xsTi/jfujQ3IDtZZI0M9ZYpV
	 A9SXfjWn0r1XW/7kDfSdVm3yeAKakEUQcL7Aj/Fe68xBJNEwfoiJHqJ2V9HELq8qvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241710;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=zInmbUCGnNiJA37kGFeL5Z+fOCn+N7WHbEuNn639WFk=;
	b=mhxShDBLcu6iYd6EnkAH/R/5/W7iwQnx0/X4KcNdgK8q0Hy0ZPOth++LZ8+KwbLEPZE5
	 K5DcJNJwWXljISqHfINvSTrzxqZ6u5jwFUcz3/fSqFbt9n7vZVk6DV/JS24tw9WtEfXQH
	 hCGhEfB36aqoNpcOeAqbX8AZM5YgHQb3ofON3VKYpfMJOcLLQjIoOBsj7sNPJpS42Nlv2
	 oMge0gpQe1rlH/u+TjO+93Mh5kjKZ9yA0dNoNLB4HJWry7ycV/+jQAV59wepRLOdH1H+9
	 2MM4JoP4Qvk2dXPnHZfTFxQrIwVarZm6Ag5XysOC08sBjJY0MFnoH91WcE8RSD4jDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D8J20JAg;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013CC606A32F
	for <linux-coco@lists.linux.dev>; Wed,  2 Dec 2026 20:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D8J20JAg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241710; x=1827777710;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=zInmbUCGnNiJA37kGFeL5Z+fOCn+N7WHbEuNn639WFk=;
  b=D8J20JAgOekn0Xno0pz0P+g/DG2JgQ7UO1AYW1EdcKWcM4j9R/pg5tnW
   6qwrCuVJaJHAMySfxKym4KZvEQoozmlCZrQXDQ4FoiX6j43esh/7Rex79
   Vsp9uIF06wvFLhObiIUZ0+T4dgj26N9+aVxhNlcYL7jWyKyr57KA+Gcy3
   1024QDCS/uPZhVeDpM89/0D4N865V9qgUwcfvnpz3OilY2dty+g02EzTZ
   rGj60CZP5B+ir7RuYm+pFwxERIVwoEYRTfEuvB0HTC4bMlT3E9GjmupAf
   nzwA3ut4VJwuJ/ruaDV210EfKvxBAjE8aGTujQS1sCRqI0MBt7Frh4fvh
   g==;
X-CSE-ConnectionGUID: i1wGBYdKTh+5ksslc4/+rg==
X-CSE-MsgGUID: S6x7WXySTb+YXkeZJ2MKxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5183865"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5183865"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:59:48 -0800
X-CSE-ConnectionGUID: Nk8eYptvQWy9IjeJWAhsdA==
X-CSE-MsgGUID: LzF0tBj/S32hA/3FqXtiaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13912268"
Received: from vverma7-desk1.amr.corp.intel.com (HELO [192.168.1.200]) ([10.125.108.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:59:48 -0800
From: Vishal Verma <vishal.l.verma@intel.com>
Date: Wed, 02 Dec 2026 12:59:35 -0700
Subject: [PATCH v6 1/2] x86/tdx: Move port I/O definitions to a shared
 header
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-b4-tdx_earlyprintk_tdcalls-v6-1-779b5ae3a85d@intel.com>
References: <20261202-b4-tdx_earlyprintk_tdcalls-v6-0-779b5ae3a85d@intel.com>
In-Reply-To: <20261202-b4-tdx_earlyprintk_tdcalls-v6-0-779b5ae3a85d@intel.com>
To: x86@kernel.org, Dave Hansen <dave.hansen@linux.intel.com>, 
 Kiryl Shutsemau <kas@kernel.org>, 
 Rick Edgecombe <rick.p.edgecombe@intel.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev, 
 kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
 Vishal Verma <vishal.l.verma@intel.com>, 
 Nikolay Borisov <nik.borisov@suse.com>
X-Mailer: b4 0.17-dev-e5168
X-Developer-Signature: v=1; a=openpgp-sha256; l=3219;
 i=vishal.l.verma@intel.com; h=from:subject:message-id;
 bh=2JpIDoJWwMW1M91x06PXtoN1DXBvBSE5hGzsxH6PYJw=;
 b=owGbwMvMwCXGf25diOft7jLG02pJDNkCFWsf7NyRsmvDZNej7WuKrJ41apjfrIj9qRt77+v2/
 398Zn+r6yhlYRDjYpAVU2T5u+cj4zG57fk8gQmOMHNYmUCGMHBxCsBEAq8w/DOU3FJd3K3N53Jx
 wq/LD8Tmfj57SXDNPHuOPP1PtrFbNs5lZHh98rCZ2bdVVlc75fgr2q5e4ZKv5d/AorPnkI9q86H
 chzwA
X-Developer-Key: i=vishal.l.verma@intel.com; a=openpgp;
 fpr=F8682BE134C67A12332A2ED07AFA61BEA3B84DFF

In preparation for adding a 'tdx' option for early_printk which uses
direct TDVMCALLs for I/O, factor out the PORT_READ and PORT_WRITE
definitions from arch/x86/coco/tdx/tdx.c into
arch/x86/include/asm/shared/tdx.h, and namespace them with 'TDVMCALL_'.

The decompressor also used 0/1 literals in its tdx_io_{in,out} helpers -
switch those to use the new definitions.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
---
 arch/x86/include/asm/shared/tdx.h | 6 ++++++
 arch/x86/boot/compressed/tdx.c    | 4 ++--
 arch/x86/coco/tdx/tdx.c           | 8 ++------
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/shared/tdx.h b/arch/x86/include/asm/shared/tdx.h
index 56d741065783b..3d1656a44f75e 100644
--- a/arch/x86/include/asm/shared/tdx.h
+++ b/arch/x86/include/asm/shared/tdx.h
@@ -85,6 +85,12 @@
 #define TDVMCALL_STATUS_ALIGN_ERROR	0x8000000000000002ULL
 #define TDVMCALL_STATUS_SUBFUNC_UNSUPPORTED	0x8000000000000003ULL
 
+/*
+ * TDG.VP.VMCALL<Instruction.IO> direction (passed in R13)
+ */
+#define TDVMCALL_PORT_READ		0
+#define TDVMCALL_PORT_WRITE		1
+
 /*
  * Bitmasks of exposed registers (with VMM).
  */
diff --git a/arch/x86/boot/compressed/tdx.c b/arch/x86/boot/compressed/tdx.c
index 8451d6a1030c6..ed278bac3c939 100644
--- a/arch/x86/boot/compressed/tdx.c
+++ b/arch/x86/boot/compressed/tdx.c
@@ -22,7 +22,7 @@ static inline unsigned int tdx_io_in(int size, u16 port)
 		.r10 = TDX_HYPERCALL_STANDARD,
 		.r11 = hcall_func(EXIT_REASON_IO_INSTRUCTION),
 		.r12 = size,
-		.r13 = 0,
+		.r13 = TDVMCALL_PORT_READ,
 		.r14 = port,
 	};
 
@@ -38,7 +38,7 @@ static inline void tdx_io_out(int size, u16 port, u32 value)
 		.r10 = TDX_HYPERCALL_STANDARD,
 		.r11 = hcall_func(EXIT_REASON_IO_INSTRUCTION),
 		.r12 = size,
-		.r13 = 1,
+		.r13 = TDVMCALL_PORT_WRITE,
 		.r14 = port,
 		.r15 = value,
 	};
diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
index 8bacbef62891f..9531490c9c246 100644
--- a/arch/x86/coco/tdx/tdx.c
+++ b/arch/x86/coco/tdx/tdx.c
@@ -24,10 +24,6 @@
 #define EPT_READ	0
 #define EPT_WRITE	1
 
-/* Port I/O direction */
-#define PORT_READ	0
-#define PORT_WRITE	1
-
 /* See Exit Qualification for I/O Instructions in VMX documentation */
 #define VE_IS_IO_IN(e)		((e) & BIT(3))
 #define VE_GET_IO_SIZE(e)	(((e) & GENMASK(2, 0)) + 1)
@@ -673,7 +669,7 @@ static bool handle_in(struct pt_regs *regs, int size, int port)
 		.r10 = TDX_HYPERCALL_STANDARD,
 		.r11 = hcall_func(EXIT_REASON_IO_INSTRUCTION),
 		.r12 = size,
-		.r13 = PORT_READ,
+		.r13 = TDVMCALL_PORT_READ,
 		.r14 = port,
 	};
 	bool success;
@@ -702,7 +698,7 @@ static bool handle_out(struct pt_regs *regs, int size, int port)
 	 * "TDG.VP.VMCALL<Instruction.IO>".
 	 */
 	return !_tdx_hypercall(hcall_func(EXIT_REASON_IO_INSTRUCTION), size,
-			       PORT_WRITE, port, regs->ax & mask);
+			       TDVMCALL_PORT_WRITE, port, regs->ax & mask);
 }
 
 /*

-- 
2.56.1

