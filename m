Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229216;
	b=gkvVyzVvt0V1it2C5qE6PaSPTCdZ5uF1RymLPhrDX2VWis8fgRQ1BasqnigiwIWaZxZl
	 fzjO084HO472HQN3IadS+JslSpU/PMH83WaGZURjIRWRm/OBF6pEgJROR7keqoduYOJt7
	 b4FRR8JuQ7G4SVCEvGrlgK0pMUL1VidktaGIfhnuVxpjBCoN6DwcMYXcacg7NPgw3lyKU
	 zJmLKdxBtBRtcBZQ6mazUsKSLoHf34SXkmNmdMfk2n0RRN2Noxb/68GtDReAm5PVUcwNd
	 f6h5Mii2Bt3rdUSh8XVzdPOKd0eKMCuFR0j02RItedMmddX2xEiqctpr6ARTWTWUFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229216;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=l4M38E68wHCe+6J0Vx67kl8xiFjlBFJs/D4X+7O4I7c=;
	b=SlpsP2dy87Ajt8rtIVOSb6kpursNAH0vG4n47cT3QmEDOpP1IseuaOMWedFVpQraZ1W3
	 m9LYU2FZSa1aNvAbuWowh7g1RBWvGuxK7tvTVW6QnfdheCfkK3EABC8GLXDUICK0+T2w2
	 LOU33Bf1dUb3Kyt2cLgTSODWpj5JdO8QSY/Z5hnLjPxXzcUR5qAPrKRrA71z6yHLvyT8p
	 aBu6nJVuY3Puieqq8LxzAn3dRxJXv0MlsfLxgqlXLtbht7QJwSXkrfQs7HtqX7L/gnxqD
	 fkioeRHoUKj4XhfdZ6IQ9Qu7nAVrtKZIZ9L5we+AAfrCUTadGeGAEAgo59JRcOs7F7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lI5qVPxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75505606A31A
	for <perfbook@vger.kernel.org>; Fri, 25 Dec 2026 20:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lI5qVPxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A8C1F000D9;
	Fri, 25 Dec 2026 20:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229216;
	bh=l4M38E68wHCe+6J0Vx67kl8xiFjlBFJs/D4X+7O4I7c=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=lI5qVPxBSxZKZLJ/ua4muW4+aqNEN87p5Q13i00tR0X1g7C1XarRSK/xT6VYTXgng
	 lPpi9BM4Fpp1fRA0yIEKKT2Mkl8DhoOBF8V1aNmeCs76hT/6gitGdL1G4AafZsjdI8
	 2QXt6cbSEjgne9D1CKvYU5glUsHjhlG9ziVbPpBgrMP9Cyt8M34kqeNhTwNWA9kA+k
	 8xS0r0UdjZp+gZCRyVAxyNuKVwbftRaRtM9JjMqgu79qalnKRLBzDN+f9yFankr9Uh
	 7olpxu6S6Tbyj4/rQjIkLMIKhxaPLoCJx5eKAKxcrhzsc6nAED27BQGxYG1ZGhrZJi
	 NNkt7C503iHxg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 05812CE091F; Fri, 25 Dec 2026 12:06:56 -0800 (PST)
Date: Fri, 25 Dec 2026 12:06:55 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Fejes Ferenc <ferenc@fejes.dev>
Cc: Akira Yokosawa <akiyks@gmail.com>, perfbook@vger.kernel.org,
	Leonardo Bras <leobras.c@gmail.com>
Subject: Re: [RFC PATCH 0/7] Add reflowable HTML and EPUB3 build target
Message-ID: <56c75971-320b-48ff-991b-90ac5c66641f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261115210138.229034-1-ferenc@fejes.dev>
 <e2a3a6ea-5fa7-4072-9377-d29ca3886415@gmail.com>
 <face915bfa87bdb22fd5ac9380cae563b21915fa.camel@fejes.dev>
X-Mailing-List: perfbook@vger.kernel.org
List-Id: <perfbook.vger.kernel.org>
List-Post: <mailto:perfbook@vger.kernel.org>
List-Help: <mailto:perfbook+help@vger.kernel.org>
List-Subscribe: <mailto:perfbook+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:perfbook+unsubscribe@vger.kernel.org>
List-Owner: <mailto:perfbook+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <face915bfa87bdb22fd5ac9380cae563b21915fa.camel@fejes.dev>

