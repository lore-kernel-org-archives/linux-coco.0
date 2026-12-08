Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738164;
	b=CCSx5oEKLkoCw0ISidREAymYxmgxFT+lSp4o8A+dE6gjZpQgZIGCItH2dHqDFgLeYHL3
	 g67Gswl9WntHx5/uaOZ2WXi0ER51LDCskz/QyFwgONHq0NgatX0vUSvOyAqDjEZROi3lB
	 PT6HLEy4fvrkCMBKRu7oXTl6pgo2+15Jhhl91fL6rXhThU7ShjtGZ5ujiJHxkCifVZH7o
	 O6UWKblgxMcQWc1YJVrHdtOAUPExK2VvQGCdXJFHdy9V9qWYSFRiLMQ3qBHeiz07jWI0R
	 FrFHmgW0ts4bZVb6HFasUmWh3B0KWgC6gjlheyNCiXGjqJF3Bc/m5kKjLqZeOM3eQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
	b=QwbvDOig/7sOhOF/yD6R0a4nYreMiYfvQEIq/OHRR8wh7iyJwBBpPSyr1tjn5/p+KHCp
	 SmITLp0KwNJCbBPRqnnMpN+GeIuSZLOOQj/0oC7SJ3EhKEKni48t7j4xfo/BNLYIxBynK
	 yoIALmx5NkKJwMgqN5HBsl+9yUl1Outw9M9AlBxRlf+7DMXp2WeQ01+ih6uu0+LB1Ax+K
	 lLD7MKLwlRvk+8zqDSh1DdOogYAFvzkKip+F23pN1wTfPKXOhK25CoO2d9YALs75s+9cu
	 EWz1rECeSdEzHRua5JAVErFbXyx+u7CHMIkYaa6rfRUdN18ftxz7DSeFUiyzRR0JrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=VEeIY4qT;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43943606A333
	for <linux-coco@lists.linux.dev>; Tue,  8 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43943606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=VEeIY4qT
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso3562615e9.3
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 05:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796738161; x=1797342961; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
        b=VEeIY4qTOFuZtxE9c13X+3RmGgCf1tl9ucxHemjUPtLjpbY4nXLTi12xkl+oAB5rfl
         pAgu/d69s4+HXMS4Vcw92neIH7u3se3hJobgMJEAhM/TR94W6nLqndymOJDrcvvru76V
         XQg04p63ipahQEcMdpu2Y6OslZfNcoswgwCScxAhaEFycryPlsV5Af5E0TaCxb4AqnJx
         +Ih6mVl507kXl8KgvJVTwJfcNk8jsLmYfT58smfsi4bBqgk2bvKF1oIZkhK939aqk8nI
         qC9RnsmVZV32f1kua09PwVJfr5yilRpkXWhPn1D+oM5CEA0XXsPgrZcVIJjFfUT5mTfa
         WfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738161; x=1797342961;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPW6ia6FmAUuVIFpV/59woldxz0OnU7p243HGm/ro+4=;
        b=obENpmR1a66NLv1xBjl7gd5CvpRltxEneVeQzBMm2Fam2FKa2ZiQRRvhe4VYbzJc+g
         Yvls1yn998mmnkRncIhU7ZHWd2xbfj5VE/jx264lIzWUpFSH0fScgj49gI+4pbHk8jcW
         lq1MR8dkRWC19q8FpD0C9+v4APaZEVRemChoUtJjxwa3Q5ufkYPOR9uGdwcEBNBQtKbb
         TNy8adDhZK1ylibNjB4ZpbO36xWRm7uM+L+IwPeLnl5GQlLJboM5ZSyChqgDnIDvCb4Z
         BTQYCvfsjMqdiNHeeQvrsjmFEwWw2vkeDwmY7VGXyT+AIsWG7PZCVB6qzZk2A7LUN66Q
         Ls9A==
X-Gm-Message-State: APuU4Z/3qpG0OqWcyHptThR8NuLOzxPRimRGXyad+q+comTVXdeeQKmg
	xeTW1qiOmDTVzST0edVJpGt6LOgottbFy+SFVFd+5RZqgX5q+818pLutywHQfhfUipI=
