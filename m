Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968974;
	b=D32PFOSnXf4xReZkcFGAo/p0Rhb4iwVk0SkwYgAfzlsJtLNlMlTJJpAqcb4rKGKrpdmq
	 YUS18MUNx88wbfLWv/YjTiOTtrPQfZKHtF4m4Q84Z5jtHG9olNfMdZDYBi5mZM4WOo1W7
	 EHKkW6w9Vk+yRmCZrV1HVoI2lSnjVvOougIxA63SiqWp5YBtsaG2bnWT35hsxgUFhcjDL
	 IN30m2P6L3HEMmlBHK+ZUH/zTMD1SLYI/yELcefx1eq7l95fztgnDGQbus/aeZ8KUZvyJ
	 vPJ/dzItLz6GSXxHRwJgWvPVhBoOcrVVDehwYUeypPfN6giRnv5MyObHf35EVDqEd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
	b=g/Ka4icwgq5n3JVwl3H8Q6KBYGmEukAafoA7pHI6H5b+8bTsMR9Kv1eVGAndFq5i/ccT
	 YpUPKTloqN7lVlVsKFI46WxeV3eBYrEtTCt4IPfwhkfnM9bBPECnd+Bi/3+s7C2YYjVbb
	 cY7M5tnYCzl4NgUZWV8nQyjbvXi93we6rCH19WhOCjpqWnmIK0VIXQomdJifn2ruWJJKz
	 zUQ03RAD0eCZVWzZivYqAcdPKSS/1b+cnO+IqeAFfySCfSpH2lNIA5Ra6JUFjmadVOLwF
	 rPgJZKNzF+/PxrOdiXsXDZFvm3OhchMwTP70+3m5aYdde4CHOujtASckIB/grM6xafQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=osandov.com;
	spf=none smtp.mailfrom=osandov.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kBLEr/tC";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5EE606A325
	for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 06:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5EE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=osandov.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=osandov.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kBLEr/tC
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso60034a91.3
        for <linux-debuggers@vger.kernel.org>; Thu, 10 Dec 2026 22:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796968973; x=1797573773; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=kBLEr/tCRq8KbrMf7Qg98SkODCr9cSzxJDULjUzod4WPT43wJcPsDrFc+Qgc3ZyyZn
         jISiEfcDy64Fzl/i/CMMWF1UOaneiHQUAlOx4oEYuy+u//mOU9ecKbHcKME5z6zv/AFS
         i2U0BoW/Rx24htXuB446OkTCZz9Xg1wzKAv9HoE5wQ9SQB+vg7qTmCNvgytLfMK8LHbQ
         qhparFtDYvjB6FTEWSmF7regSnX24PzWcOmNfbo8FN/qL7N0SZcN6DCWbj5eFD8kufDj
         qlK1tsD0HoMX4sEu7fUFLL4MOu1QpfBTNXg4ieEuplb5wZ/AZIq1LcBPq+llTqpAr313
         NcVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968973; x=1797573773;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=TjUycEW+F+FryajFRqoFwomjrjWba8FW8Xw8D3Il6Xt3YVVIc8aTNiUWVgPEztv0Os
         /g0b7/a5e0zDczel+HlFQs3GP0hS3nT+7+2KWHdb/hItMd4tTRci5lARfS47Nxgrx2KZ
         jYNVZOFImRMmE4ROvFZ3Pq8cu/o5GjXyBAhTRTKUt5H0ktU4t4pOx+sgJ29eT+lV2sih
         wGN0ef2sP1crCkfCJKsSZ3TiQEtLhco46SdDsMPx6ShP4l5vihQcCeMVjveHgf3ede9W
         DuzdErM6FNVO32JUvZY1Kx3B7vw6DvSg3M0OMDPJVIpsCcSUC/4LDtEehGnf75Ns16Qt
         bdzA==
