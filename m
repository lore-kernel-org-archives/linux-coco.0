Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796801470;
	b=MPOnAd3zAKTsDH42JH3jaCGnap5VYq+KJ/vR0WZvMLbxfOBi2c5+usJ5Z8EuuGDp7E6r
	 CYqlnxPZPNNqmQEtDWxFNYLVFUW175YnsM3n4qXXQVf5vNJYE3lpecBssCEtl4HYbs4wS
	 +77sv6zY7qIGNfEMZKJObqYNtXC/984Hm6oU8vVrGFsNO3Oqdz9w9KNZNoYJF67W8mYhH
	 09P69MVhNlbpR4gdnTocA0rBTZQWZ4S2/RqQ4hxB9fw88kb7wyXvOL5+XA9NLf+XodJhV
	 KCKensdLtHGZe9i2jNwSBQq6WX46z+cW2AEeLTB0w1YSjdJSlZnBRKToekTt6fMv7nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
	b=QFiGxGZwVBR8gwyLjdRo3DDUQmpbgZa/dOft+o5txm6nckg+9FUgxgHe4l6vFkvQ46T/
	 AuOess8nAt5LcFofBwnwNmIfvr98EcJDnD3agNiP5mkRKYY8wdZWuWUMXO6/KTRDiLjQc
	 xYeWmIKS1AaOGTAu2IXEMrz9/PdUt47eNv2TuML6OBrZYiJkB5aewFmjbF8OKxDUAa3uP
	 gm80LMUG2VB8yxuNq7SVpNHnOrccN2B0GptlF8aKn8VgFazyadxjzlHUkpu+2t/Cz4AAr
	 MeYLu9Isj4n0doNkiyv/q4edJZ5ZC5TEAud/nFfOYIdQdYfEKWanKUwGgAMcDYvWp0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scukGZ3O;
	arc=fail smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0AF606A31D
	for <linux-coco@lists.linux.dev>; Wed,  9 Dec 2026 07:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scukGZ3O
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8470d7d430fso222827a34.3
        for <linux-coco@lists.linux.dev>; Tue, 08 Dec 2026 23:31:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796801468; cv=none;
        d=google.com; s=arc-20260327;
        b=dctbF1zrUo35L1UWH0Zh5rUGUNTF3CG9YV6k2uqZUELDwSnNHXiIgvrYFkar1v0Cbx
         VlhrXs7AcpNN75qbHXx8N44gw5GMOr2dTnTrbGD+OH44ykD7/vfpu8g3HhcHscrGCh15
         AgyxVMxQqP/a4dej/7Pf8XCjJHOSIlq+GZN6zxP5Lcfxuf+zXRIyOCCBiYlkrqWoKeqp
         vyPJwbjJ6yiOdaayy5bY0C4LQ8c1sRQQpp2RcPvHaTlAi1rWcZ/RO4WehDtpVok3UOmb
         Kq2gFMInDOp5rNSWoN2cyx3zeAjiBiAm2OiepX+BJRsx+YRnLveQb1zBqREBJtlhMOIT
         VZDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
        fh=ys5UR3LQub+NgM26sLAutb/3caQzqscdqK2pZSbpGGY=;
        b=Nk/I6Qo8LF7I4cEmv3B2uiY6nCp+gfGUCUp43VE/2ZyiFLoLHEKiA+OljCmOYh+Zl2
         wq0PhO6trwjP5+PGhCHcDjgU5LUld+2IT6mmfcw8KVjLLKb1TXVk0dCnbGWYOonx7WZ0
         EU86x6sn1D/3T0onD0tNPUZ2w2eOzjC5/8JJrggAZNne7XCC77kA2LPqJKJ98+x13mbf
         5PcxLnmNFyYKU+eLbXmKZFgjD93rHLb5uPpNVYSoJQj5s50E8t39X1fUTowvwviO1QTJ
         atzaKSugIKGUPD+iLq5D/lytrfAhpuJoh2nyMIPp/q5BM9qYjhsiFLzzuMFRjRsHU0E9
         fErQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801468; x=1797406268; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
        b=scukGZ3O0vfhc052owBvhOeifosx/1gqVlx/RjTIMTH+99KeK6Qzt7FFd6ZTIFC4Jc
         zFpiNoKJCz6lDyf0YIeLEKnqu3TyL+qlNuxsi3vTDhSbUzEG+czQj+cm04NWa0efdfS8
         /EpLUNaURvL4uN9IfOpqpRCwjfmEHLoolRCe1qfBnTxw9MMw0ztnF+ZnlvqBU8TE8+Is
         Pnxo77lEQqh0mXQd5Gff+unB76pt9YvOr+M5g0tLXHg23qDaouja8bvRX2pc9HFQ2f4V
         0NLDZLpO2lfKbM85XXIlbSixvU+awS1a3NwMhB9Wrc3O++e12NiMNVKa/j/7ohpvawxO
         697A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801468; x=1797406268;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
        b=poeylb9xz6MdWd3G0eK8fNNXUBaDUEGvDUBPg+P8iiPwARa2XIg8onYnkzfvncr5q5
         3AvzlJDtENLob5hnibtJcusMpz5EATqlVbJRtPh8Vz2EHhYQU8aGAvzVksSJCW696X75
         nkt7Z3O6iHDdlfJMLRVAF38yT8PdxkXnFwongFIgxHwYN5NJtfs0yQg4/5csVYq6ytt9
         wmLXlIN+tVvIQghthPgrnuaK/hZ7AFTIDVwhEwDdnvkaOEYvP0iJ7gYw6xNFBQDW4ZPq
         GD2aMI8ZfxNTW4q+LfvNoAFcZu55wUv1ckYUwfPWEFYaoy+pqwH3XnWH/HQpLuJ8hRkQ
         dC2A==
