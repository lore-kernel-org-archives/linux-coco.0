Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926278;
	b=x6kKkLt65wihEPPBJkCd4DcpwoqonjkdILgJk9j9h+dqy2dTtsaUFGhYyk1gLQCdjoql
	 shmz1f/3dm7guOHOrAK1bmI+l6bngnFnuPMfyyMZ9eOWTgDUERhdoF7lH0olddfx0aAvW
	 tDIPJyaZMKdJs2RfNA+FqyRY+bsFR/A5b6Zt6QIrquxBelpxG0e1MHM92/GEfiT2H3RF0
	 3+121EmDb1vVHvCBz1EmT2vpb50Zc/daK+DiEAz5lyczus0wqE6vCKJL95G6RrYgCNIqR
	 mu3cC/6GPo7H00o4iUU2k8kQpRZOwoo+JGn+/WwQRD6hxUVbrRmVHVwN66nbw29Lx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926278;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=6umytudPuNSLFU4rLlEldT6tki4p9tDmWDlmSJ/fhZc=;
	b=K+Ikx1Uuo7733hiw7EUxvzDjyMlZq4y2boQ0Kz+ToPPEOsWdPWwyYd12hwMPxtdcZAwB
	 Xj6yOe/Dj2wpKaITcjGDVv0qARE/0j+9F5t+pVdb68x+ebKoybZ7QzFQjC2o1vxP3k+Jc
	 dNQKPKxaokwKc3dSlIcgvtwTcyp84SM+qExYp0a2AOOkS3kjzpSG750WgeFbvnGa4kjmz
	 7gwIYeGipMauYCpX7WMnJHcp9g+4wr923BcO7n6VxsIlsW+EMpiTTBGVpTWtDgxgNHKab
	 xo7ozHtHsjmkewz4iwXHBpe8M7o2psBudW32ERm1/Xsa7R4AxQcc8sxx6wGIMstIp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0069E606A334;
	Tue, 22 Dec 2026 07:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0069E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eecf44aa7d07d771b04.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:f44a:a7d0:7d77:1b04])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 6C3F71C8316;
	Tue, 22 Dec 2026 08:57:51 +0100 (CET)
Date: Tue, 22 Dec 2026 08:57:50 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: COCONUT-SVSM Development Release v2026.12-devel
Message-ID: <ayotfqL9v4pM0F3K@8bytes.org>
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi,

I am happy to announce the final COCONUT-SVSM development release of 2026! The
v2026.12-devel release is tagged and pushed out. It marks the end of a year
that brought really good progress to the project. The release contains 103
commits, with 17 merges and 86 non-merge commits. The highlights of this
release are:

	* Linux-compatible filesystem calls. SVSM now uses Linux syscall
	  numbers and conventions for 'openat', 'mkdirat', 'unlinkat',
	  'getdents64', 'lseek', and 'ftruncate'. RAMFS gains atomic appends, a
	  64 MiB per-file limit, and a 255-byte filename limit.

	* Fixed per-CPU mappings. Fixed slots replace the former 1 GiB per-CPU
	  mapping region, with dedicated windows for temporary 4 KiB and 2 MiB
	  mappings.  This marks the end of the ongoing per-CPU infrastructure
	  rework.

	* More reliable SEV-SNP memory handling. Firmware startup uses 2 MiB
	  pages for validation where possible and checks all firmware memory
	  for overlap with the kernel.

	* SVSM now resumes incomplete GHCB page-state changes. It restores
	  private page validation after a failed transition to shared memory,
	  and fixes a race in guest vCPU deletion.

	* Dependency and verification updates. Updated virtfw-varstore fixes an
	  unexpected UEFI “reset or continue” prompt. The release also updates
	  serde_json and ecdsa to patched versions and moves fixed formal
	  verification with Verus.

My personal highlight of the year was that COCONUT-SVSM is now feature complete
for the SVSM mode of operation. With support for persistent vTPM state it
offers runtime attestation and persistent key storage to CVMs.

We also made good progress towards an upstream virtualization stack that can
host COCONUT-SVSM. The KVM Planes patches are on their way to be merged
upstream, although there remains quite some work to do to make it happen next
year.

Overall I am very happy and like to congratulate and thank the community for
everything that we achieved this year! Take some time to relax and see you all
refreshed in 2027.

Happy holidays!

-Joerg

Carlos López (18):
      kernel: cpu/percpu: make PerCpuKey::new() unsafe
      kernel: cpu/percpu: store the GS relocation delta in the per-CPU header
      kernel: address: add Address::saturating_sub()
      kernel: utils/memory_region: fix sign-extension for lower end half addresses
      kernel: utils/memory_region: add MemoryRegion::page_align()
      kernel: boot_params: fix guest memory map region size
      kernel: mm/validate: remove unused validate_mapped_region()
      bootimg: include the IDT page in the boot image
      kernel: platform/snp_fw: use rmp_grant_guest_access()
      kernel: utils/memory_region: derive PartialEq and Eq for MemoryRegion
      kernel: platform/snp_fw: add merge_regions()
      kernel: platform/snp_fw: validate firmware memory through the platform
      kernel: platform/snp_fw: factor out svsm_validated_fw_regions()
      kernel: platform/snp_fw: validate guest memory map with other firmware memory
      kernel: platform/snp_fw: check all firmware memory against kernel region
      kernel: platform/snp_fw: grant access to firmware memory in a single pass
      kernel: sev/utils: add rmp_grant_guest_access_page()
      kernel: platform/snp_fw: prepare firmware memory in 2 MiB pages

