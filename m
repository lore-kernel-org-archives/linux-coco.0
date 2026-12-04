Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390526;
	b=d5VOqVGRvP0Ibwgh1ZPLN4QzoAE7F1jxUcfzAkaWUk6JrWNjwCbqK2axN7coMOP1AXhd
	 MWD4cd+ZQb1rDlAvUD5MsY7PEKXyeSh7Q9cdJ41fxFRVgYt9+hL277+jJtglqpwiUrc+B
	 Zp+TUnWaw/AyWiiAyTa/dCU6KNbUCG0WOlLe2NDLxRVxOf+E5FtjxlDB0bNmFZAqyFsjc
	 uvpqzmyvNYUwmennbMApB4qUyCW1BUJIsxNRhEwVGDORXqpUC1UaCTl34/fF87RXVLukT
	 wQNH+ZL86aZ6hM288zmPKeDAMEwQzG6DdeBpbuM9u/ybgsluZhJ9Ml0zoTwvj/0BEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390526;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
	b=2tRIxiDv3p5EdD50DbbpUADrcRMNk4we/5n1tApUn/U9Y63a7kNEoSYg5Im9PFaeXRNB
	 6Uxv0JQ9IxTtv07rPJ/kExJkaQ5ddQ2rlyfZ2Uxy+2wZxpr/Jg+i6i1e1yxooqQ7Jw/0Q
	 ZJWC3mmennpKc9TpiqTpjxTsDrmSbN5bX/VQUOonNIB0erVIU8TB+EtfY5ijC9qjCpLny
	 H7HzGDE9Jxq6WugYgi1UBye2nXs8BTyNsBmK9HpgcyT37du+aAJqh57ikw20f1VXBl4Wn
	 9+lnDE45RCuM7DuBTi9HM/HNYMLgMlD7CEcU33vNPMBhtUgpZUvZ9xXgERV0urtVvxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="qQC/J9IY";
	arc=none smtp.remote-ip=91.218.175.28
Received: from mta0.migadu.com (out-28.mta0.migadu.com [91.218.175.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45240606A32C
	for <linux-coco@lists.linux.dev>; Fri,  4 Dec 2026 13:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45240606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qQC/J9IY
X-Envelope-To: linux-coco@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390523; v=1; x=1796995323;
 b=qQC/J9IYLiRaKH4uPnEWeeDECir8pV1axzuucaER5nQLErfz321vw2zA6Z9ywCxDSjBRM1Y7
 tJ3nIbCpQQ460aJRsFOG3aRKhvJqogy3g7pi04qRX0UtNWylIjw9L3xAwHVZSoUrvIRiNRC8Ier
 NGWVjcBvWl94BtBAva5Oc/R8=
X-Envelope-To: linux-coco@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5f883b390f0fbe4c;
	Fri, 04 Dec 2026 13:22:03 +0000
X-Mizu-Trace-ID: 5f883b390f0fbe4c
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so6208e87.1
        for <linux-coco@lists.linux.dev>; Fri, 04 Dec 2026 05:22:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG59DlUYgdLUIaOFBdeIXeqfv9Sd7lFy1neHEEeOf62dkSllIjn6o8zj4WWlr0zkJeeeRR7ZdGaIm1+@lists.linux.dev
X-Gm-Message-State: APuU4Z9Obd/+ViI1jkEM/9jqdiiWonKyqrGG0ukjW1nLy2kzXMYMysnr
	eRgDxpK3EFVQHM3CicdjjO1qnMnFJk8FwAs5MmQ06WgdZeJKtOIecNJXejPx+gysBk8h0Wyk68m
	I55TjROuJI7vZ3KGpfxImhrznxAaZ4D1fFbyPqev1
X-Received: by 2002:a05:6512:39d4:b0:5c3:6c15:d7b3 with SMTP id
 2adb3069b0e04-5c38536ac5dmr46010e87.7.1796390522128; Fri, 04 Dec 2026
 05:22:02 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204115725.45272-1-steven.price@arm.com> <20261204115725.45272-10-steven.price@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:21:25 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
X-Gm-Features: Aa3M54oH8VtvBwKQZcvEzvgndMYxUCYPMNjP6GMoYf7GuRTt2RujEIOe_OfRxpA
Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM flavour
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 11:58, Steven Price <steven.price@arm.com> wrote:
>
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
>
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
