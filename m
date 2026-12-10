Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918003;
	b=JOWiVtxCiUiXHuu+sBAsI4EMFxCAM0qFX+2+dInNy0oVDj9m9SznphzV5wtMuYp6AtnJ
	 GX5uwrY0oXZVQ60nHF5v9SKJYQe0ZksvrE6ppBdhlYh5VACKgCasL076vFHHO0exSfgkU
	 A6/l1Bc0uzv2ubh7AjMgZ0znCoxgnIwymQm14oBMQ+CvZLHsVGxx/Mv895/eewgbJfvHW
	 7ctRJJ033zTWI6pZ9pls/flw4JsVwLmUnx/25kA9/4KD+Pwv0ZbwzpkfOYQySt7d8ES4G
	 TZkoDJaBoMgpkZ7EolDjcJp3DSwA53IUezvYnEREHMgIUxI4ZA9ACWx5AsE1rYlvGbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
	b=F4Q3UPuEchWS1ZB5dI9qbdldeDnoF+5pFxLxuo6ki8NiyJ7QRR3DFGYrDKBrzpjc7afV
	 I0YFrcFrFZ3OerNMH/2ZVeb44k/qnM5MSDQSCyOuphuR4CrZRnBoXURCbdp3SzseI4XSo
	 f1jPqozhta3NuAik6j3oDQQUL9p/wvGSeWfhC7kdmi/5d93eP2F6cfrzB9sIlb1Hp44nJ
	 g5CnFhWUP+BaGLA/VTwFcmovrPhrWh/WtxkyVSBUOPqCo4fEUT0Lad+EYH4zDido09CZ1
	 obbh1L3lVPxUN4WHk2XyKBt3xDyvh/lDLqVtkGFr6zkGm20mO9Q3MH3emOfnFJC7ohA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMSQHVUz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C850606A331
	for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 15:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C850606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMSQHVUz
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92110499585so19245076d6.0
        for <linux-coco@lists.linux.dev>; Thu, 10 Dec 2026 07:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918002; cv=none;
        d=google.com; s=arc-20260327;
        b=k/nFS4PEFMCTGLbXFDJjtfpbxpdEYHbggYKQtxkGKjIy4tUB9LOQR6III8WED8klws
         S27HPunYPvCNQJHa+Iu/9PwuSNa29oCmQCdu0gSBZPYivHI2VJhsgleAAarVps4pWW8T
         K8vpjajJZx8VDpxnwK4Z50zlmASTlkoyxT/cyiBPzT2NHYprOvidp61kTKQaLRjNp7Je
         tNOC+yZma3SFRSuch1Or4+42ymbEHOE7qtx9W33kEYgGZdQqjCq85/YAbFudFhckfjwK
         fsgdUA0FsTtL9k9MlA15hGaRcqSpiOxEgPkL8VdNORPbuNpdYOtMV89wlYMUDea6Ab0d
         j7Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        fh=qv7qhe3N7dSpaIWU4lHoCAMdgDLTt3FpZsmvuk2osqI=;
        b=RlgTUjwXT/K1gWwJmIcpTZy72vodwBL7onu7UR1eunrO2ZyCnDsNzobCNDa1sv4HkX
         76E6BQH4zh9eM6/msYY0Noz9fAT+2090hhWp5vQVxgGbwTGEZXWzkpQVkFbD2rwR7ntE
         EKGusO1ehzWvJX/Cm2qdc0IAYF0MK7hyaFrGVKRY410hmnJ+9xDr8J5IbF0X7Gr5bS69
         MM1oYqQfn/cuwBR0fqENSfomYTLs32TXN8lBEM4gRYWnw2vUpHxD9gsHOJm2qA0pkPzL
         fDoB/0q8yrm82c+3DET17LGsADxhFy7/V8xLfIEC//bRyM6i1BQNnylA9RpUG+o5Cqwn
         pZ3Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918002; x=1797522802; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        b=AMSQHVUzvzIQmxWimse1m4j/QZXcpdgyl6+AZaItR7/gBe0hbtrophqp8XivOqyrFf
         Yt/xLozaxtupTLLSR5wLAp4AMkOQh1oI1wD4gkmvdB0vVze4lUqhA8RR1ZEz/b53AXPr
         QFqtOX9q9IRGP/d67J33+s1KXqRSQhMpxIpq9pRd+79NFC74pt9HmMQBTJiU3uJ7kI+J
         mKvuNMdTuQmV96UEtLe62vlJPxw14bHcPu5Za0DQ/yvR7S5r1aXUawyaJOsYbJ5AgAfp
         oyzuKw8T9wX19faKY3XEjO3PZoZWXfwr9yNEOb5QKlr6oYnq0pwyun5TS7TI4WGJLb7b
         4CEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918002; x=1797522802;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        b=vLVWajbA9UsDVYG3ocysc5tD76jGK97nGYFjHrjm6yWOCe3GZFJkU7RT+1qHcpMGHh
         sWOWkpHt2uz7gJQvinXBdfNzeSpGepAnxI8CqsvnOhBtSqzX9BzjM4i+P+qYeInHFAMm
         g4cd7OuFQH1oQEe5MN0aQAslhox96tOmfAUEgD5DbFW6g2PlKufktkui2sBfOKIPcXN9
         GZPv4lZuXgkSzwDvaW6fx0At2b6g2DZCUrh0gX2TewX/WLUmZSemMbI++KFgadX3lQmk
         oLIjxgTQOy56zdDBuh9D0XQe9g1VCwZJNRHK3I1NdmIJazCDBvo/j9N2dUa82PnyYTT9
         KCyg==