X-Forwarded-Encrypted: i=1; AL+hErEcSNlhLYYdhKtqYEGgNH0HYW+kLXz7kfo13rhcNsKTookEuSLP0J58Ew9HSNUAJtwVmU5Bz8XIIsIiXleTha0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcx6y/EOccZpaJB6DFXR/z933LItniKEfWx/YLwQnjyqIqzrhs
	+1DIlHwIDNpdsTJzpbRgAwIgrrN+ZlglWjVbbgA0rQINxeOlsuQxLgko6/9QZ+MuuCE=
X-Gm-Gg: AZFdTZfvQdSxHn4w3UoLw/zK14hMq1a3zTofHIST99EFVd4b7PRNoQH1MpyOulPEZJY
	8yaRjArc2HbFt3LQk/xHzZFWA9axm6HyuqKHs5V0GGKzBPor/zsVNtjzPUvJj8LvS27EC3MIPPG
	3NOTWzDyBm0VtwfwquHQaZs+ouqUYttMkdKod1zXzMSWjXPUVW1ZIo0t6T5/lK+5x/tcmvDXW9b
	WowY41XjyGvhm0UI3dLNhOW7LpzCuKoBB4qoK6SGK+RKtWNn9sAqYgy0BY+kz22OlR80UUlLBz9
	IR2Gdxueu16GAxeGF5SEc9pq+mO/OxOtSodsfBFW+izRri/LFtpssfn51ehMfBJ+zH+69FSL0BN
	kqS1RNgR8OKHpf63QkbpRJxriBH0HNacw8tV4TQYlWp9BKYfe2P2X/YpvogaOK317eJqxyjjg2X
	AdMEl/kq5gkBIOg6K0cbj9AAxFVvONkzuP4LIozeiuUSnba86ODMOBg9ZHb6csJLraGdB0GT9sj
	lY0G3vBpM3Uro2Tglvxw0/YOJZsjIpyLYUuYFUxewLlY2sTPkeGuyRejn6D7saSeySfqvVi+FrZ
	XJA6j6psCNKSl7+ERc3MG8vydLeR2KyiYn3mr8X3vlDVOO/+FU4fiJ4HfY31eKUZTeU858wcs+Q
	coPFfYhhyZNqDo/RIoV51aF3SWBV6e/qcr6OfOr9ck9y0MmHBImytEPpFoPuAhw==
X-Received: by 2002:a17:90b:1c02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b8ba9b66b2mr2177250a91.5.1796968973126;
        Thu, 10 Dec 2026 22:02:53 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net (c-67-185-21-237.hsd1.wa.comcast.net. [67.185.21.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm1659513a91.12.2026.12.10.22.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:02:52 -0800 (PST)
Date: Thu, 10 Dec 2026 22:02:51 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Ackerley Tng <ackerleytng@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zhao Li <enderaoelyther@gmail.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>,
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev,
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Message-ID: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
 <179687823067.2.17019287329055344427.b4-reply@b4>
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179687823067.2.17019287329055344427.b4-reply@b4>

On Thu, Dec 10, 2026 at 03:50:30PM +1100, Aveline Noir wrote:
> Hi Vlastimil,
> 
> On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:
> 
> > The "below its minimum" part was a kernel bug, not a normal state, right?
> 
> Right.
> 
> > Will it be still useful in practice now that the bug has been fixed?
> 
> I think so. Even when the count is right, it might be still handy to be
> able to tell which file or private mapping is holding the reservation.
> 
> > Which I'd say makes it a better fit for drng contrib directory, as we
> > discussed on v1?
> 
> That's the part I'm still unsure about... If only a handful of HugeTLB
> developers would use it, IMHO maybe it won't be a good fit for drgn too.

The bar for drgn's contrib directory is "it is relevant to drgn" and "it
has a short comment describing what it is, plus the mandatory
copyright/license stuff". So the considerations about how widely
applicable a script is aren't necessary there.

Thanks,
Omar
