Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219831;
	b=S9O21mcEeOLjry8aFrakhdpxkKG/vhk7q6gFs7rY5kDrlbbEbxKYsWvDF9FhvFk7V1iD
	 /YJVihWn2ayXSWiyEGtqMQ4NPlYWmGp7I3RfM5o1tzmqyyjW2/teORa1d/ktU/uYxi2ii
	 WdWWa7F4HYha5SSNJTuSg2nfPkiV4C29E+WCPpl2HOEhgqnW5zTXjmAJM8pbJlTC7ONu/
	 vLVX/wjUQlSpH6LhD6cRmqMkmJFUzG9mCUnxDfHfJEatrUIeGFYMS+6ouohVuIJxJASDa
	 2R9Jch7bGMljuworkN8iHmUuiUOQSje2wQ963Pa2E/PdRTiH84HkXhAsQtCi+uh0xwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Q86wjp2RV0Ns4t9YD/xODI32zgxyTvxSH5YbGl++UF8=;
	b=0d4i2CQJtW6UoM8wNRjhzArBd12DvS/DecwsJcdR4M3kbK8sGW98mFEAM/T18AYUL1kV
	 RBgRvDTOCdnIfRXPGWzmj10V5Jb0+zcNQxVVBox3HxnjL3I5bFQH4Yqhf8HN/cNbj1fOI
	 0936cTKRReNMY6Yw1I3D8BVcl4mP1kOBMrt7hYsPCT226aAgWOnV/ZQfSk8sdgyZ+w6Qx
	 YHxnty7VH/kgKAuSyo5iAuCOCeqhFIDgmO7jah6OUO1adV4n3CDOx6okPnW6kwbYiVA6C
	 DfBE5oP8eq2E38hbdoepGwJHLCMhq0t9f0aUfPu35eUiqMMLhkKWL2mQAAaWAHqyL1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bdJ7p+Xl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.47
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010047.outbound.protection.outlook.com [52.101.56.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E2F606A31A
	for <linux-coco@lists.linux.dev>; Wed,  2 Dec 2026 13:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bdJ7p+Xl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WHBib7Z9k0zVedxbu9eoEuJt1kHVaLD9DaZSAmAu4EfeO6kZ9/1YMOfSgxIrQZYXU+MV9Cck3EEu2ncFWiCltnVLGHYpnIhJLk7/dISkBuN61IbHdvkurvqVCNYdeS3w4nzu0ukq7Xurwa2UkdysprJEPkS2Q24nnn9AU1EWgqOFkMs/fBi+ysmxN3dQknDVDkYNUWInthulNUJ/L1y8hguDShlOXokh5GN+5vXTOJVvO+bDjRM2W/XuClyKw0pM6yT8QDvc7ixFM7jX05ynkZezkF/+ct2JjvP2U/tLHaleMICje3Opr9ZqHAf+nCw4j4OIJqsgrOn2z/TTG5CnfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q86wjp2RV0Ns4t9YD/xODI32zgxyTvxSH5YbGl++UF8=;
 b=A7qCDEbp7hGa1pctlv+Vn0dLxW7FznDraSldxWA6286MqpfIDVA25iUnkzgj9H1/xiwhEnB7Fpa8ow1Sd7rRJAOn26bvQtRln8vn2ZUKG1yKhhelJ5Sr01yBLUJZR9kyhLLD/L73IaG0OACjbh0ND2VPMVmNtN1KPrcg8aHOReu9XyeqGr7YaTxNSc65uTGJcONz6FifWcyZMthhJCUgq3pMAdr6dQDbfVtQ3fOgQ6rZo0TpLg4QOnmGeaCbSZVEqcI9k6/7l1gtfd/c1B0RqLdWgbtxok17OmjP7HPwcrV7BldISF6hLtSEYMSBY93cnL/mStqYPbFNPyL3yL86wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q86wjp2RV0Ns4t9YD/xODI32zgxyTvxSH5YbGl++UF8=;
 b=bdJ7p+Xlz/7kCtCk2AkvUSxJtuJ675LR5Z8wrJ7bmjcSCjjhvlTe/kKIsr3JzJptplH9UukJSH6H+nFVRhZZA1gL3aVAPTf6/MR7L3RaTVB6oQJtGs7FQQrqIMAA1lX4tQ+b92Hy1z1Z8mpswwjN6SdKhATzQShxvRT+tWMKEQnpSvFPjwQFBjL0Ftv8LO3Hp+a5m5oT8K1Nvq66HABKi8oOIWVeIkjEYSBMgJ9Ffwb1SXJCOso1w232tZoylTc1bPvvQa9pc/1iVdxIXFhlfpcdlQv9+8EMggVuTDFNqD5AyjWpF/Rfok2XIcSIjKol3bPCvgkuAlRP9xVU8vh7/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH7PR12MB5975.namprd12.prod.outlook.com
 (2603:10b6:510:1da::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:57:06 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:57:06 +0000
Date: Wed, 2 Dec 2026 09:57:05 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Lukas Wunner <lukas@wunner.de>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH 1/2] MAINTAINERS: Update TSM file coverage and repository
Message-ID: <20261202135705.GA868208@nvidia.com>
References: <20261116075420.76205-1-aneesh.kumar@kernel.org>
 <d3ddb1a9-51d5-474c-8dd1-b52865b880ba@amd.com>
 <yq5a4id5bec9.fsf@kernel.org>
 <2a158114-4d2d-453d-9d3f-e84795766ebc@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2a158114-4d2d-453d-9d3f-e84795766ebc@amd.com>
X-ClientProxiedBy: YT4PR01CA0266.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:109::14) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: linux-coco@lists.linux.dev
List-Id: <linux-coco.lists.linux.dev>
List-Post: <mailto:linux-coco@lists.linux.dev>
List-Help: <mailto:linux-coco+help@lists.linux.dev>
List-Subscribe: <mailto:linux-coco+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-coco+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-coco+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH7PR12MB5975:EE_
X-MS-Office365-Filtering-Correlation-Id: c72e8790-3b98-4a2b-637c-08df507c266b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	dCoRXpfbgA5Tm3i9Gjy4Up8wV38QLDTA5mSgoAVyQ+FaUB2c7HVHuTwhYPUVtwKZDN7lp9+FFjCBh3YF91+gBJlbZszWHnRMDEdcq9F7jspIwuLaEfJdL5XmBWXR+/sDiZruK1GJEoZ+vOlKP38CPWVC6myQDMct3dubj5+kviZTN/4Y2KY8aciPiXovgLSXkD7xoPEuM+V9/Y8MahKGMPKAxKXaz1iyXl00r7rW57iY9FAMdRmmkUSFRDx99r4kzkFJYc3rn5lp1dv2Vz3PkPUPJV95JWZWfqq7FE5DjCcJgwx1wrqR2GB2gGY2H6BcUOzJi8QM1+nMJBTpSbGsvkiIk4DLjplfyRFF8+vc9DskFWzoPygJEgMoEgOmFliIfxDdYdGHYeOl1hAlXL5gMWAtSPgd3kSNG7hu/GEFEXb+mZ05jWjCEPI+67z7XgmW7ihY+eEsun7w7SDfzcIYgXoHtmFqH8O8UH3uRqL0WDOGCB/ehquV8MtngidOhwjaWyXZVnm+hB9RwCPHXUJbcfxIU+4ZpWIaZ1YDQYD6OdbcOZioFoXiefyvCwaMXEJWQzHKIse1njYqlaHb1KZzwXF9Vf8ybNO8mUYp2lblO8kT3XPl2aRDODLC4GAgSXcJTVvmkFGYPRKY+Qe/Awd8V7QmwzFhijXuW8VqgJ8Nuss=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YFxw+/ArHUqPqAR4kGCizC0D7Zlt7DcEs3n/P7PClRoNvV3VKRv8jrNx2MCj?=
 =?us-ascii?Q?GFTr2VqWm+zxZNihe1+4iYuXoQnUynoNS9xiW0594gKykGRElDED/OnDv8nZ?=
 =?us-ascii?Q?VXpmMAOZalgw5db0pjXNEv64YklaDosFlKTvBixV39ySDlq9udrEBY7t420j?=
 =?us-ascii?Q?aKDK86tSlz5VisYTK4RmHpfz1RWIvmKR5qg1NyOfdx0nHtNB/n9En2zZgiPB?=
 =?us-ascii?Q?7PH9gYE65QVZHcC8f1n7qhaqWC1/hNdokLI4FFSf5nLLbush/wCuW/4w3UFH?=
 =?us-ascii?Q?OYPxOJEwlNd6y/LZprr1DUGoxyuvjeY84zIRuCkE9VZ2nRpcQW53GEfRJEEo?=
 =?us-ascii?Q?FShR9ykxiFNrT9s613VZmuD298zc8s3ycrFDMzjj8Z9OGCMDoDlvIutNezAR?=
 =?us-ascii?Q?Idb7g/2sdkNL91YamyWXANiTyC+qs/Vky3Zc7QuYv4/kV06GaOW8Mh5BVJem?=
 =?us-ascii?Q?xpONchD9ZdkmFGhHYPlzVxnwBFsG9UEYbFg0DL6gByiMaM01bqMJ6l71bG3R?=
 =?us-ascii?Q?YBvKO++t48vAaBsiLZeTvlrTPeFCwfPmSL2CyZDv6edw+aWHgLKb3sM2q9Yv?=
 =?us-ascii?Q?JttQcWnjkwo3dJMCzzvAU7KXwT1KcVEwahJjqw9k5EzdJTBgRqlBNPX/T5tn?=
 =?us-ascii?Q?SAQZx3UygmPX2Aw3uGKSnCTUmSfJlGsuq1+B/gRPPiP2WFAqs8GD8queazvb?=
 =?us-ascii?Q?JzTQW1JR9qRXli8zYUmY+5ap60g5Ns0gDPtHz9oH2s/hFRgI9CJoPy2J0cEm?=
 =?us-ascii?Q?z+W2xn5F+BPf86VtsDzREEL0PRcLkcvGNDI+otC+RISCjcPiebJsKSRtN5HL?=
 =?us-ascii?Q?4t4NTog6jWSzZoOtxC8cGtoeS1Ewq2xtF7bjLIJBdiM/z+vwcdu+vLJjiZmx?=
 =?us-ascii?Q?oF8QSh3vZSo9RRlksA8FFdixuQU/Fbe/u3/dDTll9/UqM+pyp4a7IwoIS1SE?=
 =?us-ascii?Q?4MorDv4RY8t9fQQOzbu5NFOC69eSssPGJL8V01mIsuQVXnf5Bg5V4GVG5JYi?=
 =?us-ascii?Q?cSejyuijqQFu6BWL4aEn6K6eMjgmu5f5lKT/TiXwZB3hZNhV2Srdj+FVQMNs?=
 =?us-ascii?Q?JDTOqkCRRxsNSIx5OYO3eWoc+znhQxLI0ufUpfdZ7tPH/acq9jSaToHCSB4L?=
 =?us-ascii?Q?ZMSQw2yAHvWk/ludoMfTEy2Ma9eQvNviZ/KzzOKYiFTjOAkH3Ar03pr1udrT?=
 =?us-ascii?Q?HNZcSUx+YD+v1g6XAD/cHusegI9D4PTs41F6lUCbVfpVXlRQ/pBBjD2a9BAR?=
 =?us-ascii?Q?N7TI+D6HegUDqUv7pIlE5rs+SvMTCmPBgZC8+5hOaL8NlP5QuQRyIBh1EvHQ?=
 =?us-ascii?Q?nl0vmDZ8smCKvthPvBqCLavTzyRb4cmuw9PrFaf9n8nv71Q/brz7b7j1MQTh?=
 =?us-ascii?Q?MVbDhgb1A8tpISTkC9qxWzs5BZfL8A+YJE+2Mj+/AuLf95CRN/OWyWUtYKFO?=
 =?us-ascii?Q?CjYC5zXmiax3fHns0uGO1J96mXF+1wIVoeX3zbQQuuyuI437Dm9f3/oheIp+?=
 =?us-ascii?Q?AeeH6XaBVAi+Ha6eIHLQdTGafbK05a8V512l38YGq5FnwMKuSSVViv8Qy6dx?=
 =?us-ascii?Q?5HMzW8a26Vsmb05zZSbLa3aITCwCSdIg37tSYpYSxTo99Nd0KLCt4/pTdtQC?=
 =?us-ascii?Q?jfy6mWz2SWAJFpwG5SEvnvRKdKCcnShZWpte6YF7sGz0xxx/4E5sd1r+yL/w?=
 =?us-ascii?Q?rJfWifGfrgCC3xrr1bepj1QS++ejuWsuftsKGcVFc7VHgyjW?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c72e8790-3b98-4a2b-637c-08df507c266b
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:57:06.1630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K5du3+dYNHcvky7zzJks3m2Cshg+Jn5dh6zqkb45EitsB8Dv+YLXfQUeo4QdNcB3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5975

