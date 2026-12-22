Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904283;
	b=mHXLP8q5M6KyrLZ+jDPgbCaY6KOjrGsjNrOWeOL7jherVGhsQAho5rhvNIEbqfusJ/rf
	 fcNpEpyUKkT+NQ8gOHWBPK/cx5Ay2frY+2nySj1q3BgNIYYWjA+47IUzkJaNrLU+RZ4l6
	 +ZuB/GJbYgA/rQg14eoEEyesQ7fnVo6DcgYIsYoIGNfOTJh55y5L/ZyRamPCxDoct6DP+
	 Kf9hdEtX+5kK0486n0TrrEbXpt5gaSG4bEe0uGgJAhdqC37Otks9NYXgenjFw+KF7pefE
	 q5nItylzpjR3h3pxarzl+GAtP8zMx/yw1Fc3ya1e3fCHsqzgUx3J4R3ZzVJVMjsxQmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904283;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=16YeIzPgyZzTMotYaphTHEbNOf6+Tu5Zml3TLHaP8as=;
	b=L6eBI8M5gjAbUMGpp4w7CtPilYHzNR8z1tslvhgTKmClz/fyLPn/B/admjmPWXUXEsJI
	 CsiK+e1/3/T1yIFTkw+WgPee+o9l7WTx/bJ+xgdzthHLprAQOU/sQRvYb5yWNEkHEcvaG
	 eA8+CBAoDIqZRcX9N4rV8g8V2pVtEy460F7J6VKeLwMe0IkGatZwZ8d6AbzbW5GA+tcJX
	 83iM13SDKzC1sLJF8nhOBsk4crZEnAnRc9M/hCB3ZJxum0FF0yXGLz19Gr9oBoLYYHtQ/
	 kDpKH0VKA53Lre13nkK82eWYyJ7dY7qyGya8idUkN6gZ0otuSQFpAOO6emMytpjDDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo9hBkgP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28485606A336
	for <linux-coco@lists.linux.dev>; Tue, 22 Dec 2026 01:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo9hBkgP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02D3C1F000DA;
	Tue, 22 Dec 2026 01:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904283;
	bh=16YeIzPgyZzTMotYaphTHEbNOf6+Tu5Zml3TLHaP8as=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Fo9hBkgP/LTHyNQjey1ocN2PsK2kK0hzZOfuO9SySxV1i71Un+hKd0crqU8XEkfA7
	 WV1LRUEna6Y2uz0m/tnDjOlDwAnZ5JjnStxEgCnZCJXHB1ez1dsAmFTGY+txz24F1N
	 CUjTaiclCyY8wEY0honxvayzRMXPBCmUoYfn+YITz/bamDL0x2YQnlqPyfRj8kPNkQ
	 mTTZJumpC1GgvJlFG/hxZKCEE0mMhovnkWCAaPsnxPmzCiuAHUQKAcgQC6i/4OrZIS
	 ItlbqHf7Nc8P9mDs3tIHrib56D8nHhHY2lD2OR7GOjhFXoJECl/5r46GQVWpmnxiUv
	 Edwr1YW9J+sNg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E91ED3809A0D;
	Tue, 22 Dec 2026 01:51:22 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull TSM subsystem changes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221235102.GA401786@nvidia.com>
References: <20261221235102.GA401786@nvidia.com>
X-PR-Tracked-List-Id: <linux-coco.lists.linux.dev>
X-PR-Tracked-Message-Id: <20261221235102.GA401786@nvidia.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git tags/for-linus-tsm
X-PR-Tracked-Commit-Id: 8a37805349ebe8079e29b820d90cf358e749a3ff
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 27064dd5c62946ebb7a434952cbb8168744f2896
Message-Id: <179790428141.532978.1002572769177827265.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:51:21 +0000
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Alexey Kardashevskiy <aik@amd.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, linux-coco@lists.linux.dev
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 19:51:02 -0400:

> git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git tags/for-linus-tsm

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/27064dd5c62946ebb7a434952cbb8168744f2896

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
