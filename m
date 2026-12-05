Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431153;
	b=ShqWM9+s8PIh72h31gRm2VCLzvN/WNHSC5L8zE6PKkYD4EFJO1Y9u3BdksKI9ojkh7Ua
	 DQ/ujla1afLRInpDoOiomfqdoGUI+1L6WVT6Fr6UoEvK6h++mjCUsirT9sjBQB0Pcvh6g
	 Or36apr56Axlg1Fxz0eSgb4gY8DMHWEUxHIYR0AaDf29TcLjots/3qniD2SpZwTOB8uYH
	 Nv8L1s/ffFGscFLzIIca+mVlsTC+3YNuD04qvDBy9mymkyWMLMOU2BaYkVDG6TDbkTWvP
	 G4DN65j9EchNkYMsITAPIQ0aQv/MEYona3TkPyg3VpXOy8mcaOhyvBPPURLnMnfnRWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7b4icVPMs1GpeKZ3MXyXqp1kLqBJy0+UEB3RzwGt5fA=;
	b=BZGoSRZytfU1hb/KEL2AI6gDOjxgp7Z5yb7pqmOiTnQIg/Fs8dBP1sXa5bF/Z8DSoGyI
	 t5Q7fikUZnZDzhfJM6ffqq+fui1Qc7D4icF2ywffuRo0FyxqyfQLAlFWqWFCMbYhbt6HI
	 ltHXLG53QqgWtN1UcVGpT2gI+4vNzId4bH+I5k8gY5oVRgGF5e/x4TtxNU8auVe5VWmdO
	 TB2p2myr8L2RVkDAMXdlHEwYplIITszedIp8xPkvXza6+qLpKezh1BAs6WIrLSM65rW3t
	 Z3FO76V48dUJAVdlz0D+ph2/z1s0YE6BQJQGwTG4G5gok+Wbc6p9vicx54gF5WkNbRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3pFctif;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8075C606A6A4
	for <linux-coco@lists.linux.dev>; Sat,  5 Dec 2026 00:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8075C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3pFctif
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so1640489a91.3
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 16:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431152; x=1797035952; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7b4icVPMs1GpeKZ3MXyXqp1kLqBJy0+UEB3RzwGt5fA=;
        b=W3pFctifxuxHsFfqu9HclenjNNTEtXHsvLL1kACnyXoITPB8I3lmm62xfGs6VSb0zg
         yN9+ygNjLT9AqRGR8VEFgSAgYFqiWWSvBA9JinYLb8skn8mCOIVIWefZlb+dTWiiXoG6
         Q3/PNXplUW/dLLHQCrL67jxwDnsVYeAX/X4q1Sx337NW+eoMnGB3z+TwlTO2c+94sMs7
         Nb9Mu5zTErM+UjyjU6kozzmtydkKuAQJnDFgKHpm0zo8/HBztJnJRppbDO7ISysZ3lAi
         4jPXmD4q47cBja/QfM6yv11cnzhEP3eH3MB/xEnRkKZe5SrBq7b1sMYvBGkYIpB/HYRQ
         uVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431152; x=1797035952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7b4icVPMs1GpeKZ3MXyXqp1kLqBJy0+UEB3RzwGt5fA=;
        b=RMK37O7oOT30zeOJqwc5iLmBrx/U352AwAW0cbGzU+cjeQyIWU1lDEBa4QEA+lXdoX
         siTqCL3VGU4h4wC6puy6ucETBb/vUoo1tWq1K2+kLUZQWcbPx3KO2Pbi2yWaFwIKZ32N
         X0VYWLFEso8sKb+XVgnMoRBgoqbOXKDtA+Qb06/k31l7bfEaQTluaBt47IW0p6NC7e7H
         maaf2AT4zBYjYGXS8J42Pk31RSjCK8f2I/X5cvXRoyfbOy/3efxHuckNei+ukrILVIqR
         Ds8/1xFRa3tWHOx/Enx2OV9WDN6ydc8uU5Yd+DPlRunZiyRh0Qky3WnVzJ7HR1CDby+n
         UYMw==
