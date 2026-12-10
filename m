Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862390;
	b=R0LJ0yYvgS/xUNoYsIxzRlYsOIFG+cGoJIzhJ6jxV0W2zYn9g7hPgbquNVoYm1n1HEB6
	 CZ5jwivfOotMPM3iQTxkpq2aKu8Gwd1T2zUGtgcqv96LNXz/EMXl44GPEl4qozNRRj9xE
	 ts2ijrO0NrR2+ClPxruUCvhf2bg3UvMotLb6u/ojUzyWElr/ici0cGRyToCm7ULBhnzyw
	 eQQzgVD78gB7ZOMorHc2G8bQ0cVn6O8esLYs2/4e3i5KHnc8/J8SbY8n1aP0nQ5eBiUgx
	 8oO4bDeIdYvQ0ssQrlg0qv83445BqtNggNE4uicSApY+1l4lDxcTNpYqP16OMy+l6mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
	b=tpmNPXebVCku/8dkUAEcFQyymTqkxaVkZx/eqxVuBtt4VqtC+8ZXHrfOqIj9mY+zqv94
	 wVcC1QttcxsaN4HhO/aO5siLHh1BgaqWVTi6mJuLUvaWNc49cO69ylrI3o0AdfzlT0YFi
	 coAHUm64BRAN6CMh78kaiKgUQAYq2BNvR1gx/btX+SzHPbG6unjMaRpuf/ZKEfDG2lHnl
	 doucZ2IP0jU0Q4bTh2ZOa8F1Ou9iEfVcPVTpqy7jEaLPAERRVNDh6OQko56r0EYA1K9Xm
	 03JjVvwiTmnArmwEfbDsSAPKPULxLyVNRSsZf8agcV10lvfwS4B5p3/8gLgJLzY5xWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE591606A329
	for <linux-debuggers@vger.kernel.org>; Thu, 10 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE591606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so851095e9.1
        for <linux-debuggers@vger.kernel.org>; Wed, 09 Dec 2026 16:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862388; cv=none;
        d=google.com; s=arc-20260327;
        b=jt3Z3gSGmLTinFk9CJmn7tXocJuYSLxmR+qr32ecN25fGLvyRAOwp5G3SCHq9AaY2O
         lhldAewp+LV/h3+XyvzCYSJG0mv/9/jiid8ftn16ZUpqsN7e0KDl4ymLmBCyrmP11uy8
         RUPT1Im5jaT0ekG6Rdcaur+lCIRSr920gbvoU7jmZWJPf53NnIK7lnQ8BIzVvEnUNmRc
         /tgNjTaPZK1IASGmnsMtI2lcLx/H6Tq9Gek/Afxe7P7ByqHt0tsJdk4Iopczx0Naam6K
         s4KGsde4z8B4i995Og46rtzCHi8Mwai3ZSOsb4m2NDnsQiv8G30/eccROfVAJRkP2Ymw
         7dTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        fh=zAePDHciQmNqN12PFHIU7Pm69GCwqW3jCat7bjLJtCE=;
        b=jm13pX+di3Vk1RCjlxKFXrYWaO6qfqt5HoLNP5ZCiPrDHlnhAw97X8OX7kqqMqYt83
         VZzkPQOzNJiHegrv5iXIJ9ySzXMUfoYboErUrHyDXBHSN41EbfUQg8qcVNW0GWmN4R4g
         w9HIhx84UdfIOcQ2Nw5i+intNM09/FqNJwZPbZ7wfljzb4GNHVXPjx5OJ0TtyKA+IUwM
         +e+jisLVEzzucmbxQdPhit80egOsPslIN834aIygQheC0Dh6lm6EzbNHwZXqXnmYz7xk
         9yIL7lhxGpf9AFOOqP4whXrzJ+ptYJ8lzd7l5Jw3P+y4MCGuLRRm9vHmR6s0YCuTs84t
         4Vhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862388; x=1797467188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=0RnLjTwB7hK3NGOFJk8q+9ilF+q+vnssICTlTUWp5UPvBPhDlwW6y90mZWjMLux/qb
         TepGpKrkHTNae02PxeXncsl/sI/As7/DYaK3BTYetJUfm0gn8w8rkN4NtEZvDu8VqSBY
         w3NGrw2ZtiWn3s95ON4rOpAme3YxA3iMREJ5yWUJ52wwjFIoH0Zvpc33biqFc1oeCmIc
         kBIQUJZPqMFedIAAQknBZG4DaT6ehdgSVNFuPMjiI+UOUK8OWAB02aVHDu23gz931kI0
         pDWE1SSCsw+aULBUYVTUF9ynBs7yXpoCj3ow+8yPNTZ7tJ0mRxXxDrCYLwfa+1AZpIfe
         nyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862388; x=1797467188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=rqB7d7oa4i/V+tho5Qf6MCRBRNxLf1Fa6lZxgXR7OQLs4By/vkzq4Aj2UtAxINYajg
         r4aTlccA8mSqzBDj1GpQJcp8oDlLafqz+hr4TdIfQvze+EJrMIMDx86HsJ4Zt7u0mPuq
         QXEj3bdvfOdRJyIgjJXs2a7G4Zxe6gChNxLo475vSTdDj1V3Q77I3DVK6s5bWks1fGjg
         F2sewbhYecEM4t6hyUSflksp4Ahv1rTljUDygM4gp2+ZdyajG4SZq/4zmzY/0iPSC4XC
         a2sALUMEyOCscLlAjr9LaVGaBa+Xp8VMdXd+7JeckRRZdwtEtw/rn+0vkq5ZpK+TuNEy
         lCEQ==
