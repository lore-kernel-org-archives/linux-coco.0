Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994849;
	b=GuAHpeLkTltb5t+kxckswlJmoQxcOVBOMZECtHF2lZqPQpglDuBxlE8+ug+dBoOael4y
	 Wq6k7Xz+IdnBcDL6ql9bZctKSI4+wGYLyldn4pj+W4HRF2mTUNHXSPTqWy1dIKCRPY3Pt
	 Eta9WEhl8hqUIFlbw08XuH4Ukcz4dxcSPE1rCpmTFo1698TckgvZsB5c9+7Kpg9KNyo2X
	 Lqd8Q/Obf7PNA5qweI3t7EtmbD7Mtw9iBpFG7Z3e8SKgI3blht9OeAYlLqpWDXEvjTwIx
	 2mZ8Svo0SYOGA5KTJ2Mm1wE+WdOOk0eyk2eEuSBd5MKaQKwnJ1oSNJdREmYE1CATWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dcAMMDrmFXP4w8qYh44UnV+K9o42nmGuJSETmSgHs/w=;
	b=ob1MjOUhTt/Gh9RpP84BFTLV8iUx6105W5Yia01+p6xKV6y2itS9tAq9nZTw5wI8JZbH
	 mnyqWO9pJeaC42Ob/NFn8zsknjEuoOI4nOMToC/aiFpvR1UL9Y3dO8QiXB7bsg6EVwe2/
	 3emKYkCNX210D60hKd3ZRCgOTS8vgubEUVLP0yZzVGJXYA2ef6IOoJqzUdbPYHBKR+TTd
	 9l5ak6FB5HwmphvacxvcxBcBkLzKig6z9gSfUK7WfNcEL7IcA/ZIOdq+ljxFWzyrpIYkB
	 47G/M/wpGUtf0lMTnA+oGmI1kEwJaPgqNyRgswlqtBtGMToJIyEMaXFNM+qyiRAktgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0NSpRcU;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85906606A31A
	for <linux-coco@lists.linux.dev>; Fri, 11 Dec 2026 13:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85906606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0NSpRcU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796994848; x=1828530848;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dcAMMDrmFXP4w8qYh44UnV+K9o42nmGuJSETmSgHs/w=;
  b=f0NSpRcUq+7sXzApqRyxOcpJNNKYn0+QoESh8c2q5mbaX3Cego6xBWuW
   d6SG7WEFU+QZ9a4DLBUmiMUMG0REBsMdesoNRMBqsqtT7aoa23hPT3kRB
   3/PtRZb8Z+HVnoFrI8C3v7rov8EFb7pqSYDq+OjP6kNUOpBCYYQgCLMZo
   ow7G8/klqwHpmRZq3WsX5JNKG8vDrX8N2nm6pomhgRvBSaCEW7SjUE5EB
   ojxExyZhQXJSM7bhL9/pTDZ6uADuES13iZzaYslAiror94rTB9xidRvwt
   VB1A1QRXkKspQB29wG/XhJ3KWQnegS00L7nyqng25I13DHAMztK/Z9Jo6
   A==;
X-CSE-ConnectionGUID: 54ZFTkqDTrav2ejKd1bciA==
X-CSE-MsgGUID: SrDUPORjToWJTKdC+Q2ZQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6030633"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6030633"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:13:57 -0800
X-CSE-ConnectionGUID: nfvkCNEjQ2y1JcxU9g8scA==
X-CSE-MsgGUID: llf5RWzwTLWdCR5Ly97M0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16270233"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa006.fm.intel.com with ESMTP; 11 Dec 2026 05:13:53 -0800
Date: Fri, 11 Dec 2026 21:01:41 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Yao, Jiewen" <jiewen.yao@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"Xu, Yilun" <yilun.xu@intel.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"jgg@nvidia.com" <jgg@nvidia.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [RFC] CoCo: Use MMIO-based protocols (instead of vmcalls) for
 guest-host talk
Message-ID: <axv0NUofjLHxR8Bj@yilunxu-OptiPlex-7050>
References: <axJscptf4J1BxIF7@yilunxu-OptiPlex-7050>
 <9bcbfbf77489cfc06976decf7abf8d12f592ae57.camel@intel.com>
 <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835CF246F3958A6B5AE7A1E8C532@CO1PR11MB4835.namprd11.prod.outlook.com>

