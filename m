Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218605;
	b=UEKYbBAMqxkYBhIATteCdAFTtashnAGWvZ7goG66bsW1/QBuWeycKMUaRoVyRLpOLKEf
	 e7CKRQEAIu/gKsrfK73SfuVjJqc841twyWLk+2rPXSuklM35cuWWF7SxkKz/JNe+gwR1/
	 Hlpya3W0+K9a7kGHJ2AxwrFKN6I4KXUb+E9vslHW7AeMPPUOqOkYlKerxxLsluYwZqpTT
	 PBEKTOxmXGokyKt5BZjLfq1kG2KqkT8Y6reTfhC7qc0ErAYFYn2Wdn1vLrxA5KK5keuOU
	 uihZckBareDVb4XartdX2iv1wUp483JxQoZXzDUQPsHYWZXvRTe7t6CyFNdlbLr+rsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218605;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=XucIxDb3LM+RnKbiGCm4vKd8dRl2lJq26zkDyoyGKVc=;
	b=zfpNj/ZQHb6EmPoAS1b6l8WDyXNFqpf2RZ2mDZPquzhgxwkfg0t0DDuAFxuxYDwCp2Ji
	 s0q16H2k+6vJjnUebKEZGHu4eNRAAk93MdgB6Yo/s1kmUlPrzPoiAEB5sD2xt2eLqRzjy
	 /Fu5oFwScwSd2DA9CwDGw1Azzs6xpnFcmu+N0oGkC2iPzzRqzfBNDEG+AYFbe39Sfyk3m
	 SG9Rw2BDhGolGH3B50kjg+hku2ggUriUDoY1aWKyPro9bSx5jl47WuSO8ef3xiwu6fOme
	 3tKbrWZ5t4ANr24dhybhI7cZcLS8ulZs3Z9si3mOsHIx7Ljxn9m0dCi4/7ayfgIChDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=fejes.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CD2606A31A
	for <perfbook@vger.kernel.org>; Fri, 25 Dec 2026 17:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=fejes.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2286431f8f.0
        for <perfbook@vger.kernel.org>; Fri, 25 Dec 2026 09:10:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218604; x=1798823404;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XucIxDb3LM+RnKbiGCm4vKd8dRl2lJq26zkDyoyGKVc=;
        b=fbKprc8k3hkZZCoRnwfE6LMenYtMpqAI0e4NSl2C1LJCdFbJQ+c1AC727ONZcG1lFP
         xyE7dXEggYnfBNR/Ja0J6dCsVvGs3zE6ySFRl6vTh7pB5ugND3mZGbzC5KGo/B17HAex
         /kNyT7LmJsykiCFHtFZn+WlECrVTfEUxBgDDTvvFlMp0SejyM3YI+SsxIw24/vco7zv7
         sMg0E5Q90fjlSoNctIKCYYLkTt0fA5KxDYMHS1N8GP0GmriXgTJUv8WfIqBga4nf0eFb
         mqTzdHPvVA3CMOIRkZQHx9Z03espCH8+nKF0PL2ahVbSfhaBSTma08NuYbqHgMqnh9Sk
         PlVw==
X-Forwarded-Encrypted: i=1; AL+hErGHmlQQRrEA93gZa4mi/bjJDO0lBhV3kVUhQmpiKGMTUZqL6EQK5dv1WaNEuUIzr5bKIs+Xo5YOIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhKcxg42ZGp4oBdSg5y9mENn6GDl2bg1Tv3xlKmyII/KvjZ58O
	g0ZsiSkTmgeB+TsboeN3jsJT/Q1/qle8X1h59CY9AoL1UpHSlCTg8p0fi71my03p
X-Gm-Gg: AZFdTZfi1X9vQ7GdqWuHQxy8WJhbuwQxUSehszIW6umpZj23qrjghsETtuLajTZvtAN
	N2dwqRz3TLpr7cOTvSE1/YCIhzCj52afo6mEXkKBkUWimz6UtXntxGJ4lIAmjzPM2prugL0hlRr
	Qff8KSuQdfyoewIEOyRS5xtogDseD4nnX+tqN0YwAEndQRxm34IOUwUmeiV8SA1BNFQQqZg4WKP
	1JOne2X1yaq8b+wqnzk/AfJvAMc3cZoolVdENzMJOTNFPdRRfyyvrwEgskD/DZJKhb3GGxo/Vi3
	HWEVjzbn0sZiLpJDgqI9DkI7KU9W8aQs7vaPyVe69ZolMszhd5ds6AamVx1oOkNxR1gutefQ939
	8AftwN0ctH4pvAIJzItrBFJEfCiXokxet63apLR1B0PjoDui88Rc1WriL8G1eeJwJvSRV/OoO8X
	mncTsMfZxW0A7OkA1Xk3CxYgDhvQ4aItwL50XFBsQ8l84CXW4B0El1Qv8h3Pbh3pJwGHdIpl3AJ
	d1t/ag4gOrTPZEt8EizNRtrG/cilVly9MuqQJjo3HL3U7Aoo8ha/NTsWRJ4KFCFr9kb+YzyXNA1
	5Pm+zi58f3CQruRpxSAvLp/rqU7gq8PwRXOg+QYYwCdysPs6/sZfHlJssDxIQaHuK+X8Dcl3ZOR
	a6tZa8aUVHf0CT6sRchNbv5uHMVGj1XbgcrrKKTQJoRU7Hxkby7WgMvU8G99XsCbnI6uUvGbfwQ
	GQ7pMop7vUE58fTicBORUZZvkFBHo1itB+vQT9YBDdrMCCM3mvAaTZqHQ+JZ9HBMnxBXo3RTPM7
	OUUgs6W