X-Gm-Message-State: AB4q+uGNYOlR64WLOxU40lTIBhOncrvf7XKAPvpEnZ6EBRg9HSZL30bN
	KTCUeO9zgD1DD5mN3SImPpz8DFVFTuqx0iNw5mXRzIGq6wEheaorNx8YiVEIa2qHCpnn55K0iFl
	nV1gNfS7z0857o8vNTYBstnMz7LL5eT7f79/XuU8c
X-Gm-Gg: AZFdTZc4l7VfkpqcJ6zFUMMg8xVK0FR+qWWvGxtG6TEO/XYKOitdINliz/IQVscAi41
	EC18WT9TjON9WfmhG6wY4eizBaVFd5cst2I6ukDxTXmPTs0u7iLdE6h4cybL69Ip9y5BH6mjf4A
	wv3z+Dm8/4wko28Wij44RebRWHkfPfSQ0/5q/5D+1DOupnWeEugO8nemFX/gQ6hGhyVvaNsqVoI
	e3o+uFJymq2Ye1XQP4yx1wrncFfBIzK6SSUL4mKg4o/BWUi2U13W8yBzXrvkio1fNr2pEKULlBD
	hxRRThi/EmBz46KKpYmvJbTlWXX/P1CPPDYTy4T+opHpL/OT4GWQvF6dwXi52xDnit2tIu/2jmG
	4PlqWipRFa1m4bqKR4UsblILXSpyhV2F6Wgar9V9HU30b+RWTLao2uqDQRMWHdHHLzmzU6oIYmR
	ouGeJXIcQ3Ph8LrKu94aTzgxoyBbJQQwtJ
X-Received: by 2002:a05:6214:529b:b0:921:6ddf:1019 with SMTP id
 6a1803df08f44-923c36dcfe8mr96722546d6.49.1796918001660; Thu, 10 Dec 2026
 07:53:21 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 07:53:20 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
References: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
 <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:53:20 -0800
X-Gm-Features: Aa3M54o5nLdH9YxzfWHw9PezT9C41_PaoqpZYQ83jWJ-V-JK10A_vDPztB75o8w
Message-ID: <CAEvNRgHb7SNOHGA4SONGma6P0ib2WL2ak6A6CW6rJkAfkGGhww@mail.gmail.com>
Subject: Re: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10
 (2h earlier!)