X-Forwarded-Encrypted: i=1; AL+hErE2SV4Bt4nawEw+1GifXSL+A4W82vEq9/us2H/grY7nVDTHczbxRvXOuS4mFlGoHbDmWzNCjAQ3K7cj@lists.linux.dev
X-Gm-Message-State: APuU4Z9Yy1kr8ooDW2dgSNeTPbv7iNVtjnayUtz4ULls3ny0xssbx9wi
	Uw054c1ohSH3EO0P/GUUEQjVVkM1QI6iJTqJ3NTA2QPG9hgOI2o0MDs1e6jjqZCv5QLzuJhmamR
	CycD8GLdMzEeItvo7U6YqkReqLdgS2dM=
X-Gm-Gg: AZFdTZcE/cBK04r7FyT+zjjNg6oohU+W0NANSqWPOAZecTJtE12mgQMEH2T2mL8D/GH
	dvDoMvCniQ5bL4vcuyHGun2iqxZm5euhDoFuYfNFqaABZYETfLxaRMD3XFEkixPazv96AgmBjbu
	x7Lt5OH90AIxtGWL2GmeRo5sP6gdH36D8N8E2tHyLL5ZjKOQqvr6BjrHdnvZcrcEzpuQsQ1aoEq
	sFUwSyY9DFKzcfdNXi9JEbGLnmKtfyexYQsfPSZINgN94AcQg7E3Y+yz3Imu58yXISd0Z3tKnCM
	3L1etVCDuAmw0y4bOtSKYBqdl3FYxW+7Ia6C5ub4DpprtnHU4xABLou0HCxFWCiEmy4rPcWuvod
	FBYUIWwn3qOaX2qAxwEiHhrZUs7PEdjX8UGOGfQ==
X-Received: by 2002:a05:6830:440d:b0:81c:b9c6:16cc with SMTP id
 46e09a7af769-8643c195614mr1283142a34.6.1796801468559; Tue, 08 Dec 2026
 23:31:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 23:31:08 -0800
In-Reply-To: <c1f74a53-18c5-49a5-a14b-54ed226fa409@amd.com>
References: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
 <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local> <c1f74a53-18c5-49a5-a14b-54ed226fa409@amd.com>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 23:31:08 -0800
X-Gm-Features: Aa3M54pQXoNA6Ug8Ml2PQQtp38ApXKECXl0qW7kj3bQGW7Biy7pvAAY4bwklnkk
Message-ID: <CAOFUVe6Q91S_rFP90mYxzVG8jv79zgUK6GDC-pYf00a8iLhZ+Q@mail.gmail.com>
Subject: Re: [PATCH v3] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
To: "Nikunj A. Dadhania" <nikunj@amd.com>, Borislav Petkov <bp@alien8.de>, Yuhan Ren <kh05ifr4nd98@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Tom Lendacky <thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>, 
	Ashish Kalra <ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 11:24:20AM +0530, Nikunj A. Dadhania wrote:
> On 12/9/2026 10:02 AM, Borislav Petkov wrote:
> > In any case, Nikunj says tools/testing/selftests/x86/iopl.c is enough to
> > trigger this. Can you confirm?
>
> A correction here - iopl.c triggers a different bug, not this one.

I retested on v7.4-rc6 (292ac9b693fa) in an SEV-SNP guest: the iopl
selftest fails on outb 0x80 as Nikunj noted, and with ioperm() both the
non-REP insb overrun and the 64-bit REP insb livelock (RCX = 1ULL << 32)
reproduce unpatched and are fixed with my patch.

One thing worth adding to patch 3/3 (ioport_insn.c): since it already
maps a PROT_NONE guard page after buf, an #ifdef __x86_64__ REP INSB
case with RCX = 1UL << 32 and a short alarm() would catch the 32-bit
op_count truncation livelock as well (unpatched hits SIGALRM at zero
progress; fixed advances into the guard page with SIGSEGV).

My vc-shared.c hunks sit above line 406 and don't conflict with patch
1/3. I can send a v4 with a shorter changelog against v7.4-rc6, or
Nikunj is welcome to carry it in his series -- either works for me.
