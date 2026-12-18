Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638135;
	b=IElrMwR8OvY/AsJt1CFcSHVqcbHegbWjDgSplxrLUIQSCop2opqSJiVbyyF9zEqmS5x/
	 3gSUx+SIWlV1O9KvTCu1fex9W5PmzzBuIn2qDYf7WZUmWP2RVp5KMZbkdYYD7Ln+F5JyE
	 aZSzntXde4B7WhO3iuWtU/sVlGKOtEOboRj7l1bp8srsh64pEO2r+ZpPd5LgNPdpC9cbo
	 Td6dvZA5g6CdsKtMFolwu76gkbCBf4mU+m+RlChSYSlqNoWTfGEu1gGGEXa1ONTZIkCF1
	 zI48nVRXqRNvswai/lWdLnh9CLwUbPHbUTKE2zkjLrdWF9w6k5kiUpyLssbW9YPkjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yo+2TTZjk0XHBl/HWvGaD3YFkiqYCKinasj5Sw0zyYQ=;
	b=Og6/AwWZ4TfIsoYrgJpKOItsSPATgSuG/YN/ecFoxhuOzedNtbw5+19Bu01E02JwkiMZ
	 yug9zY2n8XqYcaB9rylZpXnYExKl2RQ40TUPXe9s3NzAxaoteKfbc+51FRu/z6O36uxZ0
	 aZkZvuD6hXhK4u+cIOX48KX0q3zWgMyxEOxTH+KNL8/Hxw0Yi4WXG7ZmozW0ps0zM5ANQ
	 xf5PlJgiBLoaXMyP5MR0K4nLv8iJpezwaCCTVnn3/52+fLTgvuDrfsIMyjHnw5yOsmYBV
	 lNt44yUg9VlZZCkFVIcze7uRuhqCsOUatGuCynlC5FrPShQf/JGOrTYnLRISjnvBQKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--afranji.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L/3GWUdY";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD2C606A334
	for <linux-coco@lists.linux.dev>; Fri, 18 Dec 2026 23:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD2C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--afranji.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L/3GWUdY
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so4107812eec.1
        for <linux-coco@lists.linux.dev>; Fri, 18 Dec 2026 15:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638134; x=1798242934; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yo+2TTZjk0XHBl/HWvGaD3YFkiqYCKinasj5Sw0zyYQ=;
        b=L/3GWUdYTasYEGbq5y7+xiNl6VaxW3weYRExrlH8qWJJYIUNeMC8bwDmftp9jj60mI
         FCtEqzNJ2JXWJcFZUm+GxOtLlHQzaOzdovbkcLmqpA/2+gd4Xg8ZrzewZ3gOLZPUBX/A
         3Shx0iDFmuYp4HxkBq0ZAVrp2tVgzh7GrCe1uPI2Pb7/seZwq/idNQbTim9sNt/80UYW
         UIksT64cG9jF/kfyAtxFveO2fqbc2AkcXR+hrYcjNf1EIoQe2bWbIcPCu3EGMU1eK7gG
         W01/ikA4ankHyU4NuqzGMdtNtWtTW8mhwfDnjbrIa+2mnXVo7v+f0f6FHypFgiW9DAlf
         p6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638134; x=1798242934;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yo+2TTZjk0XHBl/HWvGaD3YFkiqYCKinasj5Sw0zyYQ=;
        b=EHwEpfO32RhSSawmYZxqqe/MlH8cMmPnBPMj22mppCdCXAsxPFTD+DXzA8vdLmz4c1
         wc3wlsSXPN3A2zudgIYlN6OPP9q7ipSyCDZvXiJtmMB/8hqtNRYV7xVSmecIa7U7H2LU
         i+pfCYk90UfZwq6bgy13t1VMO2lSfgtplBz1aVYDgiF2S6YKP/veCNhzgrYpsOk2tSIG
         7/7yLHXfYyPaIRnPE5t60e4itdKYfeE2IgFhTmPoUEkoeNL4ye7FPYIsF5sosz6TdWiZ
         EDqDa/ENyWkgrlv7MkPyMH0uyVRkL7GiYz8koXG5p217rugCNxla/D9ykmnrWve8F9x1
         wyZQ==
X-Forwarded-Encrypted: i=1; AL+hErFGJFRn1LVxqodWcq378ejgt4JYswvS+IpJzNm8pdsuruE2hD5v1rOzVx6LihclIcRpA390ojdt7/gU@lists.linux.dev
X-Gm-Message-State: AB4q+uEQLVVP43C18VhdwkvZ16upVm9+XvmuW+MdQ77cTqxR93zGaOXA
	S+/9tdleS+U4aaYxRDMPNcBD7IVwgBkPWMH0NUZmk/GLev/8FsZHrtTA7l5zp1D2Gy7hL9nWWOS
	wvKUFwtMXbg==
