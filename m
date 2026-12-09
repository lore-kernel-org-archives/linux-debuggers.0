Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796858081;
	b=BdAfvfkjmdQ7ZOKjC24wSr+D+eLMyecGu1XEdP05UPnVYtcnmhZbnX7WvSvhTo2IBVUX
	 oaD3c76Dmh0iDQcV3YPxnFRny+pd2d6EauVmAOz95G/M4lgVNO/rNdmM0MT9PHthjSGh3
	 cb2yeTiJPX399Rh4UTxS+pC3DwXDxTlITpPHZkDc6TS/og6oIVv6WrONdhGwryy5r5hty
	 Z2x/NsIyryE0rL+AKCFi0cywJzKRJFek+lrRFg/js4CrojHAGmxK0ylkXZ7A746gInx/e
	 YFKqYUSbY45n+SEz+AIlt4bSIo4cFQY+O7qfflRM6ahGaNsHZcda5ruMv8ckr9+Sjkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=I4LGHS60JEBAt79aUJH+PO+qhEAWMkHouv2Su2SZys3loM2XbdipyUlrxb82X7uXEwTM
	 7LewErbiCKTukoA5MLyowJEom2cLFPaiTk3l87Y9nDSIo2gxxizden0myNBx4w2QOkBLH
	 eEyaXOIANX4q4AGphY/PKt+m8gpEa/zpNdazXAXBjFo4anmmA56tac0WaF1IbQ779mVE9
	 7+1QpRP7XF5hjFBwN7y+r3r+WAMtMDyjMjXiWgXJDZHo/P0JIrWMhsYeRUQB+V6B0IPc1
	 /nfB8UyB023BnSvfgynvqHmn13QarQkkzD7GDYWQ73hgpIEFtoZAXKO/sOGzLCJBEOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=fail smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07AE606A327
	for <linux-debuggers@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07AE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so27281f8f.1
        for <linux-debuggers@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=Z42J0bqEF84iUM5YPF/RVsNWjNQuioU/EzvHvJDTuMpGNUae5O6sS4X7Kfl7gjHdaG
         4MbjLwBCGClr7CBLYql9GRzZ7+lRcy7hbeA0trRX3dMwL5w1ne2bMLrNSMEIBl+K4r3J
         Eb4683R/Ss77oox1ZcbctDLJi96Pn01TzC+06J4KQRpXMk2oT/HzIoTvObJavPAoYWm5
         iAp/r5jpPimzpwobUakJlHzcD9QO8UsIuBUw1TO3ZLplvKYU47e/cdrjhc50Y7CL3Ezw
         3waFCsmF06LikU2wIjTTLupl0Yzv9bluaGauUr/pmKuJS/7Z342jSACquKMTJEVSf5zI
         5xLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=3w4T4oFwiEYne7AZqJL5lOisyrxbwRNAgVX7yO14BRY=;
        b=mjq3Wvtg47VDoM4OSSxK3ox90B1IfbE9/V+uAR+ZQZXszJJ8VQV60fcRbPzm9AzvYC
         pIUTB61Pnt3Aq5WCKmonfXP+49+rOj7TuVeWkP7UfjOOiPc/wZho9sZW03/HTy33Jafe
         cxiRmiH4ZetSUoTNT96GUGW2+PO0Bw+pSZL5hdz9BcRERbDXfxZfADTwBgTmy7RMUz35
         JX1OUTIJwTaCN5OkPWPiPyyhJ6QT3ok06tlqyf43D2u0e5L3SxIffSLfhaCw6xSqr5aK
         jkFxakBLeRiDbp3r5QCRekU229eSvVVQyZnObAGz2hyHfPBW3Kcpzs81SAIxhrlvSXj+
         0fiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=03z8dcfY5z8iNY1cQXrvKikeQqHRsCIqeyDcy4ruOoMvYf5am99mvJUfakd6phOFW/
         Sx1ViHDkesRymdT++EY5J1ErHyBSmA3aXnxu4oU7cNCfbdlVf+Q5IrWLPMLbqFt2Dcsv
         CxeL/bmTCOJJhwx9/GRy42EOOld0uxxPePqcpTmGKMFF//v1Ky5XViRX6jCSIXN70E2h
         pUxpAvO6+KrVb0vTEIjJCstzsN28fQ7QuQdsJhwVocydIxXm2No4cfVqDrk8DQs8RH2r
         wMp1cJnrTzWoqcqBR2qIJEu1p3rKi7Z+cdnCF/P7wplbaemrj8F9qR6Gr7vEEAGJVEf2
         S++g==
X-Forwarded-Encrypted: i=1; AL+hErEEb/RMStt7iTcINq2CyYd21yS9qV2VQ46FEnEy8fytRJb1j62LlepiioW/kUSWxMnnCEpAZU1UkEj8MTJNSL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFEpgn5wU+NLEA6ZmfL+I9y5RnYkAu6lJla0fdOi4795oeBJFn
	F3Q+AUjxLZw3yjpICtVbXYGpmDdjoEpNPiK2ZKhAXjr/7svRTc+1SDZo2eNnLm1W9IOP5d2aTUy
	zGGAtYPuBR7DnF3j54ViShDKZVhpJF8I=
X-Gm-Gg: AZFdTZfZfIGs5LbfqfvG2S0fWU9MJHG5YOVzt4Bw7kouC0EB9PDQpy//9WMI8Qmfaqi
	7+uT92bhTqcryrsthS2RV3wTsaWlj9bB1g7myYcFXmM/CylS99y3pgDhw2wAL5Y1PZpRKDafZ45
	Cku9UDdXNiK+EaZFPRxMc0Djc1ZO5bzNfSnh+c9m/7oOiiIb+4JpMj8PmbFgMOVXgk0SNfLzYIS
	YG0FbBEv0aQ5WvQHrAssqXc8FlLa+6v7aGs5Fumf7nHR0NPFTDV9dfvW4UvIEAOp2bMei3zX9dV
	eF4Pmm/dJJcTO8oJknuQlLm1ET6OBQ37xHD9KBxwDHa4286Ok5mGW/atSUkN4X5goEBpTxSDHbG
	9sgwA2Aqo4TQpctOdt63WWwAkb8nOOAwDd7r/gjz4+2bdEZTjSqaqQIK1rCq+cH0EzojLhDJS/C
	8Wj0EeoSe284/ovZLXXTkZYNjx9AxNIJtpzFjd/kw=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-debuggers@vger.kernel.org
List-Id: <linux-debuggers.vger.kernel.org>
List-Post: <mailto:linux-debuggers@vger.kernel.org>
List-Help: <mailto:linux-debuggers+help@vger.kernel.org>
List-Subscribe: <mailto:linux-debuggers+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-debuggers+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-debuggers+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
