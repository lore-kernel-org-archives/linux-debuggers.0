Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843433;
	b=1PHg7+p2zYkZ3z26mIZUfc3xD1nk8/wkrO0H4dPAmp3JFEwTOAnDiTC6mUor3QHb0wOu
	 3f6+najNg5hTE/aRBoeA57RM3pNvFcKDxZ6XBWJdM9Vo9M39PmZ7aifK/Mik89eDPtxHw
	 iIpyjCgZ9/ArGXG4wZawCjOXo9rSDds1Lw4TeKo0EhV9lf86gQqAS6/JdnN6+BjVkVT4m
	 udfxv5JWDREq41TPxKKANzeb6Sl9LXRim3lFtGLrJOZ3nKnwIiEIMlUpzV/xgb+j+DAi+
	 4lVeLJ2oX33DziU3jvj4A3I/xVyAY9dUzmf49u6Hz8gcvGfV60mnRB5uurj5VixDWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843433;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UC9cHh+ZiW1z+tpk7njYnvfq2PbPazuKFtZ5GX9l6yI=;
	b=VN2S2ryDEdZjfVTkY1hzrQxlUby9Rg1C2UqXQutt2iZGXhq+sx0MaHYgQyyaCz0ZzqJS
	 Kskd9ivhmgD+dc9reTw+MkWOJeUsAaYgaenjwqnu1ul6EgTDgEQvx7eNa8LOGaL3DgTbr
	 BO6TFZdEIWUPEVp5oIsBr3HUKfsMBOFS29CyC68eKV4hosS458MYRDemT9nlnjR97iyHb
	 jcuuNqOEoO4IECFjyzuOTzHq5omZuUbx5vQ/GL+Bp1NHj94H0z88FRl8bliDG6G2uFems
	 Hg4X6HeDcWHF592tvGgXF9V4w9riRynJQmUtiaYnnHoxDS0EtMleihsbJdJFUCBtlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJqwcpYm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14BA606A334;
	Wed,  9 Dec 2026 19:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJqwcpYm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E9F1F00A07;
	Wed,  9 Dec 2026 19:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843433;
	bh=UC9cHh+ZiW1z+tpk7njYnvfq2PbPazuKFtZ5GX9l6yI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OJqwcpYmCSqDKE63Vey5k8UYTDsLCN+1+NTFFKpuWeuuNQTjiYrk0gBQHcSRS9AQy
	 3BH2wDEyUIo4myjH4AaHAqFESKWQh7IQvxan32jkVukqffbqeabUeKg5BbDyqTqsbZ
	 QbiDLg94Cv9/KnXBA2uoZRWC2ng4U9mkj+54YDilgi1CZN9Vbgjcrl0q81y+22B+i5
	 DCqO4+OjGE8kCfXfbqxBDT8DF50LWVdPtd6z2/ME9zCA2yZpGEKfg5KI1E/z2XKREf
	 EeW0D8mRMnjsNsRniAodCEFFMvJwSwtOtuYAL+iCR3NrFquPNxujw3CMtiriQ3MfqA
	 52Q+RgEbUfFNQ==
Message-ID: <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
Date: Wed, 9 Dec 2026 20:10:28 +0100
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Content-Language: en-US
To: Aveline Noir <jm5905938@gmail.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, linux-mm@kvack.org,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-kernel@vger.kernel.org,
 Omar Sandoval <osandov@osandov.com>, ye.liu@linux.dev,
 linux-debuggers@vger.kernel.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 18:46, Aveline Noir wrote:
> Add a drgn script, show_hugetlb_resv.py, to show where HugeTLB
> reservations are held in a live kernel or vmcore.
> 
> HugePages_Rsvd in /proc/meminfo only reports the global reservation
> count for the default huge page size. It cannot show which files,
> private mappings or hugetlbfs mounts hold those reservations, or whether
> a subpool is below its minimum.

The "below its minimum" part was a kernel bug, not a normal state, right?

> The script walks those objects per huge page size, compares their
> reservations with resv_huge_pages, and checks subpool minima separately.
> It reads internal hugetlb and hugetlbfs structures, so keeping it in
> tools/mm/ lets it be updated alongside them.
> 
> Find private mappings through the hugetlbfs inode's i_mmap tree so the
> scan skips unrelated VMAs. Probe the target kernel layout for dentry
> aliases, VMA flag bits, reservation maps and subpool pointers so the
> same script can read older vmcores.
> 
> Usage:
> 
>   drgn -c vmcore -s vmlinux tools/mm/show_hugetlb_resv.py [--json]
>   drgn -k tools/mm/show_hugetlb_resv.py [--json]
> 
> Output from a vmcore taken before commit e4949a80f3b0 ("mm/hugetlb: fix
> subpool minimum reservation rollback"). All three reserved pages are
> attributed, but the mount is one page below its four-page minimum:
> 
>   source=dump status=mismatch (counts in huge pages)
> 
>   2048 KiB: nr_huge_pages=4 free_huge_pages=4 resv_huge_pages=3
>     inode_resv=3 private_resv=0 mounted_resv=0
>     attributed=3 unattributed=+0 resv_floor=4 floor_shortfall=1
>     sb=0xff11000004000000 path='/huge' min_hpages=4 rsv_hpages=0
>       min_shortfall=1 used_hpages=3
>       ino=191 name='a' resv_map_pages=3 instantiated=0 outstanding=3
> 
> With the fix applied, the same test leaves rsv_hpages=1 and no
> min_shortfall.

Will it be still useful in practice now that the bug has been fixed?

> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---

From v2:

> v2 follows Vlastimil's suggestion and detects the target kernel layout
> from the available struct fields and constants. On older kernels, it
> falls back to the legacy VMA flag masks, reads the reservation map from
> the inode mapping, and reads the subpool pointer from the tail page.
Which I'd say makes it a better fit for drng contrib directory, as we
discussed on v1?

> As suggested by Sashiko, v3 finds private reservation owners by walking
> each hugetlbfs inode's i_mmap tree and reads file names through
> d_u.d_alias on older kernels.
> 
> Tested with drgn 0.3.0 on x86-64 QEMU vmcores from 5.14 through
> 7.4-rc1+ and live (-k) on a 7.4-rc1+ guest. GPT-6.2 Astra assisted
> with the testing.
> 
> Looking forward to your comments.
> 
> Previous version
> https://lore.kernel.org/r/20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com
> ---
>  MAINTAINERS                   |   5 +
>  tools/mm/show_hugetlb_resv.py | 513 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 518 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5c06967640fd..ca997da3210c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12353,6 +12353,11 @@ F:	drivers/power/supply/huawei-gaokun-battery.c
>  F:	drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
>  F:	include/linux/platform_data/huawei-gaokun-ec.h
>  
> +HUGETLB RESERVATION DEBUG SCRIPT
> +M:	Aveline Noir <jm5905938@gmail.com>
> +S:	Maintained
> +F:	tools/mm/show_hugetlb_resv.py

Yeah I don't think we add maintainers for single tool/ entries, sorry.

> +
>  HUGETLB SUBSYSTEM
>  M:	Muchun Song <muchun.song@linux.dev>
>  M:	Oscar Salvador <osalvador@suse.de>