X-Received: from dloo28-n1.prod.google.com ([2002:a05:7023:a5c:10b0:1b6:27c4:9f76])
 (user=afranji job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb8b:20b0:1b5:4b48:b9ee
 with SMTP id a92af1059eb24-1c14fc1ba56mr299671c88.26.1797638133484; Fri, 18
 Dec 2026 15:55:33 -0800 (PST)
Date: Fri, 18 Dec 2026 23:55:30 +0000
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218235530.2249181-1-afranji@google.com>
Subject: [PATCH] KVM: x86: Don't accept ExtINT for protected APICs
From: Ryan Afranji <afranji@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Binbin Wu <binbin.wu@linux.intel.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev, 
	Ryan Afranji <afranji@google.com>
Content-Type: text/plain; charset="UTF-8"

Never accept PIC interrupts, i.e. ExtINT, for a vCPU with a protected
APIC, regardless of how the guest has programmed LVT0.  KVM can't inject
an ExtINT into a TDX vCPU, currently the only user of protected APICs, as
KVM can't directly inject events into a TD, e.g. vt_inject_irq() is a nop
for TDX.

Because kvm_apic_accept_pic_intr() looks only at LVT0, KVM claims it can
deliver ExtINT to any TDX vCPU whose guest has configured LVT0 as unmasked
ExtINT, e.g. as is typical for the BSP.  For such a vCPU, KVM sets
ready_for_interrupt_injection, exits to userspace with
KVM_EXIT_IRQ_WINDOW_OPEN if userspace requested an IRQ window, and consumes
the vector provided via KVM_INTERRUPT.  kvm_check_and_inject_events() then
calls kvm_queue_interrupt(), which sets vcpu->arch.interrupt.injected, and
vt_inject_irq(), which silently does nothing.

Nothing in the TDX code ever clears interrupt.injected, e.g.
vt_cancel_injection() is a nop for TDX, and so
kvm_event_needs_reinjection() is true from then on.  As a result, every
subsequent NMI takes the -EBUSY path in kvm_check_and_inject_events(),
which requests an immediate exit and trips the WARN_ON_ONCE(run_flags) in
tdx_vcpu_run(), and the NMI is never injected into the guest.

Rejecting ExtINT in kvm_apic_accept_pic_intr() covers all of the above as
every ExtINT decision in KVM funnels through that helper:
kvm_cpu_has_extint() returns 0 for a PIC interrupt, so KVM never queues an
ExtINT, and kvm_cpu_accept_dm_intr() returns 0, so KVM never sets
ready_for_interrupt_injection and never exits with
KVM_EXIT_IRQ_WINDOW_OPEN.

Note, KVM_INTERRUPT still succeeds and stashes the vector in
pending_external_vector, but the vector is only ever consumed via
kvm_cpu_get_extint(), which is guarded by kvm_cpu_has_extint(), i.e. the
vector is never queued for injection and so NMIs are injected normally.

There is no change in guest-visible behavior, as TDX guests have never
received ExtINT; vt_inject_irq() has always dropped them.

To reproduce the bug, have a TDX guest software-enable its local APIC and
program LVT0 as unmasked ExtINT, then have userspace issue KVM_INTERRUPT,
KVM_RUN, KVM_NMI, and KVM_RUN on that vCPU.  The second KVM_RUN hits the
WARN in tdx_vcpu_run(), and the NMI is never delivered to the guest.

Fixes: 24c12911160e ("KVM: TDX: Implement non-NMI interrupt injection")
Signed-off-by: Ryan Afranji <afranji@google.com>
---
Testing: on a TDX-capable Intel host (TDX module 1.5.36), using a TDX
selftest (not included here) in which the guest programs LVT0 as unmasked
ExtINT and the host requests an IRQ window, then issues KVM_INTERRUPT
followed by KVM_NMI.

Without this patch, KVM sets ready_for_interrupt_injection and opens an IRQ
window, interrupt.injected is stuck at 1 after KVM_INTERRUPT, the NMI is
never delivered, and the WARN in tdx_vcpu_run() fires.  With this patch,
none of that happens, the NMI is delivered exactly once, and there are no
WARNs.

Also run, both with and without this patch:

 - KVM selftests: with this patch, 90 pass, 25 skip (SVM/SEV, SMM, Xen,
   forced emulation, etc. not available in my setup), 0 fail.  Without
   this patch the results are identical, except that the TDX test
   described above fails.

 - KVM-unit-tests (x86_64, QEMU with a split irqchip): 70 pass, 17 skip
   (SVM, forced emulation, PMU, 32-bit, and tests that need non-default
   module params), 1 fail, with identical results with and without this
   patch.  The failure is hyperv_connections ("receive pending message:
   0/2"), which fails only when QEMU uses a split irqchip; it passes with
   kernel-irqchip=on and with QEMU's default.

Tool use: the fix and changelog were drafted with the help of an LLM coding
assistant.

 arch/x86/kvm/lapic.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index dd9e195db6b0..e006386cbfba 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -3203,7 +3203,19 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_apic_has_interrupt);
 
 int kvm_apic_accept_pic_intr(struct kvm_vcpu *vcpu)
 {
-	u32 lvt0 = kvm_lapic_get_reg(vcpu->arch.apic, APIC_LVT0);
+	u32 lvt0;
+
+	/*
+	 * Never accept PIC interrupts for a vCPU with a protected APIC, e.g. a
+	 * TDX vCPU, as KVM can't inject ExtINT into such a vCPU.  Accepting the
+	 * interrupt would let userspace "inject" an IRQ that is never
+	 * delivered, leaving a stale interrupt.injected that blocks all
+	 * subsequent NMIs.
+	 */
+	if (vcpu->arch.apic->guest_apic_protected)
+		return 0;
+
+	lvt0 = kvm_lapic_get_reg(vcpu->arch.apic, APIC_LVT0);
 
 	if (!kvm_apic_hw_enabled(vcpu->arch.apic))
 		return 1;

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.98.0.rc2.307.g244b56dba8-goog

