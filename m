Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354784;
	b=pQZDzmk1vGORhdwp1Y2agJPpEGGy0qpqKqk9XoPmKBCNiM3HCENuew3DmcWQeaeouFtu
	 JgsRU6qcMkvMNtJY7IgIZFjW65rurVe9np7KXDdVsH0FclHWn8nwUn3qkWClqZ1Z3zKqe
	 p6SHF/XQh9ztp6DIJpYojeDl4CHgneSpoCsI4u25d1/5F/XaLaacUVk3TOM9mwzqkli+h
	 K1CZ5kB8Az+CksMnTh3YdTUePaPWDzjF9ZLbMD9N8w8qvJYAJE2jJsAO+1r+81+Mdb0EA
	 AA/vLKH0jkmn85G/km9woziAV51U1CCHJOLmCLP18Z1IGKBGn+Fxpiby44Ll6gZEU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354784;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=uOrrQFsp2lGKnXhnXQMb3iSbYXcGxJ1IJ6uS6N4rdvU=;
	b=UEZdK6CeQYmJrWm7VAuhpAWdDXzrIULEDepwZyYHR2qezeAVMPXRRm/vbplG8qtREe42
	 V1eMHCshdP2Vn/ADB1veSAH3a4hTbs9lkRyp+xwUBOH9aEBBkaSrXmwKM5py/7eTCX9lD
	 NjZAxxPf+K7Vm8N6A+dr6WBXHzhhcUz2ciWuVIaewHNk5TsX5ZhX2wC9p7CYukO2JnZJb
	 Dbu7gNeOLthPwS9rgLjR2gGy86bBEENhqg22TM2C+twb6ODjMaP4IzHl7Po/cCnxfqyWN
	 8q9Wwy4p8O+/rKg2RRE+/SLNKeI4iH8vgTEk7ruzrvTHCy+liSYs+IGAhvrEMiR/71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA8F8606A31D;
	Tue, 15 Dec 2026 17:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176e007f1076538e5718f8.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6e00:7f10:7653:8e57:18f8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 647332440BE;
	Tue, 15 Dec 2026 18:12:56 +0100 (CET)
Date: Tue, 15 Dec 2026 18:12:55 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: SVSM Development Call December 16th, 2026
Message-ID: <ayF1F7Clc5aFfeg-@8bytes.org>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi,

Here is the call for agenda items for this weeks SVSM development call which
will also be the last call of 2026.  Please send any agenda items you have in
mind as a reply to this email or raise them in the meeting.

We will use the LF Zoom instance. Details of the meeting  can be found in our
governance repository at:

	https://github.com/coconut-svsm/governance

The link to the COCONUT-SVSM calendar is:

	https://zoom-lfx.platform.linuxfoundation.org/meetings/coconut-svsm?view=week

The meeting will be recorded and the recording eventually published.

Regards,

	Jörg
