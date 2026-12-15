Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355822;
	b=fXudOylkv5IufOP+3FuH6f3AQ+mQzE5xHWaN+a0GgFBU4PptjVCig1YJp9eZM927NxJw
	 vXl1RAu8+HJcJW3PQ8HhLM5Kd/3odaH8DAiLuHnv5toln8SSmT/ckHexPSBu0Iup2vVAa
	 +xAwZkMebDCiQ4b5vTh1C4W+H6B5gcKNYwTmdALBpz2YFbDbnN4jKsmQFqHWq3hbvSCM0
	 C5ZuQUR8etvA5heo1NXWKz1CJTXdYtKWBDuG2iOXXKPnuLVk24cYR4CU9IBRGWTG/ORL0
	 PSVLzOI7+rNy/8a08Z/w0G+CVYt6EO5Jr1uBg5L//iOw7wT1X/GK/YrJAOJvMHnLg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
	b=KtOuEL495PEJDrnFj9Z5dMVGjwo0DyuSce87j6UvwExpLUbykqB6/mwR3X0Zu7EMNbnd
	 rF+y9nGs1/ONuEd7iH5AY7LrkHQ6WxTfFMfFjk6Xq97meimQ6siTv21VfuO0dCHBCiUFt
	 tckgftXX2ZvoAb01QmRImhOG7XjL8mGUlkrNSaTki59QEHYZViequN5TlLZ7sWKQY/wiL
	 mwOEWBZTvPhKjb6+jqRUgSFw5VrKmU8enl1/vnpCtz0HwYHiMNZFnOk0+Wy07hG8a9PtK
	 PLvy0KuRD17cGRvUeWslrtvF5kKBlkgHvce+v/xUt/vYQxqwAyhd5nfAxUrzQqcMsXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Lj/uO5vC";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68907606A327
	for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 17:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68907606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Lj/uO5vC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so830021f8f.0
        for <linux-coco@lists.linux.dev>; Tue, 15 Dec 2026 09:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797355820; x=1797960620; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
        b=Lj/uO5vC8BbJbIZhkvKGdtMBIa7lnwi0XQTuVVa8ppiFgb8QpCOifPFz5RmEbGS4TX
         lH3Pait1R3eVQ9A64GukCPW5rNcaAl/V6noZcFQ+DhIMshqH2bRCOgjlvJJQ7vVAU1Mf
         fP3A3JMEPruMflk0P/RlU+E/McFsujnVg1sxkn2SVMecj5TfzBWOTewQerAJ1AEGmJ27
         Na2kfhixqIOKMMjTEoH9ZkZz1WhmYMpxDnG+aPz9WDdEXWlVuWNnGshB83wEjXYI0KTT
         rFUJRRqrO32Faj11Yw8VlHsFHVU3Dgb2F6yHMB2b9Bd0oOvo8I5pr6V7DOKMhxxtS4Nn
         hs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355820; x=1797960620;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSl6FzPTEq58lfAf0bucytefPlTDtqdh6yRukqdu4JA=;
        b=MgoCo8bVr0pbfgEZupSHSTBV41luijKoMOC2xD+BfqPUujlLdzK71SCslAY0V+Nx7R
         wiFFMZ/PqxRQrU8SqHOerd96w4W1wkeYPk7Ib9WvOydeYfpErDMx2fTy1eD/K44qWJAb
         Xb+I8eT+039FiHuu+PHWFdGhmn8HnIRKIGf8I82D3tecpvaqVuVDf2di5q0+RX0tuw8l
         HNwK5Rfl3f5uYqIJbT5yYPZqbSMnWVMZpAtwiXF3KDxtZx/EByw6t8Tc6yDH9P1yZ6Pf
         7Xy7AS3PABX7M6VZ/aUBI55jvvGlm3EwZprGgPNyHaJG0wDVV2ib7D5/iPaCrR/xLGrL
         lgjQ==
X-Forwarded-Encrypted: i=1; AL+hErHkglu23gQnTXGbrfD+tzWukFgBMNgD2tsfmY7zgVs7F2z4VwnFctzMcnOQxXLH3465sJeJZaCxrwFj@lists.linux.dev
X-Gm-Message-State: AB4q+uHstM/0D8QJOuIV5KKZZMjykj3Rh+zdrDldFbL4L+py6Qj7TSgR
	dAC1gDfZr6s8h6rgrd8nybRhA6ZPOd4+eWK9wpWDnj3qusKR6toMtxmE9C63vzQCFmj6mfUSRHg
	fcL3FQQU=
