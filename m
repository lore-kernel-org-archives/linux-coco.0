Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431153;
	b=rpTqBiJGg4dlYmT0TBtPGLEEYL4HVAHUXwOKZ42ckSPdQFuEK433Yo6eeleGTkg8BLbE
	 v6+scsZL0nCEw4tpXczZUIGl2BEylfbn5fQlxGywlPNnqN/OuVYgDfVGbd4ptpMUoU8Vd
	 v2gEdTTwR8gZj+9Z8yNAhWgUwaHIUQDuMmdT/i5g4L7lVkc7hkfk0TtUqL0DwwUYNAiix
	 NITR3/p3JWJmPP7JR0Qm0Y3YGXqeaqkNRwExJdsty0zxb4eGY9r4zbF9haHrwgjSxjgHB
	 hnRE3yHblhAJt59YZMN//dHDKIZ7KW4dGPbStW74nqMdR2bGCMdZp4nwyg/JTvhU3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YS/XS0nbo+GZTp2WOWxtbd0oze5OX2sDrpDhcYUyVe4=;
	b=1/lB2I2dwx2M9iMHhlrLrhf/iIAtp7uv1AE5AllOepyiJNjyVENdOFKWDB9rdqotgDxj
	 T/1e3iyqg0Uphzba+XYzRzuP4j1U5qgV2/NTc+WWD9SU8Gfg2prGjfw39pjdoTpxpCsGG
	 M/OYZAnq3aADBXd09k2YQT2qaU5EI3OqM+6PlvMG0LqCCmhwosdRuCdqDm9dperxNr0s/
	 FZl1pTEb35YuHAr+W4VxVZP/krc5MB2NLW+6gJz6JaQVBgmApRh3V9pfguNzOMs3Z18aJ
	 SA/hVJkVuV1RIisxZDaGl3A+XHH8w/Cm/mzy/NQmmsoWY0dLca5gtKYeNmgi5P1N0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z4g2cd6r;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B309606A6BE
	for <linux-coco@lists.linux.dev>; Sat,  5 Dec 2026 00:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B309606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z4g2cd6r
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0f5721453so15629395ad.0
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 16:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431152; x=1797035952; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YS/XS0nbo+GZTp2WOWxtbd0oze5OX2sDrpDhcYUyVe4=;
        b=Z4g2cd6r6d322crVVO+N+gvkXJZQ+GuYgnxgd5RDi85v9JzPT20os+DLOWVxD2iXVP
         e8hlZBrdithocKMvjHiATLaka1KIuV9j2/0RTFRdDAtg8SEy9tmF0yX/GgLxEY3FrndO
         0rz7VqG1jfFj+LzP6LxwvkJhykx061jEvOhuCyBvtUjuqdDtzwNCYpNnHwdQCMcUJ4Sq
         QmPKlQmOLnMkCnZfSam/NgoHCp2wgCZFa7yl6FUQJExqFN4t6FqUHX4a/rJP5yL2KSlK
         VLzNeBkEIWw7cGwFfCTyRI/MT1HKIkZOTRso9YM6YhQsd7my9YDADWFlHYFWI749T7x6
         VmJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431152; x=1797035952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YS/XS0nbo+GZTp2WOWxtbd0oze5OX2sDrpDhcYUyVe4=;
        b=YaLJAoGxxsir7/zw4nQFT2VmGhKLvANPLq7xjHQJ1GbMb3Eq74JX3Rh5DPKsSWBzYd
         6EsXd8tncPiKEjNjLXbwBW+KXI55CDgMJ/PRxA5qbUR/ohgh7yBN4i4QflJZXXAFGLbY
         ZOo4ve2MvMR5GC4VLssomSa6yAuJUmkvf0J98oKdCtnCDWhBSXp/ZIFFEgMtXr6HL1Yg
         /j3R7Gco1HBLG3K8K/xCz9ShwvGqHB2WdXnDVTMOnlgGH/6sS5K7pr3upm/b/O/8qFUr
         Ymocu5eOQCS5qVS97W5kt+kXHT6HqeMzM+usKvD/NUQ0z+R8DIWeDxkcy7ZribqMOYL+
         SvJA==
X-Forwarded-Encrypted: i=1; AL+hErHgvUXV4JoMYM03Bl7Dr6QSAa5+zAETgKJ39cHhQOY+lvtM/5cabE0q2PHROXhc6L7C8IYwKvWLg/xX@lists.linux.dev
X-Gm-Message-State: AB4q+uG7FHikRDU5KkvHLiSNbgW7s7XmAEI1RDCtbncWeWXvVvniJoVd
	FNUIOZw3bsjWBb84jMYi+REhB9QgQi9r/VwBUK5in4abe50wYKtzVWdb7nh4mEtEoJPJSYSukO/
	f6gA1Zg==
X-Received: from plcn1.prod.google.com ([2002:a17:902:d2c1:b0:2f0:4582:3a74])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e847:b0:2ed:352d:c619
 with SMTP id d9443c01a7336-2f1ba1f1085mr38693525ad.46.1796431152427; Fri, 04
 Dec 2026 16:39:12 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:39 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2552;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=rqXxEfzcyO0jQ1VfihudlFviHbYlpWM4J3VQWYqUU2A=; b=TKrH7wq1InZyMjFtqzrfyCZjQqk2ZKLaD8y26N7bKJVuqm3ObIaE9sQUIkL6f8DCvMOO+RhBY
 LmYcMJ1XM7sA7rta9dn5OyJ6sJXafrkXCo60BmIxjhGJ+G1yuwV1ppw
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-4-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 4/9] KVM: selftests: TDX: Add TDX IO reads test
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

The test verifies legal and illegal IO reads from the guest.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  7 ++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 27 +++++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 9c2d7dc09050..1419c457c719 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -16,6 +16,7 @@
 #define TDVMCALL_STATUS_INVALID_OPERAND		0x8000000000000000ULL
 
 /* TDX hypercall direction arguments */
+#define TDVMCALL_IO_READ			0
 #define TDVMCALL_IO_WRITE			1
 
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
@@ -26,4 +27,10 @@ static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
 			  NULL);
 }
 
+static inline u64 tdx_io_read(u16 port, u32 size, u64 *data_out)
+{
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_READ, port, 0,
+			  data_out);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 07bfaad422fe..02b317371f61 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -66,6 +66,33 @@ TDX_TEST(verify_td_io_write, guest_io_write)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+static void guest_io_read(void)
+{
+	u64 data = 0, ret;
+
+	ret = tdx_io_read(TEST_IO_PORT, sizeof(TEST_IO_DATA_VALUE), &data);
+	GUEST_ASSERT(!ret);
+	GUEST_ASSERT_EQ(data, TEST_IO_DATA_VALUE);
+	ret = tdx_io_read(TEST_IO_PORT, 8, &data);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_io_read, guest_io_read)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
+	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_READ);
+	*(u32 *)((void *)vcpu->run + vcpu->run->io.data_offset) = TEST_IO_DATA_VALUE;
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