On Wed, Dec 02, 2026 at 04:23:32PM +1100, Alexey Kardashevskiy wrote:
> On 25/11/26 17:43, Aneesh Kumar K.V wrote:
> > Alexey Kardashevskiy <aik@amd.com> writes:
> > 
> > > On 16/11/26 18:54, Aneesh Kumar K.V (Arm) wrote:
> > > > Add drivers/virt/coco/tsm-core.c and git repository to the TSM entry.
> > > > 
> > > > Cc: Alexey Kardashevskiy <aik@amd.com>
> > > > Cc: Jason Gunthorpe <jgg@nvidia.com>
> > > > Cc: Lukas Wunner <lukas@wunner.de>
> > > > Cc: linux-coco@lists.linux.dev
> > > > Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > > > ---
> > > >    MAINTAINERS | 2 ++
> > > >    1 file changed, 2 insertions(+)
> > > > 
> > > > diff --git a/MAINTAINERS b/MAINTAINERS
> > > > index ccbcdc0799b9..720fe907885b 100644
> > > > --- a/MAINTAINERS
> > > > +++ b/MAINTAINERS
> > > > @@ -28545,11 +28545,13 @@ M:	Jason Gunthorpe <jgg@nvidia.com>
> > > >    R:	Lukas Wunner <lukas@wunner.de>
> > > >    L:	linux-coco@lists.linux.dev
> > > >    S:	Maintained
> > > > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
> > > >    F:	Documentation/ABI/testing/configfs-tsm-report
> > > >    F:	Documentation/driver-api/coco/
> > > >    F:	Documentation/driver-api/pci/tsm.rst
> > > >    F:	drivers/pci/tsm.c
> > > >    F:	drivers/virt/coco/guest/
> > > > +F:	drivers/virt/coco/tsm-core.c
> > > >    F:	include/linux/*tsm*.h
> > > >    F:	samples/tsm-mr/
> > > 
> > > 
> > > I wonder if we can/should also do this now?
> > > 
> > > +F:     drivers/crypto/ccp/sev-dev-tsm.c
> > > +F:     drivers/crypto/ccp/sev-dev-tio.*
> > > 
> > 
> > I guess we need an Acked-by from the crypto maintainers before I can add
> > this in the next iteration of the patch?
> 
> We need, and I've trying to reach out to them but no luck so far :-/

And yet the patch is already merged ?

Oh well, I think it will be temporary, I want you to move that code
out of drivers/crypto as soon as we have better places to put it.

Half will go in drivers/attestation/amd/??? and half will go in
drivers/???/tsm/amd/??? I guess.

Move is probably the wrong word, delete and completely rewrite :(

Jason