X-Received: by 2002:a5d:618c:0:b0:4ef:ec52:521c with SMTP id ffacd0b85a97d-4f00dee9facmr19392497f8f.31.1798218603649;
        Fri, 25 Dec 2026 09:10:03 -0800 (PST)
Received: from [192.168.1.159] (1F2EF4F4.nat.pool.telekom.hu. [31.46.244.244])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm19069467f8f.28.2026.12.25.09.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:10:02 -0800 (PST)
Message-ID: <face915bfa87bdb22fd5ac9380cae563b21915fa.camel@fejes.dev>
Subject: Re: [RFC PATCH 0/7] Add reflowable HTML and EPUB3 build target
From: Fejes Ferenc <ferenc@fejes.dev>
To: Akira Yokosawa <akiyks@gmail.com>, perfbook@vger.kernel.org
Cc: "Paul E . McKenney" <paulmck@kernel.org>, Leonardo Bras
	 <leobras.c@gmail.com>
Date: Fri, 25 Dec 2026 18:10:01 +0100
In-Reply-To: <e2a3a6ea-5fa7-4072-9377-d29ca3886415@gmail.com>
References: <20261115210138.229034-1-ferenc@fejes.dev>
		 <e2a3a6ea-5fa7-4072-9377-d29ca3886415@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2-1 
X-Mailing-List: perfbook@vger.kernel.org
List-Id: <perfbook.vger.kernel.org>
List-Post: <mailto:perfbook@vger.kernel.org>
List-Help: <mailto:perfbook+help@vger.kernel.org>
List-Subscribe: <mailto:perfbook+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:perfbook+unsubscribe@vger.kernel.org>
List-Owner: <mailto:perfbook+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Akira,

On Sun, 2026-11-29 at 17:57 +0900, Akira Yokosawa wrote:
> Hi,
>=20
> On Sun, 15 Nov 2026 22:01:31 +0100, Ferenc Fejes wrote:
> > Hi!
> >=20
> > This RFC series adds experimental reflowable EPUB3 and HTML build
> > targets
> > ("make epub", "make epub-endnotes", and "make html") derived from
> > the
> > ebook-size variant via TeX Live's lwarp package and Pandoc, without
> > modifying any of the book's existing .tex or .sty files.
> >=20
> > Overview of the pipeline:
> >=20
> > - reflow.ltx hooks into the generated perfbook-epub.tex wrapper to
> > adapt
> > =C2=A0 print-oriented macros, listings, tables, figures, equations,
> > footnotes,
> > =C2=A0 Quick Quizzes, and cross-references for HTML/EPUB output.
> > - Makefile stages SVG figures in parallel under epub-figs/ and
> > invokes
> > =C2=A0 utilities/runlwarp.sh to run lwarp, render math SVGs via lwarpmk=
,
> > =C2=A0 package the chapter-split EPUB3 with Pandoc, and run structural
> > =C2=A0 validation checks (plus epubcheck when installed).
> > - utilities/epub-fixhtml.pl and utilities/epub.css perform post-
> > Pandoc
> > =C2=A0 XHTML/SVG/CSS adjustments tested in KOReader and Foliate,
> > including
> > =C2=A0 EPUB3 popup footnotes and Quick Quiz answers (and a plain endnot=
e
> > =C2=A0 variant in perfbook-endnotes.epub for readers without popup
> > support).
> >=20
> > This is an RFC so I would be happy to hear ideas how I can improve
> > this
> > experiment. Few things:
> >=20
> > 1. Does this non-invasive lwarp + Pandoc approach look acceptable
> > for
> > =C2=A0=C2=A0 maintaining experimental EPUB support alongside the PDF bu=
ilds?
> > 2. Is it worth keeping both perfbook.epub (popup footnotes/quizzes)
> > and
> > =C2=A0=C2=A0 perfbook-endnotes.epub (linked chapter endnotes), or would=
 a