X-Forwarded-Encrypted: i=1; AL+hErFjE9Bs+2p3icaNujH2VqfZHGBVaqLAdFoIXHUjspN6msVoqKsFYrUrPNMytWoEyZ+S6Qg6yy8/2yj4oQXmyAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ge2PLqrYA6VEvdlSSbbA5VlAdjB2bdiMLMF5QMrn+ywnnnpgR
	bGm0eCt7jVhHJgPKrwsXPBGaeXxVR22b1XjsEhBHDQeiIOlp8ADEDuGEZl7tcPgkACvSyD1Ow28
	IOc5pgx/CoO124k14CBm0/w8tQAqxqRVkQQ==
X-Gm-Gg: AZFdTZeVDkI1QlycmEVAq5XtlLmqwQBuZ5MkmNNdwM0BzNH0saHIY7TTWve2jx585E9
	Cui1OdgDxv+aJPDD/XCjDGYRW5yn7vICYfY4kHJD7Jbc5F1EMwXWCBcmpHPjLh51g05/esQFZUy
	ZrhfQYQBot0rjiIA02LkqqpecXmOEqFujL39bK1QPWGpEI5JbxTFwTG/7ftOr7btm1SY8x4E+wh
	EYRpc8cQedGibG7cpea5Pu6E+X5EuHAB+5GKy5xYZm442kXevSa3LSpoRlNw1DmnlVKkigDaZ+g
	fxqPz8Jt9HLjvi1jjceelFbFHIT59TZrUAkGxctbuMgyjiBOUzgfcGS7tg/WFv3DBNe8E4vfhrY
	/QGnSp3gxl+f/tba3cADBcDvELMp9BkJ3Gs4MzMMY+9sYy29eFeQc6LcHsV0EuOIG9CMTI/8/gs
	MoDbMCVui/Spw7SlHZ5ptrk1ETUpMdKoo1J+5bJD8=
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bc0ed408dfmr60160455e9.10.1796862387971; Wed, 09 Dec 2026
 16:26:27 -0800 (PST)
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
 <87jyli3tda.fsf@oracle.com>
In-Reply-To: <87jyli3tda.fsf@oracle.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:26:16 -0800
X-Gm-Features: Aa3M54rAI8W6lsM1EYjBApgjRD6LHXAZ_t_hChrDmLj25oc9EDM1chcosSu6ZoQ
Message-ID: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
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

On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
<stephen.s.brennan@oracle.com> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@or=
acle.com> wrote:
> >> > Since this extra BTF data is not expected to be frequently used, we =
need
> >> > a way to have it enabled without costing much system memory. We use =
the
> >> > same tristate approach as was introduced for BTF inline call site in=
fo:
> >> > a new "vmlinux.global" sysfs file is created. The data itself can be
> >> > built-in, or built as a module which is loaded on demand.
> >>
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> I can't really speak to this. I'll let Alexei explain his reasoning.
> I'm willing to go either way maintainers prefer. At this point I have
> both approaches implemented and ready to share :)
>
> >> vmlinux.inline is loaded on demand already.
> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> >> The kernel code doesn't change, and the next kind of debug info can go
> >> there too.
> >>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >>
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.

user can at least enumerate all of them and have their type and
address. you can imagine situations where what you got is address and
you'd like to figure out which global variable it overlaps with (if
any).

also, why can't we encode CU path in DATASEC name or something along
those lines? or, you can have decl_tag attached to each VAR with
file:line info, or something.

all this is super custom convention, which is why having it in
separate vmlinux.globals would make it a bit more palatable, IMO

>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable
>
> Thanks,
> Stephen
>
> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> >> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> >> renamed. The diff doesn't do that.
> >>
> >> It replaces the whole series:
> >>
> >
> > [...]