On Fri, Dec 25, 2026 at 06:10:01PM +0100, Fejes Ferenc wrote:
> Hi Akira,
> 
> On Sun, 2026-11-29 at 17:57 +0900, Akira Yokosawa wrote:
> > Hi,
> > 
> > On Sun, 15 Nov 2026 22:01:31 +0100, Ferenc Fejes wrote:
> > > Hi!
> > > 
> > > This RFC series adds experimental reflowable EPUB3 and HTML build
> > > targets
> > > ("make epub", "make epub-endnotes", and "make html") derived from
> > > the
> > > ebook-size variant via TeX Live's lwarp package and Pandoc, without
> > > modifying any of the book's existing .tex or .sty files.
> > > 
> > > Overview of the pipeline:
> > > 
> > > - reflow.ltx hooks into the generated perfbook-epub.tex wrapper to
> > > adapt
> > >   print-oriented macros, listings, tables, figures, equations,
> > > footnotes,
> > >   Quick Quizzes, and cross-references for HTML/EPUB output.
> > > - Makefile stages SVG figures in parallel under epub-figs/ and
> > > invokes
> > >   utilities/runlwarp.sh to run lwarp, render math SVGs via lwarpmk,
> > >   package the chapter-split EPUB3 with Pandoc, and run structural
> > >   validation checks (plus epubcheck when installed).
> > > - utilities/epub-fixhtml.pl and utilities/epub.css perform post-
> > > Pandoc
> > >   XHTML/SVG/CSS adjustments tested in KOReader and Foliate,
> > > including
> > >   EPUB3 popup footnotes and Quick Quiz answers (and a plain endnote
> > >   variant in perfbook-endnotes.epub for readers without popup
> > > support).
> > > 
> > > This is an RFC so I would be happy to hear ideas how I can improve
> > > this
> > > experiment. Few things:
> > > 
> > > 1. Does this non-invasive lwarp + Pandoc approach look acceptable
> > > for
> > >    maintaining experimental EPUB support alongside the PDF builds?
> > > 2. Is it worth keeping both perfbook.epub (popup footnotes/quizzes)
> > > and
> > >    perfbook-endnotes.epub (linked chapter endnotes), or would a
> > > single
> > >    target be preferable?
> > > 3. Are the Dockerfile package additions and non-blocking GitLab CI
> > > job
> > >    (allow_failure: true) aligned with how you would like this
> > > tested?
> > > 
> > > AI: This RFC generated by language models and I verified the result
> > > on
> > > my physical epub reader and on Linux in Foliate and KOReader epub
> > > readers. I used several models and refined the set for months, and
> > > with
> > > the latest and greatest frontier I was unable to trim ot further.
> > > The downside
> > > of this work is that I cannot tell with full confidence this is the
> > > simplest form. With more knowledge it might be improved further.
> > > 
> > > I tried three approach to get to a working epub target:
> > > - tex4ht: it required heavy modifications of the already existing
> > > LaTeX
> > >   source so I abandoned this approach. After aroung 2k LoC change
> > > it was
> > >   able to produce a reasonable HTML and ePUB, but it was too
> > > intrusive
> > >   for my taste
> > > - lwrap (this one): this felt the best and required the least
> > > change
> > >   compared to the upstream. It hooks into the build flow in the
> > > right
> > >   spot so no changes required in the upstream LaTeX code
> > > - LateXML: this is what arXiv uses to compile the paper sources to
> > > HTML
> > >   and they improve it in quite a fast pace. This target was
> > > intrusive
> > >   and a reasonable looking output required many small changes in
> > > the
> > >   upstream source and what worse, in the LateXML toolchain. I
> > > abandoned
> > >   this approach as well
> > > These trials executed 2-3 months ago, and lwrap was the winner, but
> > > models might improved since making LateXML feasible. In the past
> > > months
> > > I only improved the lwrap based approach, resulting this RFC.
> > > 
> > 
> 
> Sorry for replying late and thanks for the feedback!
> 
> > So, I have tried EPUB output for a while with the Books app on
> > iPad and iPhone.
> > 
> > With the screen size of iPad, most (> 90%) of (virtual) pages look
> > reasonably good.  As you said elsewhere, code snippets with long
> > lines
> > and large/wide tables are hard to read.
> > 
> > I like the way footnotes and Quick Quiz Answers are popped up. :-)
> > 
> 
> I'm glad this worked on your device too! Right now I use big font sizes
> , leaving pretty much no screen estate to popups, thats why I
> experimenting with the classic go-to style QQ answers too. 
> 
> > A couple of concerns:
> > 
> >   1. "fvextra" and "cleveref".
> > 
> >      perfbook has experienced occasional regressions caused by these
> >      packages' incompatibility with LaTeX releases since 2024.
> >      We have replaced cleveref with zref-clever. See commit
> >      1bc3abddbf59 ("Stop using "cleveref" with LaTeX2e <2024-11-01>
> >      and later").
> >      With regard to fvextra, I have a patch set ready to be merged
> > for
> >      getting rid of it and its local hotfix (fixfvextra.ltx).
> >      No auto-wrapping in code snippets any more.
> > 
> >      It looks like your reflow.ltx assumes both of them.  What is
> > your
> >      prospect of their stability going forward?
> 
> Thanks for the pointer, I was unaware of the zref-clever commit.
> 
> I don't want to depend on either package. For v2, reflow.ltx no longer
> uses cleveref: HTML/EPUB builds use the same zref-clever setup as the
> PDF. lwarp has no zref-clever support, so this needs a small shim in
> reflow.ltx.
> 
> I also saw your "Stop using fvextra" patch, thanks for keeping the EPUB
> build working there. I have a prototype that builds without fvextra on
> top of it, so please go ahead with the merge. I will then send the
> reflow.ltx change, and the perfbook-epub_html exception in RFC v2 and
> fixfvextra.ltx can go away.
> 
> The remaining risk is lwarp itself: reflow.ltx patches some of its
> internals, so lwarp or LaTeX updates may break the EPUB build from time
> to time. I don't have good solution for this :-(
> 
> > 
> >   2. Future changes in the preamble.
> > 
> >      There are rooms for improvements in PDF.  Such improvements may
> >      accompany changes in package usage and macro definition and can
> >      break HTML/EPUB builds without prior notice.
> > 
> >      Can we rely on you in resolving such issues?
> 
> I try my best. Hopefully the PDF improvements will rarely break the
> EPUB target, but if thats the case I'm willing to spend my time and LLM
> tokens to fix them best-effort.
> P
> lease don't let EPUB hold back PDF improvements. Just CC me when
> something breaks and I will fix it. It should stay non-blocking in CI.

Thank you all for your work on this!!!

							Thanx, Paul