X-Forwarded-Encrypted: i=1; AL+hErGJhKUem+VtPBRun+ub5dg/jucLNshEpZsNsBdNuZNMe8hgApUtO9c95Qbh3zBtrOJTujuw76ai0EWk@lists.linux.dev
X-Gm-Message-State: AB4q+uGx/eV3eiNFLjNTYjv77VfPGMZyjZJYkFp7Vv37XwscGhs1chre
	eoy5RPAG8xWrF9ufpaqEufHAy/DI8XQOHILvURnYU4yFjnIJtXKSxafziF9VQjlDnkYVbUw21Ci
	eZKdnhw==
X-Received: from pjbqe16.prod.google.com ([2002:a17:90b:4f90:b0:3b4:3183:3616])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4fc1:b0:3b5:32db:124
 with SMTP id 98e67ed59e1d1-3b5e0549415mr3332522a91.9.1796431151637; Fri, 04
 Dec 2026 16:39:11 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:38 +0000
In-Reply-To: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2913;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=PJQ5iq4xFkcVRNOQBeL0oYz/i/H/6POeHvcIqzqhd9o=; b=bMJsf7pGXwsa04eXY19tRI9fDeEMXaObT2zmw501zTmc4Fox3Hq25GioYp4N4Wl/uwu50MAje
 oZpPFpcEKGtA5C4TLeCO5M5YJ7Tz2lR3+2cylq92UBnkRRdkhPko9rw
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-3-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 3/9] KVM: selftests: TDX: Support single output in __tdvmcall()
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

Extend __tdvmcall() with an optional out_r11 pointer parameter to return
the R11 output register value for TDVMCALLs that return a single output
in R11, and pass NULL at existing call sites.

Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  5 +++--
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S     | 13 +++++++++++--
 tools/testing/selftests/kvm/lib/x86/ucall.c       |  2 +-
 3 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index f99f4f63407a..9c2d7dc09050 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -18,11 +18,12 @@
 /* TDX hypercall direction arguments */
 #define TDVMCALL_IO_WRITE			1
 
-u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15);
+u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
 
 static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
 {
-	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data);
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data,
+			  NULL);
 }
 
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S b/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
index 517727d35e75..ecec58b7c5f6 100644
--- a/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
+++ b/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
@@ -2,7 +2,7 @@
 
 .globl __tdvmcall
 /*
- * u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15)
+ * u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11)
  */
 __tdvmcall:
 	push %r12
@@ -10,9 +10,12 @@ __tdvmcall:
 	push %r14
 	push %r15
 
+	/* Save the out_r11 pointer onto the stack */
+	push %r9
+
 	/*
 	 * Map C ABI fast arguments to TDX GHCI payload registers
-	 * RDI=fn, RSI=r12, RDX=r13, RCX=r14, R8=r15
+	 * RDI=fn, RSI=r12, RDX=r13, RCX=r14, R8=r15, R9=out_r11
 	 */
 	mov %rdi, %r11
 	mov %rsi, %r12
@@ -27,6 +30,12 @@ __tdvmcall:
 	/* TDCALL instruction */
 	.byte 0x66, 0x0f, 0x01, 0xcc
 
+	/* Extract out_r11 pointer and write if non-null */
+	pop %r8
+	test %r8, %r8
+	jz 1f
+	mov %r11, (%r8)
+1:
 	/* Extract status */
 	mov %r10, %rax
 
diff --git a/tools/testing/selftests/kvm/lib/x86/ucall.c b/tools/testing/selftests/kvm/lib/x86/ucall.c
index bb4a7215d9b1..4e4fb9a8fd51 100644
--- a/tools/testing/selftests/kvm/lib/x86/ucall.c
+++ b/tools/testing/selftests/kvm/lib/x86/ucall.c
@@ -13,7 +13,7 @@
 
 static void ucall_tdx_do_ucall(gva_t uc)
 {
-	__tdvmcall(TDVMCALL_REPORT_FATAL_ERROR, UCALL_TDX_MAGIC, uc, 0, 0);
+	__tdvmcall(TDVMCALL_REPORT_FATAL_ERROR, UCALL_TDX_MAGIC, uc, 0, 0, NULL);
 }
 
 static void *ucall_tdx_get_ucall(struct kvm_vcpu *vcpu)

-- 
2.56.1.915.g69d5ec7298-goog

