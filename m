Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=Y8IbbqOE83r11Lno4Q7Ib9Nlj7lSXs7WsqGlyJ4muM8oTOHyzINDbuCd6L+V/LNPolFV
	 +bsrzEZLw5MXEr3DRC58oTuYJAuYL6ujjX+/3KyDaCnoBS49hJ847yH7LwfZZm4s2HF1T
	 JToTBD6ejr79uk8TfJ6RweBN3UR5NZxZhf2XGcE0xF4SpKIMNr4Bh7JAw4A9e2uEZ31f9
	 +9waG1QKgeHrxGOZkOmxKX2sJ08jVRvVNKjgJmfQirqLttkh4eKZGhC+C41Qr7XtNy1ah
	 +eC6gje89FXrKiDuVar6CA32WLTz/NxQAhAETDLi6jOGXzx2GssTRWV99p7yZVLc9zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=DOgGz2vPoMGrkCz/LM5PqolRscMXZWRuhAlvHpN1zeppWZUQlXpR3TZKBL1Fp9UCNVpc
	 kkk2TlAR5n2xtt+JdYGvHgw0c260PWgDB94v4XWhmjsl/TWTNb0HZbDvbatiumAVkBV66
	 RRt6b533fA3OqpojwgWxIko5K7lIFhLUK+158OwLlhinWYdkbv38GAU5q0pQrxUu3tyg5
	 A57Q+IG+Ygut8a6bdmqhvWZmVj8Dwyl2fQYuSGjvQ+WJIckOpHjG08NGkyG5Nry4pKX3S
	 3EjKYRFxs+UU6GGpdGLIMl4cWCOvSECqNXDc2cKhEeK1VXaASIg1VHbCXekSiJYDzKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JLoNboSm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9751606A329
	for <linux-coco@lists.linux.dev>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9751606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JLoNboSm
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9496473b511so1541268685a.0
        for <linux-coco@lists.linux.dev>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219060; cv=none;
        d=google.com; s=arc-20260327;
        b=EQHBxa+/6IN1SbDKUzMcQGPpHzShCuEpVIuVJr7a0zmInB7GiWtQjxnc9WaHUMFQ2P
         t3U0I+Fr6PjJT03LiJZS1jjXlztqPxFvMeQvDLv6cI6dzWfNhf1OejJTC3C6sfqVSw4J
         uqNzfmbbRW1iNgKWIH7DGZy96a9hukKxUXNGI4yhZCDqr0YcHmSHrFt7RWabppXLobci
         bC/au4HL+4wvATeSLEWrFrq/1UQS8vcDWRT/BN1X+N97oP6jl10hwM/HYsD7KQqP8/et
         7H6JC09u3lOf9J2/eoK35fPP8MEbUuSPwLxgZARLBB69q64R5r2XNgdxmvHLDGsRUrcY
         gu0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=YbhkGUMpMMrycV6LTOH9PTf30jwKnza4L+3F1MXys1M=;
        b=XFmO80D4Blfpb9BCWGiPkJmQY7NMwvW88QUDE5zP1Id0xpUcVXV6mmNFBVCuyVXWmC
         ybD8RS/YpH69ONww9veILw8/Mc+kmkGzZQYCoiCRKpN3GhgR/Z/58a6A6cQ0r0ZB4bbl
         Eji9rNuq+lCurexu0NTP0pH/zDLUlg1LD7wxdwSqiburNGqLsQPYImkh7/lVBQ8YRjgz
         +zN4bA8C3qJ8+QTSMrLRM+vAZB4MuatBNdBSIYboWHZSIS1720pFJ6R0Od5hpuFNul4D
         unfYwyIm7Rwx5Sn9c3QXc/cyoe8MnEmZGt4aW+zAp+88EsQ+vFJDhQu/5iXJT0Xvb989
         g28A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=JLoNboSmEzPVzVE0Q0quPYhPs2fbQD8NjCo3qnHiHEwCI/WBxrNBQMHD2uEsXcNn2r
         X6sVyIy3EvO8a4wU618pOpEo+/k71zDeetFbzwVgb8+FHOYo+F9Sh/f35AXmZJQOd2UW
         iiJ88H3CMij4JKayWxciht+tJ+iLkFmuH54myRhz5KcYqNuFb13mDN91D5PE6ZOpr7OL
         U+Xwi5UN4UUOUikix96SfTuU4MBwqcAp0ACkZm3wkhLIRY+iiZDdy1oUbLCpg7W6jM7O
         DkK5WfjGubO/5q08eMwkWmIsM8g+hbhRPRxeveIB1IhQEpu+xuoMG3q//RBl7QUCnMYI
         29Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=DC1TLCnZFwmjg4w/9nl/T9zREvebgeprBpCwI5T2A2kM90zBq40hsjhyzmyDMf2N7Z
         5yMCkU7dRdAvBht+VAKjDjOxMQwTvUGpOZRbyFY1F3WHSw9/Q60GBS7FOzpYMKbgjmCf
         3RM6K+1Au4628ySCvgzh6LT3I+4uLxjO3gZd2EnSFgjXJNW2fR76KGsVJZ2E/PXZnEQm
         NbcaODUHC3Ba5ioos1e9NwHL8fXrd/W9aZubEdi+yniGfqrGIw/ifkO3IRXluVvKZSgj
         sG01ie201co8A19xqE+VnaI0YMKxd4Uq/L8JFPz/agiAD/A199ybU4gfSBU+evUCN7Fp
         5yzw==
X-Forwarded-Encrypted: i=1; AL+hErHy0T+ksVwQrzjMRHi1sz86TUxbWGbOvwQKklWALp1tWa/bkYKboCnHEd0h694DB9tjQlvpJpXSvTSQ@lists.linux.dev
X-Gm-Message-State: APuU4Z/OQMobVSPGCDHSJUTv/ce9t/2Vjvtc4nblVb8txvcFcvnPHKfE
	TQgzand5Msge9bhJZCxllIlK2aBscQoNd9fVsnykwEfuW3Ihu4B7eQQbswcxg07XIbRkBbmnFFb
	ioWAD4LNSNWzSO8F0bRsFfO2lt33grDKkxIrN0tU17w==
X-Gm-Gg: AZFdTZei42Rm7yuSl02w2zQQahKlY021zzeIwTh0h+/gDShAWI6AOSsvZ39APETMNsr
	N04Jig+rhuSiY5k+npw1v6wucz/n64BF7mTxGidhPWclEqVz3r2GGi2+h+KSB3NjJXdnyV/LIkU
	49FRthCVOKlgnm5n737/eidCwWIJLo6XxYemvzGhTL9Getq85c0fY8i6HoblrHewiiEsdIntbrF
	ruZGv4ZHVYILaM3AExMvmH2zoPC40DAS0m0Ub2sX5biKdi+C1TE4wTLUL8eNqB8RW2ndlFWrtuT
	MQR3CCWhONcSVKfwIvF2Hg/K38q7nSZ2XBxlf3qmQ5YUu993S9r2c6KYvPlCp788jXiDCeF+BRP
	24XevcBsY3k6InWh3zpQMXJsa5t6ELXCCu5Rarqwb6p9cz3NykELoq3oQyzIEsFG/dfg2NA==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
