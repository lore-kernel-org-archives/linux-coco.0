Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.120.2.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895858;
	b=45DOu7w5KkQe2jM1SPmCGJhnAzr5hGo9BfTuCoJZ6fXIPq0FBCAlkXmgtcbMn7aHQAfY
	 m01iYgTtjpmYmy49qAodiC/fNlGUEofAsz2/6xQiECb5cgrrHUA2fsMSbnZQVWQcgVx5t
	 awD8869g/40UPLsW58PQx8ycgHh6jOtxxW0Y0iIPQADfaRyZouDQMC5mcUOhSYraOLC28
	 GSm+2lUhKntj5g5vy/L//1BurENXDLNdxOu9xKLqLJBDbDvLj5PH3C+6A1pyw7TAtZHYw
	 nNLJFhnEOXROlc+hfZB52mgNkJAFUjwLFWtjXZBnwj2vFFsfE/xcA1/1RqRXKLZ5Icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1TPEwes4aeB58bFKkPqwmfYTp6r+Hrkd8Nb1+Y0GFw8=;
	b=II+23yDklbSqX57NokKYQrNX1LP57yNde6eTwhecpGXrEYfi7HTl+z8kD4v362tGk51/
	 TexHimkoBtnfqnvnSO3A7weHsklGuL1TZYqjG0cJzNZZC8DOp3DxbaqkUcmHL/ty5zcxS
	 KRG2uCJJPQoY3mgRtqXQRas1VdeWE6Q9CDWbf84Ympm9zLcxBRe689Bs/Y/o2pbu70Xg1
	 8iWwELgs5k5m1/aQLaYko+tgm8QY4DEgdLeVxasD/c8fRkEReqD0QXlPXqki6olMndhpP
	 1/Bk6oFMOkaOr4QRFuM8rWX44IifLiMNRzfGp296rF/Va/YRrtsNisFDgTMx/1a5F5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sjtu.edu.cn;
	spf=pass smtp.mailfrom=sjtu.edu.cn;
	dkim=pass header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=rpCja9Ek;
	arc=none smtp.remote-ip=202.120.2.184