Joerg Roedel (21):
      deps: Update pin-project-lite to 0.2.19
      kernel/mm: Restore validation after a failed shared page transition
      kernel/protocols: Check VMSA registration under the delete lock
      deps: Update ecdsa to 0.17.1
      kernel/mm: Add a shared kernel VMR for bulk mappings
      kernel/boot: Move bulk boot buffers to the shared kernel VMR
      kernel/mm: Copy guest buffers through one temporary page at a time
      kernel/mm: Make temporary mapping page sizes explicit
      kernel/mm: Replace per-CPU virtual ranges with fixed mapping slots
      kernel/task: Initialize task stacks through per-CPU mappings
      kernel/task: Attach CPU-local mappings from the initial page table
      kernel/cpu: Use GS-backed shared state in runtime callers
      kernel/percpu: Give each linker section copy a fixed address
      kernel/sev: Map guest VMSA and CAA at CPU-indexed addresses
      kernel/percpu: Implement try_this_cpu() with readiness flag
      kernel/smp: Move CPU startup operations into CpuLaunch
      kernel/mm: Remove the per-CPU VMR and PerCpu
      kernel/smp: Release the AP launch box after initialization
      kernel/mm: Validate physical ranges when constructing mappings
      kernel/mm: Define the per-CPU virtual layout in one place
      COCONUT-SVSM Release 2026.12-devel

Jörg Rödel (14):
      Upgrade Verus to 11-29-2026 (#1283)
      deps: Update pin-project-lite to 0.2.19 (#1286)
      kernel: cpu/percpu: simplify `PerCpuKey` accesses (#1269)
      kernel: utils/memory_region: fix sign-extension for lower end half addresses (#1287)
      workspace: update serde_json to 1.0.157 (#1296)
      kernel: syscall: follow the Linux ABI for the file system calls (#1284)
      doc: fix broken intra-doc links (#1303)
      kernel: platform/snp_fw: simplify firmware page validation (#1265)
      kernel: Fix SharedBox rollback and the vCPU deletion race (#1297)
      CODEOWNERS: Update Stefano Garzarella's email address (#1309)
      scripts/check-spdx: skip TCG TPM configuration files (#1307)
      Kernel/ghcb: Check PSC errors reported through SW_EXITINFO2 (#1248)
      CONTRIBUTING.md: clarify the scope of a pull request (#1306)
      kernel/mm: Replace the per-CPU VMR with fixed mappings (#1285)

Luigi Leonardi (2):
      cargo: update virtfw-varstore and virtfw-libefi
      global: fix broken intra-doc links

Mahmoud Nagy Adam (33):
      kernel: fs: free the pages of a failed ramfs allocation
      kernel: fs: limit the size of a file
      kernel: syscall: follow Linux lseek()
      kernel: fs: let truncate extend a ramfs file
      kernel: syscall: follow Linux ftruncate()
      kernel: fs: report the kind of entry a path got wrong
      kernel: fs: add lookup_root()
      kernel: fs: add create_file_root()
      kernel: fs: add atomic appending
      kernel: fs: add the directory of an FsObj
      kernel: mm: report a user path longer than PATH_MAX as its own error
      kernel: syscall: follow Linux for I/O on a directory
      kernel: syscall: follow Linux openat()
      kernel: fs: remove the seek functions that limit the offset
      syscall: open directories with openat()
      kernel: syscall: remove the opendir system call
      kernel: syscall: follow Linux mkdirat()
      kernel: syscall: follow Linux unlinkat()
      kernel: syscall: remove the rmdir system call
      kernel: fs: keep the position of a directory object under a lock
      kernel: fs: add the position accessors of a directory object
      kernel: fs: let lseek() work on a directory
      syscall: add the header of a getdents64 record
      syscall: remove the file size of a directory entry
      kernel: fs: remove the position and size of an FsObj
      kernel: syscall: follow Linux getdents64()
      kernel: syscall: add the legacy open, mkdir, rmdir and unlink calls
      kernel: fs: limit the length of a name
      kernel: syscall: follow Linux for paths that end with a slash
      kernel: syscall: support SEEK_DATA and SEEK_HOLE in lseek()
      kernel: fs: lock the entries and the position of a directory together
      kernel: fs: list a directory again when seeking to its start
      syscall: move the Linux system calls to class0

Oliver Steffen (2):
      workspace: update serde_json to 1.0.157
      CI: run apt update

Stefano Garzarella (6):
      CI: run apt update (#1300)
      cargo: bump virtfw-varstore (#1277)
      deps: Update ecdsa to 0.17.1 (#1304)
      scripts/check-spdx: skip TCG TPM configuration files
      CONTRIBUTING.md: clarify the scope of a pull request
      CODEOWNERS: Update Stefano Garzarella's email address

Ziqiao Zhou (6):
      verus: add a tighter requirement for bool::then in get_virt_offset
      verus: Fix proofs that broke due to upgrade to Z3 4.16.0
      verus: Upgrade to 11-29-2026 version.
      verus: fix nonlinear arithmetic proof timeouts
      verus: speed up arithmetic proofs with vstd lemmas
      scripts/vinstall: fix the z3 installation missing.

sidneychang (1):
      sev/ghcb: Retry incomplete PSC requests