X-Gm-Gg: AZFdTZcmYN0SE1FobT/egRzdrLu+jiEhuaVr+IQ+8fFjNkc8uOdF1bp2/vkAmiMflyF
	0SfpILlOuFIXupXv19yhRoCGVJWERe8kstb9uQSGPjUIZuVuOoUdlTblcf8JkgW9BX/aiNOyNyP
	b6nqy9zqXuO1LkSu5LeNuq+Evby2I9KI34X56w8ej7qUtN1oQ8p+IqhMUlpnXml8HtrWn05soKW
	lVH/FPs0yc4KJyyd81aqy3rcCBQ4rZbhuSbOTO2uJGp4plVc/TABz6yi+6TTqqQqHggwddkgbt1
	U8m1FX2iKDHY2MzJ1yKwVj5718wirK1mUvAwWmniuUEuxDDfVG8gPqDuoysEoReKw5EWpOSD9mk
	GYFZPkGy5+bqwteKtbPVw9+55pob85TFyRmkoV8A+H8RGMyzhQSn/YKx+AAaz7vMCJsM3hvF50M
	XSkIIaSItLsTofgxtVbEUvYPj++a8E2GHgOEsNuHva23vHqM5QUibX+V95hRfEzLAzQSCK1howy
	OH/RtPteTlk8/+61bYqKIN0gKm6Wl8LXRmDNz4dDoTGl0hTFxsUHNnimxdNurIHorBhoerTImV3
	/HEMaYhD5vzjtN/i9qKkF/o8PReG2NOJ0jcv4AGk1Gpaq4AQv9vE9HVnVm4zfphYeLhgilvnqMU
	0UX2LBV2ruJIYMr3OT9BL
X-Received: by 2002:a05:6000:2908:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4e55a6e4bb5mr18810591f8f.33.1797355819685;
        Tue, 15 Dec 2026 09:30:19 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4888615f8f.16.2026.12.15.09.30.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:30:19 -0800 (PST)
