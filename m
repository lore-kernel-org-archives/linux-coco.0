Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=vLFg+BHDxZiSY/P2gWu6C5YFBqfz9VSIHB6f0dJW4gadCNS7ds1rYPFAjw6wDQe8hSMx
	 YrO0UhRsDEdC5yq5o5gCTfuyyXMikx5nCkWoQBrgJwPp6TzCMw+cb+4qxppHTHV2cwYV5
	 15ScuE2XLdoitPXh0SWLg5TCRyYhsah1+jWzmbIyAvmn2BCGcTZh6hdOASyXHxOZnFJfp
	 ZSDtHgn4edi9MUTx/fBe+kF9dUvkd6JmVUl+DQcCtYAYii4mug1ptvWbCvMJIVpW7sMO8
	 iSo9/uHMEXnCio379/aEiQA77bWExhTmgfiCjpzM9A156dqgLN4uAVcuJU8QAMqFpAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
	b=3Lryjq6UV3EVpBg5R+sy+UQhJ9Z9eUoGJ1r+ROMibgEc/b8altztuQqrKh4RwoXnQ8y3
	 ivCUoOEmo8d61qXKcwDyjoW2LJ9F5DSFKQc/SCORJevcdHN0WfE9zkvbASGzCMHwWLyDf
	 ylQTl02DtJOsuZTS/h/tCX3pkgDwRGyLPW+Tw64FnUaQJQnNABnogfA6rA/B9ziQyzE1W
	 BezhmycnZThQltyVvKEUHrcwpdfUQ1PBTgMj9cyNCKBsuNgwlkZyMSCkujHDpVzsond64
	 oYq4Y2w+MKTjvfeZSSuLFo+pVwAFJop5EYYpBcpFVK8LD6SSjZUoPx7JT29sszYJyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mgB+7g0U;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E75606A31D
	for <linux-coco@lists.linux.dev>; Sat, 12 Dec 2026 13:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=mgB+7g0U
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2398457e87.1
        for <linux-coco@lists.linux.dev>; Sat, 12 Dec 2026 05:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081159; x=1797685959; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=mgB+7g0U6iyuShjc9epWgSJEFDt6ikCGyVk5C9a+v8j0z+ecqmQh+KeFI/DaXMIK/K
         PB0rcnsVvstjH+XkAmM8gfixQTxHMhhUQSZLz4ZHkWHRttC7J9f55QdPFR8g9JCmZrTi
         9UVEqAikRDbkGxkhoxOthN5EdEY6SnId6LloXrgUnRVvUrwVavhetxS1G0VqRaU9hgLb
         musL/J79gkz+0hQnpF2iyus0qhiDAvf/302HHGOdpPEl/LCOC6uT05cek9PBJwcOEPTP
         ekZs1P03iM2vWdYlziVVDs+ScPpk6p5VhiIXqhLnOsXh6zbp3eYUW9onohaHSa9+YwM/
         4N7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081159; x=1797685959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=bEtL5o0ttf5ODtM2TQOnJC6xBtMOLsHYUrSi+IZurTxiV1QyUg0zSX6v3CBsQHSfY4
         U5/39L/ry4UENwvoSLo7Ba0/AZzNeRWaFiZl4XfZQFpl5vfEPDoWPbC7lR5HptIRdSqD
         oeoIrhofAk8w/ypLAzoc4AbWWnWtWMXS3RXc1XwgFgyvdrLMGC5ie5tgWeuxX7sRgubW
         rG/d6iwnXdp9rcRoZewTy7+GL+GPb8SR/SHysPyI8CTbOy6o1uH1Z57O7U4kSQe71/qJ
         43oQy4ku7mpNdbENSUXVp1H7lf0B6yeJeZdNIhHtwiY3GZl7iwZ2YdTh1dax0C8MbE+E
         ey9Q==
X-Gm-Message-State: AB4q+uH9We61IOhEmNJjkfqOz7BGINbwaB4DN8iR96gnb+wgBWYnTvFn
	+ir6NAVcoTizK0r9mBJ+6lolQHODjRU/wzqRtFWy8Hj6oUnKBjsdbw5vfmBy8jjfiYk=
X-Gm-Gg: AZFdTZdMDdMYxNn5UOC4rvWFqiFWThLhyVvM2G9Anru6Mu0yNIoP/1WlW/CN7K5PDUH
	sBamFaBu/1u/B6uRiiVPpT26NjYtEfdxMCiGcpyAmZ0lSxJviJ6oszxBTb9fwVdAJNWkmXtZGE8
	hLvbCNZ1A1apWUBc9pX7DSzn7T6vVOWTyWKze9RDoZbGkDSO7nB3lQSq11SubNpGycWUBUkPYUW
	CxF1RkKTU76skcWk/S9zVUFqE5nD2t1yjWruhaZ0wBqRuu0/lhfJYFPb7JIagR9tJ0yGKvaNZVv
	kcPzg9Lqlle4TPsYakTt1wY+r1YCvEJ6SP3B1qNhBjh17ThiB3kcWCqBxXeRSbO02EgDPGeVlz3
	PlUgsFkeZy4DBkVvGkEs0O6tAAZxAtFY7KbFHlxbGbgxWb5WlKOjK2pin30C2QiJyKpZvYvYEyL
	lLKN9zxCaBB50eCW+nkp5q/bmsvna01/sJmtI8An6pkNWHoFeIt43+wQ9ikWlk3P/ZoSe6ORXKR
	lqSm9BN/MHq9iuS8fomnneXaZk1FMFlCK7eShQUAHmHTtHfNs5JUrEB9+2U+j7fv6TF+HKv9QmP
	1KKx5JOOCksMTijCmKNfSQZKNBj+b0FR6rVoLWXfUBMqK8zKR6SPS4Rq/PQ=
X-Received: by 2002:a05:6512:2c90:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c51897fae4mr254251e87.56.1797081159190;
        Sat, 12 Dec 2026 05:12:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fc1sm85925e87.22.2026.12.12.05.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:12:38 -0800 (PST)
Date: Sat, 12 Dec 2026 14:12:34 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1HvTr0trz-nl5X@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>

[..]

>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?

[..]

>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

I checked this a bit more, the posted series only has the reply side.
The request side is in the branch the cover letter links, in a patch
that comes after both series:

  ctlv: Add request-side extension reads
  https://github.com/jpirko/linux_mlxsw/commit/73fc6f5754fbac15a5f782da5798ddbc5dfbdd5a

It adds ctlv_ext_read(). The family that declares the point passes it
the record it selected from the request, and each family that fills
the point gets a generated _read() callback, next to _fill(), with the
cursor rebound to its own fields. That is the schema selection you ask
for.

The test family in that branch has both ends. ctlv-test declares the
point, and in drivers/ctlv/tests/ctlv_test.c does:

    ctlv_test_echo_values_extension_get(&extension, request);
    ctlv_ext_read(ctx, &extension);

ctlv-test-child fills it, and reads its field in
ctlv_test_child_extension_point_read() in ctlv_test_child.c:

    if (!ctlv_test_child_extension_point_extra_present(record))
        return;
    [..] ctlv_test_child_extension_point_extra_get(record) [..]

So for you, evidence-get calls ctlv_ext_read() on the parameters
record, and the SPDM family reads device-session-id and slot in its
evidence-parameters _read() callback.

Both callbacks are generated for every point a family fills, so the
one a point does not need is an empty function, as the TDX family's
_read() is in that branch.
