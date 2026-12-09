Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828540;
	b=TWTlhmBAsU4OSM+CXlT57sImGDc+lWLRKz+c4e2m0CJDw02+UgNcW3h8dXKxGjIq7P7J
	 hv/nmXPA+KSV8GfLweD49NPZhBJdV3uPqrXr+KnzhsUWFaN43l18xesnoHBZIbQrbYLdE
	 4T3PDzRmLjLPWHfZ0hXohPiqs22c149JgX1PUt4/Rs1ZEejPqOaiYZzYvZ8kWJh+5OcHz
	 tUI2dR7n/FT+j2xJukF7+0YuxIZMO77oYMtHBgskS4/FpHSxXeihsnMWBlq5NvuEOOSXz
	 Q8D1/M547gYMwBbHwkG/RNC8zzJ1npV0sPMdEbbndrwyzFtYzqQMXEyXN8UzyArlVmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
	b=wjSACYrQOK4XAj+PggxYGuWddVEc/O6OGfbALkLxJEYjq7OpoPpq/eTGHmLxKeHb4GqD
	 StYwGUiIjL8ipEBvmfDvk4DUEwq6JIS2Ol3LODFm67tNHGNh7tFSeQOAsDX3PcuqHIM6+
	 RieFY8uHJR9PF6vy3H/1LXHwvKeTzgQJr6peZ7Kg5BBZxkKN7NHFuMrtlubIZO3z2KtmQ
	 zDCWVSkxcY0OvyHNhDGpQ3lhsL+6ft0FuzWwO2PwSa/cx8+SpfI8TDhQ3+p7exgdD1JUe
	 FZ6iG7LwO7WYnYJbzn0Cmhdr1CNkOu1ke6gVOlSLFC8yRUkE5eqtrYf26qFHNrroZcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUl+wGCH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C382606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 15:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUl+wGCH
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so1240449d50.2
        for <linux-coco@lists.linux.dev>; Wed, 09 Dec 2026 07:02:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796828539; cv=none;
        d=google.com; s=arc-20260327;
        b=AKycs2XAs409U3zr9ccNgHBYVfLND/N85/zFS0dn1iXpZv58b2ymfTTFiMN/5+Iqfx
         K6z1ifNLWMzDbT7WfPkI0RNaagZmR3eRocB4JDJsl/XnQQZ7N3t6LPDsdranduP/c/fz
         L/EOXQ/veqkCY1umEGz5S7PsXl6S0f3HtGPkOBhRErz+6hDueO4gb9HmnOReGfghLkVT
         caed0nBXxW642vE0BBHYmEhKg90fdlHx/cn+1O574S+8lpdzv+GPyudkuKu4QG0wMylc
         fbsY3G3WiWVbsW50OjjdQN4Hm/MTCk5gjPZtG919QbaV6UAHINVGzf4vZdXJhI33jW2U
         C0AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        fh=mfH6UrtgAWUlYfrS9fZnXMZau047Mn71+T7giRJTBOM=;
        b=SjhpEdQMBoNFVjNXdl7hl+Z5sy95J32HTeTpcBw7m6I/XcL7gdvkpjcIeI+MamDffa
         4+BPosy8zb8Cd8o5PzY/9hRDNcJPvZhKDVLhvlVVDL6iIjVd60NGDs8XSqkF93oxyomK
         vLTZDwYne38fquLNlSlrcv8tKi2BDUDVnbUhCV9/hUgDBO1YYEgQz0cy5feUQ/jY2zp6
         Bw/fJVFtCJnquEN6oGyFEFJuem3vtvIlBCV9zbaBJjkjbGVsGOV9Nh+GsBx9LJ0K9Tn+
         iPcyaVI2ZDRggAUI37ujzOJfB3w3FVaTVxccapbsgigPMO/P6cv3BzeGeVGStXE6gKNN
         Bl8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828539; x=1797433339; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        b=mUl+wGCH+HI7LC6KtEQvvKi+8Fyo0891Yp2WgcRCT02xIh6HTWYCkcNgksaqOKQHTR
         vA4z0W0kAKQ6oyhp9Nsh5fCs7d9Y/FD2EZuAojpErRmjY+jHo3AK2lu4LfJZwwWGOw4a
         t48YBrLD2eS46JluCQDNHM39Og1Oa2IHRnnYNNJTyTezHoWYElqXgbEy8KCoRQMxAPdw
         8qnlv1cW7UpF9RznC8DuO5IZ65rdcdMxgH2tEbg4lJwrFl9bgP9xzRIX02oXm8/H76rs
         Jb6xI+0oiYK08k4yUZA90Gkh6aD6J+ujMBR6C0OURXPqRYa7DgEdcgO35x8hHZkkW0H1
         Qhow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828539; x=1797433339;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        b=AfoFYM5KM68Bcm+68m8NzoYw0ps9CncbMu112XTtInxgsLoRj8x/igyxl6MhGcTgMZ
         qiVT1+GgoKbKfJwHhhKdkSZ9gGw4aF5Wonngi7rzgYlVkn6cyi14VVQMnOEqiArre3Sl
         dTSA/Ug86lB9OgjH8p/600i7QlCEK29tmc46gy7aQYblLa+e1AyohjxfSp95lqMg329f
         vlohvge1eMXOEF51270Cmkk1QKPKdpTJxbm9VGUWPRaYS8ws4+TOnCQM68WY24rJAzHZ
         ccxhjTH6AO2xYQ/5vJIy1O0e4hoTKDcqpkQFc/GiZ68BHv0uvX4z4SROh7vKTW+Eiq4F
         bSjw==
