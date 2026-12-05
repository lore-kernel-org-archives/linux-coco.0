Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431151;
	b=wnw88Y6jDY8Y+BJAVPcD8/MJzaaRUSHX9b84BJjDpmM09L7kYDbi7lzwEWasfB+Rcils
	 6Bb0EFPhky1ZrPEtP3B41rH0kYiDiKCrQUsZqlwE7rzRt54b1PLGCUCw2HyiM5ul9t0G6
	 TaTljlHJXK/aJyY9UVevCJ9PCXj50FyiQ0OUBuNqyNeobJ3QSAeRqArX0myveruq+NlvU
	 2g3zdds5eP3FBgYDoR7ZDp9cE+F4S6nMWNxSuIoRveV8QD1znKd+TYBov7l4XwGl7QHVh
	 UadMlWfLvQCBGrbOnQx/Sa+S9t1nmUHqRMuoh9P38XHPhtlacoMNUqryJkGv1BrLBQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Zhsl8vSjHPGMpbHP/B+hBBnxaVAI4zg9NWzPStIV1bU=;
	b=tEY+IPjtHTqg1rO3rWPnvm1ltPJLO2QtIkzB7f36ghU0LnvcjvGgSQoAdjW+JhEdNXbA
	 8/ebY+AOne/1EUFYyZ6NRc7T2ip1EKyn22mqpep0pwle+hstjEywmNwHx2xtt/iRUIdms
	 3cYOD4lDojIceHFs/4hp1uj1Hk13c+S5aQ4RmtIaj8IrlI4FdGX8DY3H/8OqyQpDP9Q0r
	 7xWkqI56SaopqNqI2xqgWK4E/zlUKIqGoOlUNgXUQ2SgDAzLvwTd0ldkpEYOOF0kknlGb
	 H4wS/xm9ZIdxLU+8jObtD6COu4wFtubQtEJnOPv5vDfjj8jJq/K+4eOOiwNd4j8NKRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D3AxPYww;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4E8606A33B
	for <linux-coco@lists.linux.dev>; Sat,  5 Dec 2026 00:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC4E8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D3AxPYww
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so857601a12.0
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 16:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431150; x=1797035950; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhsl8vSjHPGMpbHP/B+hBBnxaVAI4zg9NWzPStIV1bU=;
        b=D3AxPYwwOwX5iY02Y0zMzDEL/P4+GpDc9Gs3pbMkivM15mSTl6VkAhJOMDSg3HYIHG
         4esNM2uxPHM+rAtlqnHo3s2HoUBfNRyn3z6PIlcb4Y/IVs6SLuOmU9W1Ex5poz6ezPSe
         PkQX+7iT81FxGHr+gHUi2VxviZWeqP8Ay+fCXisAkEGlzqp2KnST+NLxgyhT3s14bjR4
         X4+R3ooHmqjQ2P5KRLvPsWLxtXExepSI6eDq2exrqwDWjfEMEUVuJV4uggeMiySKn7NR
         135utq1rnHzizXElGCo5EZfJl7SmR3huPlYKRxvm8Sjqg8sKAw9CFeB7Ew4r0llRYu+U
         QIeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431150; x=1797035950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zhsl8vSjHPGMpbHP/B+hBBnxaVAI4zg9NWzPStIV1bU=;
        b=HyFYvEmcyWZJeEi7eqHeM5acxc9UIxzlv46658NwoLiyrbGRlDGyPBF6XMSqnZKEeP
         TclZWgGDZZwsxMWJuz4yL5hhTDn/QWVcXNnebpdRjpMFQ67htCqFnBGjDgXgJHRFJLsW
         ea4SGrVene7BghEILvqWBdIbHdmBciczSE3jdmoFVnsnCG9RRK/2TvQiozK7ByAJbj46
         YCO2aCpbOzvLngTfAN13B7VjH1k+vQa08wchVQJI9Pab+TKyE2Qr8me4oGgKgYr8EqIn
         RAFgEGdSz4zmaaBjS+gf7d1OmHBdqM1DTkoxlBKBaj5wdGgGxagJlteaYDh6r6ojyvEw
         NAPg==
X-Forwarded-Encrypted: i=1; AL+hErGXbAM4y6EZtSgoesmUmpnw2SwGvv7GTW7qAjbhc5p7BZnk0wjPJwUn3ci7nWAPkzG4icuGuuIazdyI@lists.linux.dev
X-Gm-Message-State: APuU4Z/8s8ImU7ts+6tWAECe0oGppfSHV97eAOp2j2wm4c4emGwRiXA9
	jolzUIv1uLZKINTVIioU0GNmY+jgr+9yi2hWvw7kw7Q0Gh07mq3Kk0NL14YKGHLnfNnpdY1RSEo
	BcQqh8g==
X-Received: from pgcjt20-n1.prod.google.com ([2002:a05:6a02:8b14:10b0:ce1:280e:c5f9])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:431e:b0:3fa:988:1ba7
 with SMTP id adf61e73a8af0-4155f009db3mr3545358637.11.1796431149993; Fri, 04
 Dec 2026 16:39:09 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:36 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=1718;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=unZWjpNs55rAKnVLXCahmWf58s+CFaFQoSeOkV6hwIo=; b=dDxWIReLSg7wUB1uGfunSMR8DqGy5ICHelpuDSmbP+zPynPHL7TyFLAQ5VnuLKmhd+D5O/37B
 1jlLiBN5/Z6CH1jbMdONSSGGzlHf69JHrFu5RCCKugHGKXEmCiwv+eC
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-1-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 1/9] KVM: selftests: TDX: Add TDX_TEST() macro to tdx_vm_test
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

Introduce a TDX_TEST() wrapper macro that creates a single-vCPU TDX VM
with the specified guest code and frees the VM upon test completion, and
convert verify_td_lifecycle to use it.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/x86/tdx_vm_test.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 7cdcaf33b585..6ab8ad52bd4e 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -6,24 +6,31 @@
 #include "ucall_common.h"
 #include "kselftest_harness.h"
 
+#define TDX_TEST(test, guest_code)						\
+static void __tdx_test_##test(struct kvm_vm *vm, struct kvm_vcpu *vcpu);	\
+										\
+TEST(test)									\
+{										\
+	struct kvm_vcpu *vcpu;							\
+	struct kvm_vm *vm;							\
+										\
+	vm = vm_create_shape_with_one_vcpu(VM_SHAPE_TDX, &vcpu, guest_code);	\
+	__tdx_test_##test(vm, vcpu);						\
+	kvm_vm_free(vm);							\
+}										\
+static void __tdx_test_##test(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+
 static void guest_code_lifecycle(void)
 {
 	GUEST_DONE();
 }
 
-TEST(verify_td_lifecycle)
+TDX_TEST(verify_td_lifecycle, guest_code_lifecycle)
 {
-	struct kvm_vcpu *vcpu;
-	struct kvm_vm *vm;
 	struct ucall uc;
 
-	vm = vm_create_shape_with_one_vcpu(VM_SHAPE_TDX, &vcpu,
-					   guest_code_lifecycle);
-
 	vcpu_run(vcpu);
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
-
-	kvm_vm_free(vm);
 }
 
 int main(int argc, char **argv)

-- 
2.56.1.915.g69d5ec7298-goog