Message-ID: <77408748-ac8d-4d18-8a51-a394eac53d62@suse.com>
Date: Tue, 15 Dec 2026 19:30:17 +0200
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
Subject: Re: [PATCH v3 6/8] KVM: TDX: Document KVM_TDX_GET_QUOTE
To: Peter Fang <peter.fang@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-7-peter.fang@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261204182022.324230-7-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 4.12.26 г. 20:18 ч., Peter Fang wrote:
> Document the KVM_TDX_GET_QUOTE command, which lets userspace request
> DICE-based Quotes from the TDX module, without using a Quoting Enclave
> on the host.
> 
> Signed-off-by: Peter Fang <peter.fang@intel.com>
> ---
> v3:
>   - New patch based on the redesigned Quote generation path.
> ---
>   Documentation/virt/kvm/api.rst           | 21 ++++++-----
>   Documentation/virt/kvm/x86/intel-tdx.rst | 47 +++++++++++++++++++++++-
>   2 files changed, 58 insertions(+), 10 deletions(-)
> 
> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
> index e95c9cda085d9..f6418e91aa3e4 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -7561,15 +7561,18 @@ inputs and outputs of the TDVMCALL.  Currently the following values of
>   ``nr`` are defined:
>   
>    * ``TDVMCALL_GET_QUOTE``: the guest has requested to generate a TD-Quote
> -   signed by a service hosting TD-Quoting Enclave operating on the host.
> -   Parameters and return value are in the ``get_quote`` field of the union.
> -   The ``gpa`` field and ``size`` specify the guest physical address
> -   (without the shared bit set) and the size of a shared-memory buffer, in
> -   which the TDX guest passes a TD Report.  The ``ret`` field represents
> -   the return value of the GetQuote request.  When the request has been
> -   queued successfully, the TDX guest can poll the status field in the
> -   shared-memory area to check whether the Quote generation is completed or
> -   not. When completed, the generated Quote is returned via the same buffer.
> +   from a TD Report, signed by a certified attestation key.  Userspace can
> +   get it from a TD-Quoting Enclave on the host.  Or, if the TDX module
> +   supports quoting, the ``KVM_TDX_GET_QUOTE`` command can generate a
> +   DICE-based Quote.  Parameters and return value are in the ``get_quote``
> +   field of the union.  The ``gpa`` field and ``size`` specify the guest
> +   physical address (without the shared bit set) and the size of a
> +   shared-memory buffer, in which the TDX guest passes a TD Report.  The
> +   ``ret`` field represents the return value of the GetQuote request.  When
> +   the request has been queued successfully, the TDX guest can poll the
> +   status field in the shared-memory area to check whether the Quote
> +   generation is completed or not.  When completed, the generated Quote is
> +   returned via the same buffer.
>   
>    * ``TDVMCALL_GET_TD_VM_CALL_INFO``: the guest has requested the support
>      status of TDVMCALLs.  The output values for the given leaf should be
> diff --git a/Documentation/virt/kvm/x86/intel-tdx.rst b/Documentation/virt/kvm/x86/intel-tdx.rst
> index d8d9409120e61..1bd95f6df49d6 100644
> --- a/Documentation/virt/kvm/x86/intel-tdx.rst
> +++ b/Documentation/virt/kvm/x86/intel-tdx.rst
> @@ -38,6 +38,7 @@ ioctl with TDX specific sub-ioctl() commands.
>             KVM_TDX_INIT_MEM_REGION,
>             KVM_TDX_FINALIZE_VM,
>             KVM_TDX_GET_CPUID,
> +          KVM_TDX_GET_QUOTE,
>   
>             KVM_TDX_CMD_NR_MAX,
>     };
> @@ -92,7 +93,12 @@ to be configured to the TDX guest.
>           __u64 kernel_tdvmcallinfo_1_r12;
>           __u64 user_tdvmcallinfo_1_r12;
>   
> -        __u64 reserved[250];
> +        /* Maximum size of a Quote for KVM_TDX_GET_QUOTE, or 0 if quoting isn't
> +         * available
> +         */
> +        __u64 quote_max_size;
> +
> +        __u64 reserved[249];
>   
>           /* Configurable CPUID bits for userspace */
>           struct kvm_cpuid2 cpuid;
> @@ -197,6 +203,45 @@ Complete measurement of the initial TD contents and mark it ready to run.
>   - hw_error: must be 0
>   
>   
> +KVM_TDX_GET_QUOTE
> +-----------------
> +:Type: vm ioctl
> +:Returns: 0 on success, <0 on error
> +
> +Generate a DICE-based Quote from a TD Report.  @report_uaddr points to the
> +TD Report, and @report_size is its size.  @quote_buf_uaddr points to the
> +buffer for the Quote, and @quote_buf_size is its size.  On success, KVM
> +writes the Quote to the buffer, and the size of the Quote to @quote_size.
> +This needs to be called after KVM_TDX_FINALIZE_VM succeeds.
> +
> +@report_uaddr and @quote_buf_uaddr must be page-aligned, and @report_size
> +must not exceed the size of a page.  @quote_buf_size must be at least the
> +quote_max_size reported by KVM_TDX_CAPABILITIES.

Instead of having this "wall of text" why not create a 1 sentence 
documentation per line :

@report_uaddr - pointer to TD report. Must be Page Aligned
@report_size - size of report. >= quote_max_size as reported by 
KVM_TDX_CAPABILITIES
@quote_buf_uaddr - quote buffer. Must be Page Aligned

> +
> +When TDs are oversubscribed, i.e. when there are more TDs than logical
> +CPUs, KVM returns -EBUSY if there are as many Quote requests in progress
> +as logical CPUs, and userspace can retry later.  KVM never returns -EBUSY
> +when TDs aren't oversubscribed.
> +
> +- id: KVM_TDX_GET_QUOTE
> +- flags: must be 0
> +- data: pointer to struct kvm_tdx_get_quote (in/out)
> +- hw_error: must be 0 (out)
> +
> +::
> +
> +  struct kvm_tdx_get_quote {
> +          __u64 report_uaddr;
> +          __u64 report_size;
> +
> +          __u64 quote_buf_uaddr;
> +          __u64 quote_buf_size;
> +          __u64 quote_size;
> +
> +          __u64 reserved[27];
> +  };
> +
> +
>   KVM_TDX_GET_CPUID
>   -----------------
>   :Type: vcpu ioctl

