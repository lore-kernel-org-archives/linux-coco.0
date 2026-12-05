Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431151;
	b=YLjvODhLjnMyCdS83Pgy1a7aoCEncQrFSAniZcCxZ+7siZxJVOsAnxWgsOVdqNe1Ik1/
	 /iTwuyhMqPBGvI4NylG2wf7rLbhaIAToQwiU/oaz/CaVvgN77NRV/GPyMp6thn2E9Wplg
	 8sQrlIYeV4ZWVE8jjclqUKTL+Wdu4Pi775xH60uvalKUjb6Hn2Imad3ogU6sz/Qh6JkHw
	 NRlRZybctQB/7/GCsCrNEQ1zSO7JZOKKZFnsfgIbPoYsxhTSLjP4fM7ZQHniU+qRI1iRT
	 Zxdhx2DPLcD1LjZv0jaqykf9buQ/X59jcvL4fuKFq9VaoIVEX2EUYrta782YXcgf2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
	b=LyApt14EEgJ3thxvlZEPF7wCS7TLpliTbDHa1tbMDE743A/ZmAm/VQqVvzRqFOeumrhe
	 j6lO7nnQg+hg0o8NAxXs9t4ofiUPpqYjATcOALggLHLBnca4q+EQFur613KaLJK5bJBDy
	 0tc8ZaWY6tAZeITMJJg+ilb+Z94p2/1Ww3QR+vM5WxSbmduxlQ7tc4wQJ/VDw9klDx4CG
	 PM1I9tk+HzW9DhAlP7HqHIAy42AjdQKtBTC/2cnldhLD7LcOozcLlAh0FA48aUS3tVN+R
	 FAOA6/nB6+GP658gLvlMcC7ebTYhMmf/FWywYo0TfVshJ0qPn4lOh+FuS1Ay0MxUW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="OgjA/ChW";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D249606A32F
	for <linux-coco@lists.linux.dev>; Sat,  5 Dec 2026 00:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D249606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OgjA/ChW
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so12862445ad.3
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 16:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431149; x=1797035949; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
        b=OgjA/ChWzvuwirDvEQYXjf8eMErq/5yCIAWLP1ceceN6ikaqB/lycyhoflKvFydH7s
         eDl8Poy4b1iMZbpPQmjkfzKvChEDUOfLbjql//7zFsxNiuJTIil2DXOu+Ipyt0KoMIej
         amRESBKm2K6j6ISLNqBL9Tg9GfQtoPr3BQ7F0yQs7QfsBFEacQpALGjm14nii/1+AaHO
         lBvIXSm14swETVFZULvE2qkWvFmm69X8in2xX58V9cR0Y5Y7Ik8LF4P4OHmmubtyrVH4
         jaXth1SiO2RcAUW6MPMwW8IDUI8cKriQAOAVxe5zWdXlP8z7wIAP3AkEREZj34WoOHAO
         xbMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431149; x=1797035949;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
        b=zUX5hycwnWF5AVzrOvwyVmqE2MEmlcGCtLRgtd97bb7updHo8vJPPCXym3oj9ZlkeB
         v6CYJfTadrlWEpOj/2Ui9duuXTL7ykLgavzcnJZgSdmnls/Xuzo8/t9IzJwzU/1022zV
         p6qeR/KQtJ1fHuyrOSAiCWc4ADUpmmcn2/PJCtybbM1NDJ7/H4zoiv3gOghkhjFgiJJE
         gC0CVmihIlsCeTS1apETaNMdsZC8fEdV0YqLTzG3+pJbp1/F01s2p7EIO08fr8dNAUjx
         BXiFhpYqZZCxZyHif0zqu3dNcHa9tvcW3PJ10QfCX7aktApRIvKjjKy2eaeoqE7T8D7q
         QuQQ==
