Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=a2iRNVD6MW6F+NPW+nLDDaqUFYEIgBKS9aSow8fIJf3Z2B79JVTeBX9YYBixEq0i13hV
	 9PQjVIiTlPZL9JzhDphdWbzp5i4SOhlJdchRePuW12viV3SHvqiYSu8WPevmhgI42h0ru
	 IXal62vR8fkxcvgx0E11GvARui+i+Xfrt+WNnvim57ERDQzcyOqYeSOdrV+EJZctjqCMb
	 3moriGqgY2rGuuECo6W1UIBsQ2h2/VpHdFTv1Gn9e4oR55IBBwQxzoUtWWaqEuY05NZJD
	 m0LBjrWEyFnPVc8J3fyNnB3Qf62Qit0Mzgntm4J2kvJaGo6vci8ZI3bs+9qS+kal/Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=BHH5NSaX4x9HWcSWYLG9/jnmUo9lz0pUXNb/DdSpkYL87Ems5hd2KC3xm+d0BNMSbgoq
	 bgtqrvGK6oHL2lXW4mz9ypsAqZHbFByiF7Zqs84vfuU+b6/V+F7ZT96PFNp/gaaAWixNh
	 AfXcMcos1ht+MEOcB9JXuWOOTolGRlXcRi+0StTvWPa47sc4H4dJxHj/jdftAiguBnMos
	 IVBHTQYXkddz1/FPueSWeY7lVfnNgq8gUbvUZWHm+Yi+dYR78UJon6Vt8E41A7PTiO1Rl
	 ONkoOJmUXUNgWVhkr6PUU3odpNzbGfgwZ6sDM/OVu6+MYi8O/+zekPqI8PN4Wykz/3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572EC606A33B
	for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572EC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso11030845e9.1
        for <linux-debuggers@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=lIljfvSABnzzx7kLQ/5TBFdTTybiO94FeKtQO4JZ2pIsMn48B62BCZaYyEkpBSYqxN
         mVX0hcm4bCQN5ZqtCjE+87qlQyTFTsxlQantvkLAHRl+UCP+n24VErSDCWwORGkghE/v
         K+cTyazoMgwkcI3A0Z3wBRFcFLRNPDkeSaPSnid5w5a1fxXuJkEf3pIw6HbXJOXOgO+t
         O7Dsq6GsfQkZ/c30OYsHuAQXqodQq4p0r7W/+cjq+sCx+k9QGyq+D2KCC6Dv+hHYIS9F
         wVgoNKyvhvFNGQqfJ+TqWzg5wDHUR0dpckJmo13oYzi/OVeAXrVBflO8C2edwDjv+JxR
         qttw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=43pM8dQawsVzgPt5Nl8eQjyi4HMBPieE9AWc4kHckqI=;
        b=KwGBQu8tDRImQbvxcCw+gdw94hapk8lpzYcon4NYVrfAKMPgeG857m5fGPk9cY85Hi
         VW93RBxZjkHswojruaGpe0fU8/Y12omVN+lqKmObUvSjn38V3yDr01h1uhzNYFrECjSS
         RwWMkjkIBfyDnkpA1QAiQbOIlmGtNxjtL8vmmsoRk50HD7+hlOQIhI3x5TKx8kriu2++
         JZBl95pDa4MMP4UAoDCcku8bvpwaMzEPa7xYFmweT23mLCw/HBe9XKYxA5XkpITqmYED
         eHmSOyIViWnnMUhe39qlGkMIjGV3mR3VfaKem3xlshaCqtU3NcWvn6S7IG9dYVNHaCdH
         YKmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=sDUBc6IAyCgVtqkDDu98Y8+D/jSn3fpJFkvKzPc49pgmsYFiVThOBuGSHlso8eGxhY
         ZUVcGSFv/9px4X5cpOhYwe644VkkH8KbjbNEn7gKc5YKJj7RKms0d+jHJejgVIBmyaGW
         YfNzH/q6IjMC9NzaqZw6LHVIDF5zLFj+hjj10P/TXvxGpRVlfeRkZskQFV6XY05UVWgJ
         UufvVhuDkrhCa3ZCDH1Xw4Cj5ThM1r3us9UEKym/KvVmk6gUFVVAsdTWao5FLvSI0+2W
         yf4ud/uQq139FJ2piNpbzE69/Dg4e/PHGzrFSAgPwqKC40+cBxGgt9rWLjT3Z3DxhtHx
         WnrQ==
X-Forwarded-Encrypted: i=1; AL+hErH/GanQXGcAtavzd8T95kfE6Sa1I0aVoXFvT/kNXHEig4VQbENaqZa2jj5sowJN4JWinpQMtyjSvpm1CsQ8s0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SBiEnEuw57+VU7fwbvqGOrVAAgaflFUn/GEBZsE7xsqIJKOhD
	04U63Mdc+tB6d6r8+i0gQsQ62MqBlGqxWlm2gk6Vo7r6AZ/Lu2bJA54Gg3Sx5nQlajyBJK1FrMA
	FQauaBzdasrPchYgNu5MyH9ivwUMrWFk=
X-Gm-Gg: AZFdTZfK1pjXFfVhSS31rkUM0BayGWJx4GOrlaGUJmeBIuXFJMD2MP6fwTjZN8DXCof
	aRRNv+5kzC2oBrLdGuPetKlqbdpAG3kVvC8ibpp1oZ32NVtk+WzWGHtRfa/FzCtbgO+QiV4DlUC
	zSB4+05sxYGihHOYTQyn2XYiXV6SX6UfSe6H2sjRhLysEisjBtNBsyH93OUu33ZEUQsZft/fY8d
	tpm0GR1A68N1bC/3qPIM4wuEqHw37I9D9kwZeIOIYctj+/VdQ98On+d6CwJKjnxdmtY+YEWEoJw
	s6r+th7lmAPne8vIH/LQXqDEo01aig7RUXNhaJaeubHWB6lNdbPXEYe3caoRK6sZzxSKg7rVagm
	8X0u0DcshCoDkK4ru2mGwq8Sl3Xj2Fcte5hXHKa69BCq+fBs12PVBqx04kOp9iVEA9+yqspBue0
	RYkQg4IOskhS2Lqd1KyLZC/sYeI43+ryVIvommKiQ=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