> > single
> > =C2=A0=C2=A0 target be preferable?
> > 3. Are the Dockerfile package additions and non-blocking GitLab CI
> > job
> > =C2=A0=C2=A0 (allow_failure: true) aligned with how you would like this
> > tested?
> >=20
> > AI: This RFC generated by language models and I verified the result
> > on
> > my physical epub reader and on Linux in Foliate and KOReader epub
> > readers. I used several models and refined the set for months, and
> > with
> > the latest and greatest frontier I was unable to trim ot further.
> > The downside
> > of this work is that I cannot tell with full confidence this is the
> > simplest form. With more knowledge it might be improved further.
> >=20
> > I tried three approach to get to a working epub target:
> > - tex4ht: it required heavy modifications of the already existing
> > LaTeX
> > =C2=A0 source so I abandoned this approach. After aroung 2k LoC change
> > it was
> > =C2=A0 able to produce a reasonable HTML and ePUB, but it was too
> > intrusive
> > =C2=A0 for my taste
> > - lwrap (this one): this felt the best and required the least
> > change
> > =C2=A0 compared to the upstream. It hooks into the build flow in the
> > right
> > =C2=A0 spot so no changes required in the upstream LaTeX code
> > - LateXML: this is what arXiv uses to compile the paper sources to
> > HTML
> > =C2=A0 and they improve it in quite a fast pace. This target was
> > intrusive
> > =C2=A0 and a reasonable looking output required many small changes in
> > the
> > =C2=A0 upstream source and what worse, in the LateXML toolchain. I
> > abandoned
> > =C2=A0 this approach as well
> > These trials executed 2-3 months ago, and lwrap was the winner, but
> > models might improved since making LateXML feasible. In the past
> > months
> > I only improved the lwrap based approach, resulting this RFC.
> >=20
>=20

Sorry for replying late and thanks for the feedback!

> So, I have tried EPUB output for a while with the Books app on
> iPad and iPhone.
>=20
> With the screen size of iPad, most (> 90%) of (virtual) pages look
> reasonably good.=C2=A0 As you said elsewhere, code snippets with long
> lines
> and large/wide tables are hard to read.
>=20
> I like the way footnotes and Quick Quiz Answers are popped up. :-)
>=20

I'm glad this worked on your device too! Right now I use big font sizes
, leaving pretty much no screen estate to popups, thats why I
experimenting with the classic go-to style QQ answers too.=20

> A couple of concerns:
>=20
> =C2=A0 1. "fvextra" and "cleveref".
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 perfbook has experienced occasional regressions =
caused by these
> =C2=A0=C2=A0=C2=A0=C2=A0 packages' incompatibility with LaTeX releases si=
nce 2024.
> =C2=A0=C2=A0=C2=A0=C2=A0 We have replaced cleveref with zref-clever. See =
commit
> =C2=A0=C2=A0=C2=A0=C2=A0 1bc3abddbf59 ("Stop using "cleveref" with LaTeX2=
e <2024-11-01>
> =C2=A0=C2=A0=C2=A0=C2=A0 and later").
> =C2=A0=C2=A0=C2=A0=C2=A0 With regard to fvextra, I have a patch set ready=
 to be merged
> for
> =C2=A0=C2=A0=C2=A0=C2=A0 getting rid of it and its local hotfix (fixfvext=
ra.ltx).
> =C2=A0=C2=A0=C2=A0=C2=A0 No auto-wrapping in code snippets any more.
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 It looks like your reflow.ltx assumes both of th=
em.=C2=A0 What is
> your
> =C2=A0=C2=A0=C2=A0=C2=A0 prospect of their stability going forward?

Thanks for the pointer, I was unaware of the zref-clever commit.

I don't want to depend on either package. For v2, reflow.ltx no longer
uses cleveref: HTML/EPUB builds use the same zref-clever setup as the
PDF. lwarp has no zref-clever support, so this needs a small shim in
reflow.ltx.

I also saw your "Stop using fvextra" patch, thanks for keeping the EPUB
build working there. I have a prototype that builds without fvextra on
top of it, so please go ahead with the merge. I will then send the
reflow.ltx change, and the perfbook-epub_html exception in RFC v2 and
fixfvextra.ltx can go away.

The remaining risk is lwarp itself: reflow.ltx patches some of its
internals, so lwarp or LaTeX updates may break the EPUB build from time
to time. I don't have good solution for this :-(

>=20
> =C2=A0 2. Future changes in the preamble.
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 There are rooms for improvements in PDF.=C2=A0 S=
uch improvements may
> =C2=A0=C2=A0=C2=A0=C2=A0 accompany changes in package usage and macro def=
inition and can
> =C2=A0=C2=A0=C2=A0=C2=A0 break HTML/EPUB builds without prior notice.
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 Can we rely on you in resolving such issues?

I try my best. Hopefully the PDF improvements will rarely break the
EPUB target, but if thats the case I'm willing to spend my time and LLM
tokens to fix them best-effort.
P
lease don't let EPUB hold back PDF improvements. Just CC me when
something breaks and I will fix it. It should stay non-blocking in CI.

>=20
> Thanks, Akira

Best,
Ferenc
