Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431156;
	b=kg3mqjSB0yze9QmMcmp8n3XrSdJUl0reMPm1CJJQPjw0mi7kOAVx+c5k0KKNKIGJ1M71
	 vZWnhB6EA99ZdlecVyw4sNZWZ8/d2QXWKo77nULh98BohYx5JCD3c8EcKgrytUILlxFMq
	 P5YqOIpdac4neNfj3b2ctirL3PCII0QggHztRdRMEKfP7BMMh0pOEBkNaK+XdisrD7/ak
	 qyrmsguyRfmwU5JyjC7HLIFIcocaibbgd4i5FKN9wHkg7tkWoPbC+/lKH4yuvB6gsgHSs
	 pQ8Tj7vl9lf2LgT/rQXd863BZWbiEqdb62Cf/ZvCmGUHjw5dcWe2RDIp8Ph2qxTDyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rS9xcTpiqhVYzk6nwdVDV/jw6oPQqd/BOuYqgUUULKk=;
	b=bE6dLobv2FdUifaWe6TldLifuKaRMYe1kKcpWakdG3clySqZeQZCSu//4AP0tKCRwqbq
	 4S9CCbh3ZjrE4uZq6LHEUcvq12r8cMzF5JsL7XWrHU/Sg1ClFV2dx89XqIJGz5bDD9wFY
	 P1hs7qShF/EYezH/7s7Ca3jhKsqrBzaGC9kZtfJFGhkYEnWUzz2ryrMgu1tL8J5mh5Bnb
	 KU4P+t8h4Ek6kvMM9y7yOxjofyaEYuL9IKjs3DLHQeHnS4kqe/ExckEKR7sjuKTeEqSkg
	 RK8Wywcstj8E2lplfOCr3/l/HGfPRXhIiNvKBB6VgzqCsuoeMPxCy5UpffmRZgGtdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLv+I2mh;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB26F60A263F
	for <linux-coco@lists.linux.dev>; Sat,  5 Dec 2026 00:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB26F60A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLv+I2mh
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efa9aea3c0so24983895ad.1
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 16:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431155; x=1797035955; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rS9xcTpiqhVYzk6nwdVDV/jw6oPQqd/BOuYqgUUULKk=;
        b=gLv+I2mh6ltZCjjHXgadMS03Tn0oT9AezlrwmqnHWrZ+OmVfQY00WXNOeEebsBfF0E
         pc/UdGYOWShph3TD61ggyRxp5o2Yc4OLgvjR/e2dWjfNlPfmFs7sA6210YyO8olDD1qf
         CNYhGdd3naEoCcVna4Wpg3QhxCdYNI+hr3KphSZWmpf6kRtcSGw8l97C/iYBT2TiXAQ9
         FDAY0nS3/Pnstpv/wtQ6xxjL0KX5Zlg0Uss6LTYoQw3RSrU6hrUCL22kPQLVF1C/EKd/
         71tUsUUYOsDf58wlRJsA/zbaq/ywj/0J/9901EaZLQsE8Pku+6GVOHPdrlOJTJAYfB8g
         R8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431155; x=1797035955;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rS9xcTpiqhVYzk6nwdVDV/jw6oPQqd/BOuYqgUUULKk=;
        b=jxiniOjOaGzO7t9CExQIhcrjwnBdoO8HEhcc8ghnV1XuqlI8zVBSh6u8KqBtn+mnFR
         0G7ZP+WSb/7lezsEAERCHXQ2blrBGkoDVSyRkGAVb0vxRgkONznKE3doANGkG3DywHHj
         xTrRaU5idZECqPrNN83fuMbZ9R+ad118hgEYPgiYHFtOLmyWK5qGuwxU8LE1f5JQIWqS
         nmuTjI0B7NdOKDRH4GWPZ+/3K1LgcIPuQjweW4pdaaU8w3H3xs2baehSURUGpfouJWb4
         +U3JbqNL/h/ethbyeb6VVYW9hX7UP/hsG9ftG0Zd8u9snWFWbFyE4L30K8rCRksQqKi7
         Hjhg==