Received: from smtp184.sjtu.edu.cn (smtp184.sjtu.edu.cn [202.120.2.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86815606A31F
	for <linux-coco@lists.linux.dev>; Sat,  2 Jan 2027 13:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86815606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sjtu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sjtu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=rpCja9Ek
Received: from proxy189.sjtu.edu.cn (unknown [202.120.2.189])
	by smtp184.sjtu.edu.cn (Postfix) with ESMTPS id 878E51421DD;
	Sat, 02 Jan 2027 13:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sjtu.edu.cn; s=default;
	t=1798895846;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1TPEwes4aeB58bFKkPqwmfYTp6r+Hrkd8Nb1+Y0GFw8=;
	b=rpCja9EkEMJtE1XW2oYUqf1aERptPMUoY85fBsXT1MzqUXjQHA23JMC8InvytMGksHSpUC
	6WGsIw8csUxHoKuQZ985UU4rkC08HhK8EmF6yvbtx0qFmV0/hSFCLKuWHOtSYQ+cL//BIx
	WFzjebbT41bXgWSyJIKss+DMDa+z0/RfnWu7y7NdRjutkJFgFzsHEkuzLgo42kR9eM46e2
	z819Ojj1WKJvwNFcuJkzTtA8E1ilqnp0BKCt4uQJ4x9CHY+GkkDCRYcTW69cPUUraxbgGB
	tyt1lz1/SpO+wp2p6TaRgITUyGt8rpLyPW3fNZJMbq6Yayn+gwZZwBVKUE1kHA==
Received: from appleA3448 (unknown [202.120.38.199])
	by proxy189.sjtu.edu.cn (Postfix) with ESMTPSA id 777A8260001;
	Sat,  2 Jan 2027 21:17:25 +0800 (CST)
From: Yuhan Ren <meandssh@sjtu.edu.cn>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	linux-efi@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] efi/libstub: Measure into both TCG2 and CC protocols when present
Date: Sat,  2 Jan 2027 08:17:25 -0500
Message-ID: <20270102131725.35282-1-meandssh@sjtu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

efi_measure_tagged_event() only checks EFI_CC_MEASUREMENT_PROTOCOL when
EFI_TCG2_PROTOCOL is absent. Both protocols can be present at the same
time on a confidential guest: unified OVMF builds (OvmfPkgX64.dsc with
TPM2_ENABLE and CC_MEASUREMENT_ENABLE) install both whenever a TPM2
device is attached, and some deployments expose a vTPM alongside
hardware CC attestation. When that happens, the stub extends the command
line and initrd into TPM PCR9 only, leaving TDX RTMR2 and CCEL
unextended.

Flipping the order to prefer CC over TCG2 would break setups that rely
on the vTPM for PCR measurements. Measure into both protocols
independently when present, as shim and systemd-stub already do, and
return EFI_UNSUPPORTED only if neither is found.

With both protocols called directly, the method union is no longer
needed, so switch to efi_call_proto(). Also pass a local mr_index to
map_pcr_to_mr_index() instead of the address of the packed header field.

Fixes: ac93cbfc2a2c ("efi/libstub: Measure into CC protocol if TCG2 protocol is absent")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <meandssh@sjtu.edu.cn>
---
I left efi_retrieve_eventlog() in libstub/tpm.c alone since it only
populates the single LINUX_EFI_TPM_EVENT_LOG_GUID table, while TDX
exposes CCEL via ACPI.

I tested this on Intel TDX with OVMF (TPM2_ENABLE=TRUE,
CC_MEASUREMENT_ENABLE=TRUE) and swtpm (tpm-tis and tpm-crb). RTMR2
stayed all zeros before the patch and matched PCR9 SHA-384 with it.
I also built efi-stub-helper.stub.o with GCC and Clang (W=1) for x86_64
(EFI_MIXED=y/n), i386, arm, arm64, riscv and loongarch.

 .../firmware/efi/libstub/efi-stub-helper.c    | 116 +++++++++---------
 1 file changed, 60 insertions(+), 56 deletions(-)

diff --git a/drivers/firmware/efi/libstub/efi-stub-helper.c b/drivers/firmware/efi/libstub/efi-stub-helper.c
index 8e43eb3..798f37e 100644
--- a/drivers/firmware/efi/libstub/efi-stub-helper.c
+++ b/drivers/firmware/efi/libstub/efi-stub-helper.c
@@ -250,80 +250,84 @@ static efi_status_t efi_measure_tagged_event(unsigned long load_addr,
 					     enum efistub_event_type event)
 {
 	static efi_guid_t tcg2_guid = EFI_TCG2_PROTOCOL_GUID;
-	union {
-		efi_status_t
-		(__efiapi *hash_log_extend_event)(void *, u64, efi_physical_addr_t,
-						  u64, const union efistub_event *);
-		struct { u32 hash_log_extend_event; } mixed_mode;
-	} method;
+	static efi_guid_t cc_guid = EFI_CC_MEASUREMENT_PROTOCOL_GUID;
 	struct efistub_measured_event *evt __free(efi_pool) = NULL;
 	int size = struct_size(evt, tagged_event.tagged_event_data,
 			       events[event].event_data_len);
 	efi_tcg2_protocol_t *tcg2 = NULL;
-	union efistub_event ev;
+	efi_cc_protocol_t *cc = NULL;
+	efi_status_t ret = EFI_SUCCESS;
 	efi_status_t status;
-	void *protocol;
 
-	efi_bs_call(locate_protocol, &tcg2_guid, NULL, (void **)&tcg2);
+	if (efi_bs_call(locate_protocol, &tcg2_guid, NULL,
+			(void **)&tcg2) != EFI_SUCCESS)
+		tcg2 = NULL;
+	if (efi_bs_call(locate_protocol, &cc_guid, NULL,
+			(void **)&cc) != EFI_SUCCESS)
+		cc = NULL;
+	if (!tcg2 && !cc)
+		return EFI_UNSUPPORTED;
+
+	status = efi_bs_call(allocate_pool, EFI_LOADER_DATA, size,
+			     (void **)&evt);
+	if (status != EFI_SUCCESS) {
+		efi_warn("Failed to measure data for event %d: 0x%lx\n",
+			 event, status);
+		return status;
+	}
+
+	evt->tagged_event.tagged_event_id = events[event].event_id;
+	evt->tagged_event.tagged_event_data_size = events[event].event_data_len;
+	memcpy(evt->tagged_event.tagged_event_data, events[event].event_data,
+	       events[event].event_data_len);
+
 	if (tcg2) {
-		ev.tcg2_data = (struct efi_tcg2_event){
+		efi_tcg2_event_t *tcg2_ev = &evt->event_data.tcg2_data;
+
+		*tcg2_ev = (efi_tcg2_event_t){
 			.event_size			= size,
-			.event_header.header_size	= sizeof(ev.tcg2_data.event_header),
+			.event_header.header_size	= sizeof(tcg2_ev->event_header),
 			.event_header.header_version	= EFI_TCG2_EVENT_HEADER_VERSION,
 			.event_header.pcr_index		= events[event].pcr_index,
 			.event_header.event_type	= EV_EVENT_TAG,
 		};
-		protocol = tcg2;
-		method.hash_log_extend_event =
-			(void *)efi_table_attr(tcg2, hash_log_extend_event);
-	} else {
-		static efi_guid_t cc_guid = EFI_CC_MEASUREMENT_PROTOCOL_GUID;
-		efi_cc_protocol_t *cc = NULL;
 
-		efi_bs_call(locate_protocol, &cc_guid, NULL, (void **)&cc);
-		if (!cc)
-			return EFI_UNSUPPORTED;
+		status = efi_call_proto(tcg2, hash_log_extend_event, 0,
+					load_addr, load_size, tcg2_ev);
+		if (status != EFI_SUCCESS) {
+			efi_warn("Failed to measure data for event %d (TCG2): 0x%lx\n",
+				 event, status);
+			ret = status;
+		}
+	}
 
-		ev.cc_data = (struct efi_cc_event){
-			.event_size			= size,
-			.event_header.header_size	= sizeof(ev.cc_data.event_header),
-			.event_header.header_version	= EFI_CC_EVENT_HEADER_VERSION,
-			.event_header.event_type	= EV_EVENT_TAG,
-		};
+	if (cc) {
+		efi_cc_mr_index_t mr_index;
 
 		status = efi_call_proto(cc, map_pcr_to_mr_index,
-					events[event].pcr_index,
-					&ev.cc_data.event_header.mr_index);
-		if (status != EFI_SUCCESS)
-			goto fail;
-
-		protocol = cc;
-		method.hash_log_extend_event =
-			(void *)efi_table_attr(cc, hash_log_extend_event);
+					events[event].pcr_index, &mr_index);
+		if (status == EFI_SUCCESS) {
+			efi_cc_event_t *cc_ev = &evt->event_data.cc_data;
+
+			*cc_ev = (efi_cc_event_t){
+				.event_size			= size,
+				.event_header.header_size	= sizeof(cc_ev->event_header),
+				.event_header.header_version	= EFI_CC_EVENT_HEADER_VERSION,
+				.event_header.mr_index		= mr_index,
+				.event_header.event_type	= EV_EVENT_TAG,
+			};
+			status = efi_call_proto(cc, hash_log_extend_event, 0,
+						load_addr, load_size, cc_ev);
+		}
+		if (status != EFI_SUCCESS) {
+			efi_warn("Failed to measure data for event %d (CC): 0x%lx\n",
+				 event, status);
+			if (ret == EFI_SUCCESS)
+				ret = status;
+		}
 	}
 
-	status = efi_bs_call(allocate_pool, EFI_LOADER_DATA, size, (void **)&evt);
-	if (status != EFI_SUCCESS)
-		goto fail;
-
-	*evt = (struct efistub_measured_event) {
-		.event_data			     = ev,
-		.tagged_event.tagged_event_id	     = events[event].event_id,
-		.tagged_event.tagged_event_data_size = events[event].event_data_len,
-	};
-
-	memcpy(evt->tagged_event.tagged_event_data, events[event].event_data,
-	       events[event].event_data_len);
-
-	status = efi_fn_call(&method, hash_log_extend_event, protocol, 0,
-			     load_addr, load_size, &evt->event_data);
-
-	if (status == EFI_SUCCESS)
-		return EFI_SUCCESS;
-
-fail:
-	efi_warn("Failed to measure data for event %d: 0x%lx\n", event, status);
-	return status;
+	return ret;
 }
 
 /*
-- 
2.53.0

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