To: Karim Manaouil <karim.manaouil@oss.qualcomm.com>
Cc: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org, 
	pavan.kondeti@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Karim Manaouil <karim.manaouil@oss.qualcomm.com> writes:

> On Wed, Dec 09, 2026 at 07:02:15AM -0800, Ackerley Tng wrote:
>> Hi,
>>
>> Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
>> 2026-12-10.
>>
>> Please note that tomorrow's call will be *2 hours earlier* than the
>> usual slot:
>>
>>  - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
>>  - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
>>  - 10:00 - 11:00 PM CST (China, GMT+08:00)
>>
>> On our agenda:
>>
>>  - Plan for TDX huge pages (Yan Zhao from Intel)
>>
>> We'll be using the following Google Meet:
>> https://meet.google.com/wxp-wtju-jzw
>>
>> The meeting notes can be found at [1], where we also link recordings and
>> collect current guest_memfd upstream proposals. If you want a Google
>> calendar invitation that also covers all future meetings, just write me
>> or David a mail.
>>
>> To put something to discuss onto the agenda, reply to this mail or add
>> them to the "Topics/questions for next meeting(s)" section in the
>> meeting notes as a comment.
>
> Hello Ackerley,
>
> We are interested in resuming the Gunyah upstreaming efforts [1,2,3,4].
> In particular, how can Gunyah become a consumer of guest_memfd. Me and
> potentially Pavan (CC'd) will be in the meeting today to discuss the way
> forward.
>

Great to know that there's more interest in guest_memfd! Here's the
alternative providers RFC [5]. Lots of ideas popped up for me though
none really concrete. :)

guest_memfd assumes responsibility for keeping memory around for the
stage 2 page tables, via KVM (and perhaps the IOMMU page tables, via
iommufd, if things work out the way I'm thinking it would after
alternative providers), and now maybe also stage 2 page tables, via
Gunyah?

With that responsibility it's almost like guest_memfd's inode refcount
is the refcount for all of memory managed by gmem now, and everyone
using gmem memory needs to inform gmem for gmem to coordinate that
usage.

With this lifetime responsibility, gmem uses the KVM MMU invalidation
protocol and is quite tightly bound with KVM there.

Also, now every guest_memfd is bound to a single KVM from creation
time. That is also a point of friction when we want to hand gmem memory
over to another struct KVM. [6] describes the use cases and the design
for that. For now, guest_memfd not only tracks that memory's
shared/private state, it also tracks that the memory BELONGS to that 1
VM. If Gunyah is going to use gmem too, would Gunyah want this same
per-Gunyah VM memory?

Does Gunyah only want the part(s) of gmem that blocks private memory
from being mapped in the host/IOMMU (WIP)/direct map (WIP)?

Maybe the core of gmem is perhaps not about "guest"-ness but the private
memory gatekeeping? I was also wondering if there are other kernel
usages for not memory, but a reference to memory (alternative/any
providers) that userspace has a handle on (fd) no access to.

Question for the KVM side: somewhere on the guest_memfd wishlist we
wanted to be able to have special, virtualization-specific mapping
handling. As an example, if the last page of a 1G page had a hardware
memory failure, we want to split the 1G mapping in stage 2 and only zap
the last page so that the guest using the first (1G - 1) page would keep
running fine. How much of this wishlist should be shared with Gunyah vs
kept KVM specific?

> [1] https://lore.kernel.org/all/20240222-gunyah-v17-0-1e9da6763d38@quicinc.com/
> [2] https://lore.kernel.org/all/20240829-guest-memfd-lib-v2-0-b9afc1ff3656@quicinc.com/
> [3] https://lore.kernel.org/all/20240618-exclusive-gup-v1-0-30472a19c5d1@quicinc.com/
> [4] https://lore.kernel.org/all/20250424141341.841734-1-karim.manaouil@linaro.org/

[5] https://lore.kernel.org/all/20261106-gmem-alternative-providers-v3-61-8484dde66a7e@google.com/t/
[6] https://lore.kernel.org/all/20261026064424.3003536-1-gongtao@google.com/

>
> Thanks
> Karim