X-Gm-Message-State: APuU4Z9XyJnj4h1n5zWYsb/0+otq6tcr3oahfUbUUyporXK5byPveudH
	DDJxxdrBQZXL1CF/EA+nShnRH64CABDD3WGlzeO6ZmaUCuuTFrYL9pK45PjeI5OPldSRM0KQgEl
	uA2NUX/ojW0JnkzqdrUpwZF+BJYQw+90mqeKoOjKS2PVDp1t+niZgchMV4rQ=
X-Gm-Gg: AZFdTZdHwWWLLpldIoSzDQX0tu0PlbREH3LvGlxVSZv97TzzNcUsvx91jTRSdtnu5Cc
	M/bhnFVR7Lo/AFsW58bgG6RS88isQf2ZnG2akW625nP53VgWd8Uhly0E9pVL+HLkbwT1ex2jvFx
	C9FBQ9FbKTV4R17lrP8donm77Pi/lXrrTPGXdV3znkd9No4LflhYIVwsWbJSp+DCdf2FS18mCci
	wyFBXQj3W6rioe3RtdQlqyN98K9zs2yrxkaRxA+UWLZK0Qh3wpbOz/nkwrrixfHMU2sXGHlwsM+
	uSCBHO9mbNN9y2+tteuZEmF49CEp5/ebm/91bA8d/5EWctEeZK7Va6djfKS1Amr0mlgc9lLNyWg
	8+CW9tNRZKsgkWc9lIsv2t0W8ta7J1MxtmKKpTnSrAEpfVMyL8k2STFeKRZRTb4e+k4oW8/4YNk
	cUQsA/g+GL8aAB
X-Received: by 2002:a05:690e:a43:b0:679:c916:46eb with SMTP id
 956f58d0204a3-6802da59071mr1119692d50.20.1796828536367; Wed, 09 Dec 2026
 07:02:16 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 07:02:15 -0800
From: Ackerley Tng <ackerleytng@google.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 07:02:15 -0800
X-Gm-Features: Aa3M54oRHapg-kl_Z5rkjLJjzJgMbsB3dPhGoI2u53ra6IkT--kLdQ5-afPa9rE
Message-ID: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
Subject: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10 (2h earlier!)
To: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
2026-12-10.

Please note that tomorrow's call will be *2 hours earlier* than the
usual slot:

 - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
 - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
 - 10:00 - 11:00 PM CST (China, GMT+08:00)

On our agenda:

 - Plan for TDX huge pages (Yan Zhao from Intel)

We'll be using the following Google Meet:
https://meet.google.com/wxp-wtju-jzw

The meeting notes can be found at [1], where we also link recordings and
collect current guest_memfd upstream proposals. If you want a Google
calendar invitation that also covers all future meetings, just write me
or David a mail.

To put something to discuss onto the agenda, reply to this mail or add
them to the "Topics/questions for next meeting(s)" section in the
meeting notes as a comment.

[1] https://docs.google.com/document/d/1M6766BzdY1Lhk7LiR5IqVR8B8mG3cr-cxTxOrAosPOk/edit?usp=sharing

Thanks,

Ackerley