X-Forwarded-Encrypted: i=1; AL+hErEOpyOi6miBEIzC+1yOzkL78GiofdiunRlY+lb7rX2vYwglPCSaHKwMssm1DUMjnLlXaXWRMEAIBwiA@lists.linux.dev
X-Gm-Message-State: AB4q+uGTJWvm9b1sm4YiaDK5BU4oPEeGy5UlIxOf9deGx8Pqy5kHWOWW
	T6bgRY9SKDwC4mU9xdACcPd++s82rJrGhlzVsRdv2U6vfV4EiMP9A6pfvHLClyf0cYr4gj7Sii+
	v565yfQ==
X-Received: from plnn2.prod.google.com ([2002:a17:902:d0c2:b0:2ef:e2d8:5cc3])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2a83:b0:2eb:3599:aa2a
 with SMTP id d9443c01a7336-2f1ba236550mr37646925ad.56.1796431154794; Fri, 04
 Dec 2026 16:39:14 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:42 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3128;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=HBQzcAK0j4E2eCXNsOfExZ7ZiEP1S/2m0puqO7GZ6go=; b=CMh0h3o3C7dKBbuxUTEc8bWvYt9woS9dJajI9kCvkViL2TW4I0RRTCevnwzZueLL1b9QfJE02
 xKiI2VyUBCEARizvjCDebGFyE4QmYGxizoVfzy4HoYBUTiIgcCvSuMK
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-7-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 7/9] KVM: selftests: TDX: Add TDX MMIO writes test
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

The test verifies legal and illegal MMIO writes from the guest to the
host.

Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  8 +++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 41 +++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index e0916d9bce4b..055756b74b45 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -8,6 +8,7 @@
 #define TDVMCALL_IO				30
 #define TDVMCALL_RDMSR				31
 #define TDVMCALL_WRMSR				32
+#define TDVMCALL_MMIO				48
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
 #define TDVMCALL_GET_QUOTE			0x10002
@@ -20,6 +21,7 @@
 /* TDX hypercall direction arguments */
 #define TDVMCALL_IO_READ			0
 #define TDVMCALL_IO_WRITE			1
+#define TDVMCALL_MMIO_WRITE			1
 
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
 
@@ -45,4 +47,10 @@ static inline u64 tdx_msr_read(u32 index, u64 *data_out)
 	return __tdvmcall(TDVMCALL_RDMSR, index, 0, 0, 0, data_out);
 }
 
+static inline u64 tdx_mmio_write(u64 address, u32 size, u64 data_in)
+{
+	return __tdvmcall(TDVMCALL_MMIO, size, TDVMCALL_MMIO_WRITE, address,
+			  data_in, NULL);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 935d9463fd3f..06748ffaebdc 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -178,6 +178,47 @@ TDX_TEST(verify_td_msr_read, guest_msr_read)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+#define TEST_MMIO_GPA		0x80000000
+#define TEST_MMIO_DATA_VALUE	0x87654321
+
+static void guest_mmio_write(void)
+{
+	u64 mmio_gpa = TEST_MMIO_GPA | PTE_S_BIT_MASK(&guest_mmu);
+	u64 ret;
+
+	ret = tdx_mmio_write(mmio_gpa, sizeof(TEST_MMIO_DATA_VALUE),
+			     TEST_MMIO_DATA_VALUE);
+	GUEST_ASSERT(!ret);
+
+	ret = tdx_mmio_write(mmio_gpa, 5, TEST_MMIO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	/* Unshared address should fail */
+	ret = tdx_mmio_write(TEST_MMIO_GPA, sizeof(TEST_MMIO_DATA_VALUE),
+			     TEST_MMIO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_mmio_write, guest_mmio_write)
+{
+	struct ucall uc;
+	u32 data;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_MMIO);
+	TEST_ASSERT_EQ(vcpu->run->mmio.phys_addr, TEST_MMIO_GPA);
+	TEST_ASSERT_EQ(vcpu->run->mmio.len, sizeof(TEST_MMIO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->mmio.is_write, 1);
+
+	data = *(u32 *)vcpu->run->mmio.data;
+	TEST_ASSERT_EQ(data, TEST_MMIO_DATA_VALUE);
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

