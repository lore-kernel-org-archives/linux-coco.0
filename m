Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431152;
	b=m52yxOS9uJe7gExoFa07WB+fPVDyHYsRVYzah/kzv01kOljYHTMWmdVZWxQsBAz+dLik
	 oFnCXqh58tqP9z0yyViPt4n2/x53afbqvMTAkvZiDZbxIR8BnKRZSwk/sOjmxd1ltaj7h
	 tcyGmOgeBgitjDw3fkm88JKqsaG1i6hZ8GrxWM49k5qTYOS6dDN3bbO9PFEzhMqGTHRFn
	 YdsKAU1VQJo3VjjLVUxxwBo9ntmht6thu9L/SQJXbxNXhUlvrw/UdwULILSj1GugUWNgu
	 AVz+c4caSA5xEnfbTWdAKqgp04p1k3JytNNUfMbSLUrBT0+U1n4tmfQC5I7yUZAUtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
	b=bm8WPfoOEmWIYwcJg3ZHsqWCQ9daHwIicsEY4ld1GF67vDnnM01WpBafA5aPbkCYhOLM
	 t3zD441jaUKh0lljP9ToqFSNFgLs9WN51TygIWnd2Gkij1mK90SC+s2qYGbCMFZo9Cuas
	 rJtXCGFNV0yWE9z8EhMiNKbwcZjX9nifOKqS8zqIucn63mI60/aRoAnECHiI190jDIN88
	 OeP27m2SJUVa5EYMsdep6r7s2TP3UhNVzG5aTbeHtUlnof2g22dSlsXOTNVNBszXfspNz
	 ZhOML/Fk5+pN5RfAUM0n6/l91cIeIrcSfY/VYV6SxBwzrak7gyYiEPPxWkAlTev/rYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J4egeW7p;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72B8606A68E
	for <linux-coco@lists.linux.dev>; Sat,  5 Dec 2026 00:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72B8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J4egeW7p
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05b674e3eso14973075ad.0
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 16:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431151; x=1797035951; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
        b=J4egeW7pM9hJ0FqEW/voXU4+kLImB6HXDeX8H/vEE7SVRuxIqwkBy8nyYvp9huzYeG
         V+US4CZoZeMeAzg/JF3djB1WZeKavjB7pyE9JMirBfbI0g5WvjvbaNI9tvt3ihGeMVxc
         Qeryt3BT7SVK6x4curxmr7BziiVh8lnaksAkQC8uSqiBKk8K0Bb6nI74yhpH0BBIcEBq
         u7mt5G5KD8u/+jdjTxQ8EUqzN1ooc+qETjzhh8pRNs4vgJPRvEPAyvwAKfsatSKYghg6
         qDwpk+cK3djJi56qG5k72xY3TfpkOywgsQc0oR1rch0z2fsQnJm/8/tk1QDDc4QP2Md6
         k84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431151; x=1797035951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
        b=hjjNNweReYxLnnt8+Vb7zS6pH5uwxLKDTZLsu9sG8weoe+dB045ldbVOmLgHjP5KWD
         /4IGhOQTtbwjCK+7P6NuaOHL1WiatPQXp2GSldCFI6aN9UKNKvU3D2WWmeFV968II9m4
         5etSvYJE27Y5K1eAOOHs4/ApIGJFqMcv98V9FuUKR/ARuZl+0PDrOQN/HA8sj6rnGbvD
         Zge4UWt1ZYUaxIq8R6KNhNBJNhI0bgdFEWpnI6siAMYrzu1ZtGBxZ7EVUgJPfTC5e0fp
         OwJQ3aR0PBpTib22HpkGu9M4CVMiU35eEaMni2qA/4OFKuQaLe8+jvoOXjfBHIRd6hrl
         vncA==
X-Forwarded-Encrypted: i=1; AL+hErFdrVqIfXMeN1S7au/F+Z5utCv8qK22XeqjYHMAyDEQOaLkjwl5AAtsAZ/rUVHXbSVrjZhDqFyAOi94@lists.linux.dev
X-Gm-Message-State: AB4q+uHhpVQBIVqoMTFYtxnUGYXKGbNr5vgjQ+R54Ph+d2GTAZaBt53T
	AcI9YqgreahoKeSDPa5y30Uhy+B0tdHddgq7fE4CfUWNGEqvLhxFS83L8TIf7xZKtidumhvH0lB
	1V0wJ9w==
X-Received: from plrf5.prod.google.com ([2002:a17:902:ab85:b0:2f0:424a:82c6])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cec2:b0:2f0:2361:6da1
 with SMTP id d9443c01a7336-2f1b9d19fe6mr36337345ad.0.1796431150830; Fri, 04
 Dec 2026 16:39:10 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:37 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3083;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=Qy0Tn7rGNn5s9zBqavlq1/HvLjXz7g22BublE+xiRJ8=; b=IYrR7aO7bnSeLe34Ti+LxYXcNXPHlCen2t+ezjgSLVvXe/IvwIh7LflXllqh7FkhRPGS9zcw4
 igzRMoakk/aDM9Oan4CIAqUeT0XQHM7A25hWMnbM93VfJrY9Jq1+q3p
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-2-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 2/9] KVM: selftests: TDX: Add TDX IO writes test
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

From: Sagi Shahar <sagis@google.com>

The test verifies legal and illegal IO writes from the guest to the
host.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h | 12 +++++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 33 +++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 9982aaaba885..f99f4f63407a 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -5,12 +5,24 @@
 #include <linux/types.h>
 
 /* TDX hypercall Leaf IDs */
+#define TDVMCALL_IO				30
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
 #define TDVMCALL_GET_QUOTE			0x10002
 #define TDVMCALL_REPORT_FATAL_ERROR		0x10003
 #define TDVMCALL_SETUP_EVENT_NOTIFY_INTERRUPT	0x10004
 
+/* TDX hypercall Status Codes (returned in R10) */
+#define TDVMCALL_STATUS_INVALID_OPERAND		0x8000000000000000ULL
+
+/* TDX hypercall direction arguments */
+#define TDVMCALL_IO_WRITE			1
+
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15);
 
+static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
+{
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 6ab8ad52bd4e..07bfaad422fe 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -3,6 +3,7 @@
 #include "processor.h"
 #include "kvm_util.h"
 #include "tdx/tdx_util.h"
+#include "tdx/tdx.h"
 #include "ucall_common.h"
 #include "kselftest_harness.h"
 
@@ -33,6 +34,38 @@ TDX_TEST(verify_td_lifecycle, guest_code_lifecycle)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+#define TEST_IO_PORT		0x50
+#define TEST_IO_DATA_VALUE	0xABCDBABA
+
+static void guest_io_write(void)
+{
+	u64 ret;
+
+	ret = tdx_io_write(TEST_IO_PORT, sizeof(TEST_IO_DATA_VALUE),
+			   TEST_IO_DATA_VALUE);
+	GUEST_ASSERT(!ret);
+	ret = tdx_io_write(TEST_IO_PORT, 8, TEST_IO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_io_write, guest_io_write)
+{
+	struct ucall uc;
+	u32 port_data;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
+	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_WRITE);
+	port_data = *(u32 *)((void *)vcpu->run + vcpu->run->io.data_offset);
+	TEST_ASSERT_EQ(port_data, TEST_IO_DATA_VALUE);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
+}
+
 int main(int argc, char **argv)
 {
 	TEST_REQUIRE(is_tdx_supported());

-- 
2.56.1.915.g69d5ec7298-goog