On Fri, Dec 11, 2026 at 02:33:33AM +0000, Tian, Kevin wrote:
> > From: Edgecombe, Rick P <rick.p.edgecombe@intel.com>
> > Sent: Thursday, December 10, 2026 1:46 AM
> > 
> > On Fri, 2026-12-04 at 15:32 +0800, Xu Yilun wrote:
> > > Hi all,
> > >
> > > This is to discuss the use of MMIO-based protocols for generic guest-host
> > > communication, e.g., getting a TSM report, delivering TDISP requests...
> > >
> > > Note this is not formal proposals that have been agreed internally, just
> > > to start the conversation and gather feedback.
> > 
> > We briefly discussed this thread at PUCK. I suggested that we investigated
> > this
> > and I was surprised but didn't see an advantage. Sean said he was "resigned".
> > So
> > I think we can close this if we all agree on this thread.
> > 
> > But one lingering doubt I have is, should we expect the SNP exits to be like we
> > expect? If there is going to be some SNP userspace exit already we can share,
> > changing to MMIO may be worse. And given that it is mostly GPA based
> > already
> > there is not much left to tweak. But I wonder if we could get some idea from
> > the
> > SNP folks what they expect.
> > 
> > What do you all think?
> 
> [1] says SNP defines two exit reasons in current implementation:
> 
> "
> 1) TDI operation: the host executes on the guest behalf:
> - TDI bind/unbind to/from the SNP VM in the PSP;
> - TDI start/stop which translates to TDISP interface start/stop.
> 
> 2) TIO guest request for an encrypted communication channel between
> the SNP VM and the PSP, it follows the existing Extended Guest Request
> pattern to read device evidence:
> - get TDI status;
> - validate MMIO ranges (a variant of the PVALIDATE instruction for
>   MMIO RMPs);
> - configure sDTE (a secure IOMMU descriptor).
> "
> 
> I'm not sure why the two have to been separated. 1) has exact same match
> to TDX as it's all about the tdisp state machine. some of 2) e.g. get TDI status
> is general too.
> 
> Not sure whether any specific trick in 2) prevents it from sharing with TDX
> (plus some vendor extended ops)
> 
> [1] https://lore.kernel.org/all/20260916115159.1938195-15-aik@amd.com/

Previously there are already SVM_VMGEXIT_GUEST_REQUEST &
SVM_VMGEXIT_EXT_GUEST_REQUEST, but most of the commands of these kinds
are directly passed to firmware driver, no generic GUEST_REQUEST KVM
exit ABI.

Only the tsm report request (SNP_MSG_REPORT_REQ) has a dedicated exit
ABI:

  /* KVM_EXIT_SNP_REQ_CERTS */
  struct kvm_exit_snp_req_certs {
	__u64 gpa;
	__u64 npages;
	__u64 ret;
  };

[2] shows SNP TIO is trying to add a new ABI to shuttle vmgexit to
userspace. Note this is not on recent public mail list yet, may not be
the finally intent.

TIO_OP_BIND/UNBIND/RUN/STOP implements the TDISP state transition,
TIO_REQ_XXX_/CERTS/MEAS/REPORT implements the evidence collection.
These are the common needs for Trusted I/O.

TDISP state transition ABIs have no shared data pages to exchange.
Evidence collection has data pages.

I think if we want a unified passthrough mechanism same as MMIO, we
should not have so many exit reasons/op_code/types/flags. We should
embed all these bifurcations in data pages.


struct kvm_user_vmgexit {
#define KVM_USER_VMGEXIT_TIO_REQ	4
#define KVM_USER_VMGEXIT_TIO_OP	5
	__u32 type; /* KVM_USER_VMGEXIT_* type */
	union {
		struct {
			__u32 guest_rid;	/* in */
			__u16 ret;		/* out */
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_STATE	BIT(0)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_CERTS	BIT(1)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_MEAS	BIT(2)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_PARAM_REPORT	BIT(3)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_VALIDATE	BIT(4)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_MMIO_CONFIG	BIT(5)
#define KVM_USER_VMGEXIT_TIO_REQ_FLAG_SDTE_VALIDATE	BIT(6)
			__u8  flags;		/* in */
			__u8  tdi_status;	/* out */
			__u64 data_gpa;		/* in */
			__u64 data_npages;	/* in/out */
			__u64 req_spa;		/* in */
			__u64 rsp_spa;		/* in */
			__u64 gpa;		/* MMIO or vTOM */
			__s32 fw_err;		/* out */
		} tio_req;

#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_BIND	0
#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_UNBIND	1
#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_RUN	2
#define KVM_USER_SVM_VMGEXIT_SEV_TIO_OP_STOP	3
		struct {
			__u32 guest_rid;	/* in */
			__u8 op;		/* in: SEV_TIO_OP_ */
			__u8 reserved[3];
			__s32 fw_err;		/* out */
			__s32 reserved2;
			__u64 fw_tdi_id;	/* out */
		} tio_op;
	};
} __packed;

[2] https://github.com/AMDESE/linux-kvm/commit/07fb82367304fdfa438171aa18fc33bcc1d04d1b