X-Forwarded-Encrypted: i=1; AL+hErG4vONGU5Qc0OH8+Kb8+ShHiLXEeqwST76r3vEeIKbgHMCufs/qSAaopeOPKpdIkKoj1+zgOT1Ampvi@lists.linux.dev
X-Gm-Message-State: AB4q+uHnzBoUTJwmJyWq7ZN/jttllTj4ukL0DlEbfdLbHSXHtp+oQMe4
	8/HITDPy0O9dEHMDMKZZHeZ37byyj+LnIwZeRpWMxqm71ZzxbtCu2/1Ojynpd8aXvJJqj6MaS5a
	vxVko/Q==
X-Received: from pleq13.prod.google.com ([2002:a17:902:f34d:b0:2e5:cb32:7849])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:fab:b0:2e9:5714:608b
 with SMTP id d9443c01a7336-2f1ba1a32cemr35777465ad.34.1796431149157; Fri, 04
 Dec 2026 16:39:09 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:35 +0000
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJNcE2sC/x2MzQpAUBQGX0Vn7RRuhK3yALay8PPhlNA9Nyl5d
 zebqVnMPKSwAqUyeMjiEpVj9xKHAY1rvy9gmbxTEiVZ7MFuulmxzQ7qlEU4gimy3KRmKEA+Oy1 muf9lS01dUfe+H8aFWF9nAAAA
X-Change-Id: 20261202-tdx-selftests-ii-0e3968353b9e
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=1965;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=n6RLK9OyKwaA7XbtV5ARz8qY4QrLhCECl0keocQ5i4g=; b=V8ndifOJaMsLW5Wisrt9r1onZP97xKfyyNBtint+P07Y47E6gabNTkfoHXg7w13QUgC1QCFJF
 npMnrKztW7bDoHiLV4CJ1wb2OLwGh/jCGde1Oevu28ga7yzN8KBW9Ht
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 0/9] TDX KVM selftests phase II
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

Building on the TDX selftests infrastructure merged in kvm-x86/next,
this series adds basic functional tests to tdx_vm_test covering:
- PIO reads and writes
- MSR reads and writes
- MMIO reads and writes
- CPUID leaf 0x1 verification

Since this is an RFC, feedback on the __tdvmcall() output handling
would be appreciated:

To support TDVMCALLs that return a single output in R11 (IO, MSR, and
MMIO reads), we add an optional `u64 *out_r11` parameter to
__tdvmcall() instead of converting all register arguments to pointers
(or passing a register struct). This keeps __tdvmcall() and its
callers concise and easy to read.

Series organization:
- Patches 1 - 4: Add IO write/read tests
- Patches 5 - 6: Add MSR write/read tests
- Patches 7 - 8: Add MMIO write/read tests
- Patch 9: Add TDX CPUID leaf 0x1 test

Signed-off-by: Lisa Wang <wyihan@google.com>
---
Lisa Wang (3):
      KVM: selftests: TDX: Add TDX_TEST() macro to tdx_vm_test
      KVM: selftests: TDX: Support single output in __tdvmcall()
      KVM: selftests: TDX: Add TDX MMIO writes test

Sagi Shahar (6):
      KVM: selftests: TDX: Add TDX IO writes test
      KVM: selftests: TDX: Add TDX IO reads test
      KVM: selftests: TDX: Add TDX MSR writes test
      KVM: selftests: TDX: Add TDX MSR reads test
      KVM: selftests: TDX: Add TDX MMIO reads test
      KVM: selftests: TDX: Add TDX CPUID leaf 0x1 test

 .../testing/selftests/kvm/include/x86/processor.h  |   2 +
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  49 +++-
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  13 +-
 tools/testing/selftests/kvm/lib/x86/ucall.c        |   2 +-
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      | 286 ++++++++++++++++++++-
 5 files changed, 342 insertions(+), 10 deletions(-)
---
base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
change-id: 20261202-tdx-selftests-ii-0e3968353b9e

Best regards,
-- 
Lisa Wang <wyihan@google.com>

