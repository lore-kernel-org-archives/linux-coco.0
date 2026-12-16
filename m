Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415266;
	b=umpcHNB4S5d+ZdUtHXtyU/RGuB5uW2pdP8Ne4ae5bOaFrjRr7nrw8UeHz7B8QIzoHJ5k
	 2gEzJIhKBWKYhZd5bwp4bTYICM9wCBFoeM2xb+hAvSTwatzj+H0L1BkXIMNAlP68pqveG
	 GUcQbITalEUHfdnKgKau8vvdx1/59PskhRt/QSHwtyxt64hDXAIMb72Kk8fNiLyJlbYe1
	 lRCRh2ToMyRf7EwEaxwOumlvtHWH8pfR0fkRI98p6HYZ/qWAvNCRv/Xwj5hXXo8HiuEyE
	 cfgqSRA5rvNUUyuVesS5ar3k3EeKDjGpDuB2IrlaUuAOJR+yKUySOodrEvHpfh5v2Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415266;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HRV0QUxNm+qo3aCmS3Ol89rru6YjtWx43gzl+RxOPwI=;
	b=CklxOhOCr50/Zb16zNqAt9QI+LdquA5YOOMQrhvcTNGp/x9arcmL/aySnyouRJlQFdpc
	 IGJDu0JCWXA46+FLj1c4uEGurn2rGvHr5ySAS5EfQHWVfOrgOLB3am138Xj9zjMaBj9o7
	 60cuSFyhe1JiFOC51Y1av0bwWnJ0HuS0b7lew9eLiFFmRBbLlmbdccsAFFG+/KE20pWzy
	 ble0BgYSeJ3hwTced7Ch+vwxb2zDHADD+POQtVAD5abyyF+JACrvWhAyo3cHPv7+rKabC
	 R6k7zg6SMUtKotlwf0+ecTstFMNrYiiYTS1Bh2+c/wbr6KJ0vZBoX4tZuiBvsM2DNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TsBmejTa;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC479606A320
	for <linux-coco@lists.linux.dev>; Wed, 16 Dec 2026 10:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC479606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TsBmejTa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797415265; x=1828951265;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/c0i4wozRpLwOsFWRh1S/trT0sGSPd0vUk7yBC5iT9I=;
  b=TsBmejTa88dr5kzWe1PJJ7Ikkiv9xYlXKZp6BN45soX3F2ZDxBZLRgzd
   +/OG7YFnc2JI+t78MZ2VaGGAuJStOi3KNcTPZTMq6/ohk6PTiBjE9wYQp
   nPS9UnOya7yn1kzLik5PHJMkuXDgctqLbA1l5TNlMKKae6s6/AnNgP/F1
   IaBO0q0wHOH/gSQq1laRPdAPtBaKmLVVseZnKeziR3ADxc+0yX2ImsBn6
   hOyI48pgq7swed0XlDaQ2OumM/yD+dYbU4DyT4zuNOE1WlnxWZ6Fg7On2
   5Llh4GG8WZampXBN/31Ec2Bi94lU5gpdcbf1v7Jx9o1nTFSErZOTKkzMZ
   w==;
X-CSE-ConnectionGUID: splTVSVITxqoBpTB4ZUpog==
X-CSE-MsgGUID: wxRyMZIRTRK9iEu7SydTSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1258456"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="1258456"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:01:04 -0800
X-CSE-ConnectionGUID: bjPscvvuTj2A7LkEMFwXDA==
X-CSE-MsgGUID: rFII4GVIRZeDA5IjloTU0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17203283"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 02:01:00 -0800
Date: Wed, 16 Dec 2026 17:48:08 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Binbin Wu <binbin.wu@linux.intel.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, chao.gao@intel.com,
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com,
	kevin.tian@intel.com
Subject: Re: [RFC PATCH 1/3] x86/tdx: Make __tdcall() pass and return all
 registers
Message-ID: <ayJeWJZsz90GnjFQ@yilunxu-OptiPlex-7050>
References: <20261216085857.342240-1-xiaoyao.li@intel.com>
 <20261216085857.342240-2-xiaoyao.li@intel.com>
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
In-Reply-To: <20261216085857.342240-2-xiaoyao.li@intel.com>

On Wed, Dec 16, 2026 at 08:58:55AM +0000, Xiaoyao Li wrote:
> There are three TDCALL wrappers, __tdcall(), __tdcall_ret() and
> __tdcall_saved_ret(), which only differ in which registers in 'struct
> tdx_module_args' they pass to and copy back from the TDX module.
> __tdcall_saved_ret() is a superset of the other two.  Having three
> variants forces every call site to pick the right one, which is of
> little value: the full variant only adds a few dozen instructions to
> save, load, store and clear registers, which is small compared to the
> cost of the TDCALL instruction itself and the work the TDX module
> performs for each TDCALL.
> 
> As the first step of consolidating the TDCALL wrappers, make __tdcall()
> behave like __tdcall_saved_ret(), i.e. use all registers in 'struct
> tdx_module_args' as both input and output.
> 
> This doesn't change anything for the existing __tdcall() users
> (TDG.MEM.PAGE.ACCEPT, TDG.VM.WR, TDG.MR.REPORT and TDG.MR.RTMR.EXTEND):
> 
>  - All of them use an on-stack 'struct tdx_module_args' that is
>    zero-initialized, so the additional input registers (R12-R15, RBX,
>    RDI and RSI) are passed as zero.  The TDX module doesn't consume
>    them for those leafs anyway.
> 
>  - None of them look at 'struct tdx_module_args' after the TDCALL,
>    only at the return value in RAX.  Copying the output registers back
>    to the structure is thus invisible to them.
> 
>  - __tdcall() stays in .noinstr.text, and the full variant preserves
>    callee-saved registers as mandated by the x86_64 ABI, so the C
>    calling convention is unchanged.

Not sure if this C convention part is necessary. We are making
__tdcall() identical to __tdcall_saved_ret(), that can't break C
convention unless __tdcall_saved_ret() itself breaks C convention.

> 
> Signed-off-by: Xiaoyao Li <xiaoyao.li@intel.com>
> ---
>  arch/x86/coco/tdx/tdcall.S | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/x86/coco/tdx/tdcall.S b/arch/x86/coco/tdx/tdcall.S
> index 52d9786da308..ecf8917a3445 100644
> --- a/arch/x86/coco/tdx/tdcall.S
> +++ b/arch/x86/coco/tdx/tdcall.S
> @@ -11,19 +11,20 @@
>  
>  /*
>   * __tdcall()  - Used by TDX guests to request services from the TDX
> - * module (does not include VMM services) using TDCALL instruction.
> + * module (does not include VMM services) using TDCALL instruction, with
> + * saving output registers to the 'struct tdx_module_args' used as input.
>   *
>   * __tdcall() function ABI:
>   *
>   * @fn   (RDI)	- TDCALL Leaf ID, moved to RAX
> - * @args (RSI)	- struct tdx_module_args for input
> + * @args (RSI)	- struct tdx_module_args for input and output
>   *
> - * Only RCX/RDX/R8-R11 are used as input registers.
> + * All registers in @args are used as input/output registers.
>   *
>   * Return status of TDCALL via RAX.
>   */
>  SYM_FUNC_START(__tdcall)
> -	TDX_MODULE_CALL host=0
> +	TDX_MODULE_CALL host=0 ret=1 saved=1

The ret/saved parameters are no longer useful to guest side calls.
Do we want to mention that host side calls are not changed so they are
kept?

>  SYM_FUNC_END(__tdcall)
>  
>  /*
> -- 
> 2.53.0
> 
