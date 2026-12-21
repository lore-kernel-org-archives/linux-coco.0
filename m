Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850666;
	b=JzsGBDKKay1wWMdM/xKvHAMRvasSTeOin+IZahzVQ3owkR8VtlBfLlyFZRPTlaiRJyqW
	 1i5/nzJSkfBaxwWMH6U649hrhaNWDEHeQtNYXdrOY5CoVj4QQb7TmZ6HuDLo8LEXa3B70
	 fqQkWMKkB9NonWLn0s0uexqpIeWOrniHdi+GvtAesV8wYSLywYIP3CMvmuLIwC/Xi7V43
	 ZA/lavrUV+H7v81hhqEWhpev/xyQs/L4yJw9T/tXu2nDoSOObxp3/YLVx/2iXE9ZfLD8z
	 jmzcmdqcBv1h1l5hDhxIkwvS4J74OmAEvk+iVGcora18YvCegV4/gk9DaWrqF099vsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850666;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WCKGJTTP6/1L6Ce4cvYH2lHdB/4B0DWRwpn7Eo6OS4U=;
	b=4nHpb5bQk/+PDlTyr3Kn8gIZfBZKeZ1fFvJ1ZkGB0y8XJeM9Z54KnJ0hOPZede4nC1Gt
	 9zvS+oUBnW30uHHkD9A+BAr4eNbXZx7UeGzfEekhZvIt4b3wqh/p+hE1mXLKIRxpiyMEY
	 L9MBSflqUbUWZh2PpaIW4GZ7+sFxAMIzTALoRpiUImpbEpgeODxO8YgYPz4yV/M0tgCqL
	 SswB14tnHSI/M+cm5hRrQgOA1p88DuT2RU6JrPZoWtbHDLgxSmUhfSfYXa77KQke+V4Ot
	 +yq52zRRXwfHSjqx5wdRa25LddHpVLoyaNzXbKJc/pL+i8ewP5CNgLjFhXqhs6w5hsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQb1+JGj;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8B7606A31A
	for <linux-coco@lists.linux.dev>; Mon, 21 Dec 2026 10:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQb1+JGj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850666; x=1829386666;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=WCKGJTTP6/1L6Ce4cvYH2lHdB/4B0DWRwpn7Eo6OS4U=;
  b=XQb1+JGjve2ntffXkE+Mb9IWk5OT56DEFCR9DXG9ZEFEdEq19E0wB8ze
   w+JNj+HEO56ZeVDiEUfKE7kpVtgD3CyeZkTTGM8zJg9BNZEJldXQmaAVa
   FKHBZtcZCWL8Ym4a/SGDDwQwUURagR4/kZMI1suHBlLvTyHXwLJL3IGHk
   oO2BjSgD7m1tvdZJsnJBd854YH6kEJKVvJZ/iQ72YhAyimRSlikr40UuC
   GUULtGDGUh2CZNSIM7iqUzJ+gNw4whpmbDlPC+AKSYzg8RBM2eMtNb/Ta
   M+iOYu2mqo6MUTgjk6Lj9bwEXQ1Wmf7X5Qn4wI2v9BUqkJaUJmAR8RQIG
   w==;
X-CSE-ConnectionGUID: 8aJBNwbkQCip5g2FkJTVpg==
X-CSE-MsgGUID: aT4XRg1wRAinuT93TtIgkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6815811"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6815811"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:57:44 -0800
X-CSE-ConnectionGUID: MniqUVEnQ8eSUO42urwlIg==
X-CSE-MsgGUID: PBU7AkMMTnCSXhhStujT6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18931285"
Received: from soc-5cg2134p5m.clients.intel.com (HELO [10.238.3.131]) ([10.238.3.131])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:57:40 -0800
Message-ID: <ec5f9e09-47dd-48f1-9e89-f9953c723d4e@linux.intel.com>
Date: Mon, 21 Dec 2026 18:57:38 +0800
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: x86: Don't accept ExtINT for protected APICs
To: Ryan Afranji <afranji@google.com>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Isaku Yamahata <isaku.yamahata@intel.com>, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev
References: <20261218235530.2249181-1-afranji@google.com>
Content-Language: en-US
From: Binbin Wu <binbin.wu@linux.intel.com>
In-Reply-To: <20261218235530.2249181-1-afranji@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/2026 7:55 AM, Ryan Afranji wrote:
> Never accept PIC interrupts, i.e. ExtINT, for a vCPU with a protected
> APIC, regardless of how the guest has programmed LVT0.  KVM can't inject
> an ExtINT into a TDX vCPU, currently the only user of protected APICs, as
> KVM can't directly inject events into a TD, e.g. vt_inject_irq() is a nop
> for TDX.
> 
> Because kvm_apic_accept_pic_intr() looks only at LVT0, KVM claims it can
> deliver ExtINT to any TDX vCPU whose guest has configured LVT0 as unmasked
> ExtINT, e.g. as is typical for the BSP.  For such a vCPU, KVM sets
> ready_for_interrupt_injection, exits to userspace with
> KVM_EXIT_IRQ_WINDOW_OPEN if userspace requested an IRQ window, and consumes
> the vector provided via KVM_INTERRUPT.  kvm_check_and_inject_events() then
> calls kvm_queue_interrupt(), which sets vcpu->arch.interrupt.injected, and
> vt_inject_irq(), which silently does nothing.
> 
> Nothing in the TDX code ever clears interrupt.injected, e.g.
> vt_cancel_injection() is a nop for TDX, and so
> kvm_event_needs_reinjection() is true from then on.  As a result, every
> subsequent NMI takes the -EBUSY path in kvm_check_and_inject_events(),
> which requests an immediate exit and trips the WARN_ON_ONCE(run_flags) in
> tdx_vcpu_run(), and the NMI is never injected into the guest.
> 
> Rejecting ExtINT in kvm_apic_accept_pic_intr() covers all of the above as
> every ExtINT decision in KVM funnels through that helper:
> kvm_cpu_has_extint() returns 0 for a PIC interrupt, so KVM never queues an
> ExtINT, and kvm_cpu_accept_dm_intr() returns 0, so KVM never sets
> ready_for_interrupt_injection and never exits with
> KVM_EXIT_IRQ_WINDOW_OPEN.
> 
> Note, KVM_INTERRUPT still succeeds and stashes the vector in
> pending_external_vector, 

Nit:
Should kvm_vcpu_ioctl_interrupt() return an error (e.g. -EINVAL or 
-ENXIO) when guest_apic_protected is set, rather than succeeding once 
and returning -EEXIST on subsequent calls?
As a bug fix, this can be handled separately if needed.

> but the vector is only ever consumed via
> kvm_cpu_get_extint(), which is guarded by kvm_cpu_has_extint(), i.e. the
> vector is never queued for injection and so NMIs are injected normally.
> 
> There is no change in guest-visible behavior, as TDX guests have never
> received ExtINT; vt_inject_irq() has always dropped them.
> 
> To reproduce the bug, have a TDX guest software-enable its local APIC and
> program LVT0 as unmasked ExtINT, then have userspace issue KVM_INTERRUPT,
> KVM_RUN, KVM_NMI, and KVM_RUN on that vCPU.  The second KVM_RUN hits the
> WARN in tdx_vcpu_run(), and the NMI is never delivered to the guest.
> 
> Fixes: 24c12911160e ("KVM: TDX: Implement non-NMI interrupt injection")
> Signed-off-by: Ryan Afranji <afranji@google.com>

Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