X-Gm-Gg: AZFdTZe1WyhkspPmwCbeCNhJmiUqoU8TT1lkgl4q9eGEmj3hwKjXJGyhJBW549ak7DW
	Q9CWuc1TccAjRF5MPfMre0pqkAgIkFnHthmeV4Ip7JEe7ZjMinhaAuZl6uWWkrHD8yPpNsAJ2uD
	h9AUOjr3Hs7z+uzm2AYoxwhy0aOReerSZyZmGkPRIxG/TEcc82LI9ThAELRVB6LsGo88q26QQpI
	m4Vq/3ik7Yo3PhhWzM06HEVuDssiCKIbgyV5YIppioJcg/uSvvO6o9hfqXtZPR2CSpC0MM//VzD
	MvKSEcfKKb0gSJR847VvyKfzLFpHq5UB/gLHjX4k10iMIP/2Q27yY3N7eHEQ+f6qc2rKnJOj74r
	F74O0XV+QfDWY1vexgpODP+LiEjyx087QJ592E2+jkjtSgNvdZjuHoLkiG61D1Y12qaxWN9OZNk
	H7PiqxpbxV4zEvR36FfsO/YpSNi14223Ye2q941Mq5wa9+zaef9eGhobGlemEQhjCAX0Kx0zY7l
	+/0IEwTfTWJVDnsdIoEnfhLkSJABABqkMRnchyuQNOc37A2QU6Sx9yg1pNaBI3fcj5dlpf8Nsok
	jMgjdGRoG/OEuh5Gx2oGCtWN0hCQeUOIRswD5h8=
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bbeb8be3e7mr281764185e9.11.1796738161050;
        Tue, 08 Dec 2026 05:56:01 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2796sm30517325e9.0.2026.12.08.05.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:56:00 -0800 (PST)
Date: Tue, 8 Dec 2026 14:55:55 +0100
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
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <axgK--TrFI3uaL-w@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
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
In-Reply-To: <yq5awlpp1nre.fsf@kernel.org>

Fri, Dec 04, 2026 at 08:57:41AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add provider validation, instance registration and lifecycle management
>> for the attestation family. Each instance is a device of the attestation
>> class, with a node under /dev/attestation/, and embeds its CTLV
>> instance and node.
>>
>> The provider descriptor is one immutable evidence and MR contract; MR
>> state follows in the next patch. The core object can be compile-checked
>> here. CONFIG_ATTESTATION remains unwired until the CTLV handlers land.
>>
>
> [ ... 444 lines skipped ... ] 
>
>> +/**
>> + * attestation_register - Make an allocated device reachable.
>> + * @att: device from attestation_alloc()
>> + *
>> + * Return: 0, or a negative errno with @att still to be put.
>> + */
>> +int attestation_register(struct attestation_dev *att)
>> +{
>> +	int ret;
>> +
>> +	ret = attestation_registry_insert(att);
>> +	if (ret)
>> +		return ret;
>> +	ctlv_publish(&att->ctlv);
>> +	xa_lock(&attestation_instances);
>> +	__xa_set_mark(&attestation_instances, att->index, ATTESTATION_REGISTERED);
>> +	xa_unlock(&attestation_instances);
>> +
>> +	ret = ctlv_device_add(&att->node);
>> +	if (ret)
>> +		goto err_withdraw;
>> +	return 0;
>> +
>> +err_withdraw:
>> +	attestation_withdraw(att);
>> +	ctlv_unpublish(&att->ctlv);
>> +	attestation_registry_remove(att);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(attestation_register, "ATTESTATION");
>>
>
>I ran into this while implementing SPDM attestation. We should keep
>ctlv->registered false until all registration steps, including
>ctlv_device_add(), have succeeded. Enabling callbacks should be the
>final step in attestation_register().

It is the final step already, only not by that flag. A callback runs
for an ioctl, an ioctl needs an open file and a file needs the node.
The node is added by ctlv_device_add(), which is the last thing
attestation_register() does, so no provider callback can run before
everything else succeeded.

The instance is published before the node is added on purpose. The
node can be opened the moment cdev_device_add() returns, and it sends
the uevent, so udev or a tool waiting for the device may open it right
away. An open of an instance that is not published fails with -ENODEV.
With the order swapped, there would be a window where the device is
announced and every open of it fails.

The order also keeps the error path simple. If ctlv_device_add()
fails, what is unpublished is an instance nobody could reach. The
other way around, a failure after the node was added would have to
take back a node userspace may have opened already.

What did you see running too early? If it is a callback that runs
before attestation_register() returned to your driver, that can happen
with either order, as callbacks become possible at the last step
inside it. The driver has to be ready for its callbacks before it
calls attestation_register().

The naming does not help here, I admit: ctlv_publish() sets a flag
called "registered". I'm renaming that for RFCv3.

[..]
