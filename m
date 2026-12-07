Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661672;
	b=BKE1zSOOfpsEtfzVm+rmlXmldcuf3SGNqNntcQssVhsSiayPJUCJXVMkALx7HwEqVHvm
	 2g1AdHP56gOHkO5bvPUCn2EJN+GuQZgctfRg1dqetSE2Q7GezmyIHTeTT4ggSRv8LDgn1
	 sTkgQPkFVm5xCnw0FdHtSjPDjMyQG96gRTVsD7QLPCJ1pBI1Rey2wnQe3WQ06r1cZuhIj
	 Or8Cf1KGv+CQ2plK4nGiFWjlKBCWdEkr53RPYOzFi3JR9Ehtjg/eSz/Io46AS32NxhEvQ
	 I45x6qzbMMMIuy2580LbE1uNwfjeqSLOt0uute97AqLmrQF+WOKwSH8WK5ag4TdPpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661672;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Kwt4MKaC/SXhslxR5MKIgf8mSRQLxzZU0lVjyPGSUII=;
	b=RMGqNAHkh0VDRpkCEF0GUSXr4hPC3OnaOJVM4a7+TvoRcz5ZoSVowTkb4hPfvjahS6It
	 BBzgU8yVR95uoERjYuXsBcXHCfzoHIQv6TWHIdm+p+WwQ+nnP0xSOYP6VwrVkrj2Y1/Tj
	 ChB0nrB61sC4TSzwoQqQMn8xQkQ8fHIEDm9IOPkAbxXaP1FJfjZL64usl1scElTXNgvg1
	 aNOOG7j+QTgGhxCHwkVJLu1iv4RpzY9P4zz6VdiLe4CsfV/4dscRRf+2vin9G8ubg1GRh
	 feWBut8s/GL+y0JM+jnY9xglPWQ7kF9s+xd5Mp0RaeYDg3iRA/hDCU4keHsip2mKqhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikq5pkdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9B6606A681
	for <perfbook@vger.kernel.org>; Mon,  7 Dec 2026 16:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikq5pkdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058FE1F00A10;
	Mon,  7 Dec 2026 16:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661672;
	bh=Kwt4MKaC/SXhslxR5MKIgf8mSRQLxzZU0lVjyPGSUII=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=ikq5pkdcN+ZH6SXlhfjh54JOYJ1Nh2Gzq9Qe64GoNo5rMpQU0btJoCJVvA56Tkv6b
	 IwylmMW6OEePtF9MS/Uj93Jn0pwzNTKb7xBxZSca8/CBPfUVaUR3GKiB8W6bit60eQ
	 cS1XWcIE3y4imbkegX3nQAhdugKQFHPqcszjSZXDQvqvWKcVmMidOgLAUnrVfCoWTC
	 rfg9Z2aRJENfZExX/Ep6w0L7rbYeDm0UemGz2U4eIMlGHr4k77f2BipGzds2aXwU3l
	 DPsRLmfYOduXOufUDAdeRk5mJ6X9Ei2aSwCh+e2sfA1oTa+lmQ3WN/lynZ8UFhLzpG
	 VUXa4oanUbsnQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id BC1F1CE0812; Mon,  7 Dec 2026 08:41:11 -0800 (PST)
Date: Mon, 7 Dec 2026 08:41:11 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Akira Yokosawa <akiyks@gmail.com>
Cc: perfbook@vger.kernel.org
Subject: Re: Fw: Perfbook | Failed pipeline for master | 46d8e618
Message-ID: <df23dbcc-e4f4-4f48-abfe-231e604d2091@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
 <83e86240-395d-4a38-9f95-42407f8ddb02@gmail.com>
 <283091bc-6331-4258-8b35-dd8f3e9fe71c@paulmck-laptop>
 <e45a5451-5a03-4511-9f60-7aca90574a4f@gmail.com>
 <4d163f22-5376-47d9-a44a-3fe8f0748f78@paulmck-laptop>
 <617504c4-b73f-41a4-bbd3-2d288729e23f@gmail.com>
X-Mailing-List: perfbook@vger.kernel.org
List-Id: <perfbook.vger.kernel.org>
List-Post: <mailto:perfbook@vger.kernel.org>
List-Help: <mailto:perfbook+help@vger.kernel.org>
List-Subscribe: <mailto:perfbook+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:perfbook+unsubscribe@vger.kernel.org>
List-Owner: <mailto:perfbook+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <617504c4-b73f-41a4-bbd3-2d288729e23f@gmail.com>

On Mon, Dec 07, 2026 at 04:39:20PM +0900, Akira Yokosawa wrote:
> Hi Paul,
> 
> On Sat, 5 Dec 2026 18:15:24 -0800, Paul E. McKenney wrote:
> [...]
> 
> > Good point, that should be 2:r1.  Does this diff below make things look
> > better?
> 
> Close!  Please see below.

Good eyes, thank you!

> >> * On C-multwrite-reread-1.litmus and C-multwrite-reread-2.litmus
> >>
> >> Again they have "[1:r1; ptr; o0a]", but no r1 in P1().
> >> Which r1 do you mean?
> > 
> > Ah, both 0:r1 and 2:r1!
> > 
> >> * Header comments in code snippets
> >>
> >> Your moving //\begin[snippet]... above header comments would result
> >> in too wide code snippets for 2c builds when you start including
> >> them into perfbook.
> >>
> >> As a tentative workaround, putting \fcvexclude at each line of
> >> those header comments can suppress them from rendered.
> > 
> > I will apply this when I include it in the text, thank you!
> > 
> > And thank you for digging into this!!!
> > 
> > 							Thanx, Paul
> > 
> > ------------------------------------------------------------------------
> > 
> > diff --git a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
> > index 2d802cd2..a1f18493 100644
> > --- a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
> > +++ b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
> > @@ -12,6 +12,7 @@ C C-multwrite-overwrite-1
> >   *)
> >  
> >  {
> > +	int *2:r1;			(* \fcvexclude *)
> >  	int o0a=0;
> >  	int o0b=0;
> >  	int o1a=0;
> > @@ -44,5 +45,5 @@ P2(int **ptr)				//\lnlbl[P2start]
> >  }					//\lnlbl[P2end]
> >  
> >  //\end[snippet]
> > -locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> > +locations [2:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> >  exists (2:r2=1)				(* \lnlbl[exists_] *)
> > diff --git a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> > index 867311e0..f8aa12a6 100644
> > --- a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> > +++ b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> > @@ -16,6 +16,8 @@ C C-multwrite-reread-1
> >   *)
> >  
> >  {
> > +	int *0:r1;			(* \fcvexclude *)
> > +	int *2:r1;			(* \fcvexclude *)
> >  	int o0a=0;
> >  	int o1a=0;
> >  	int oiv=0;
> > @@ -50,5 +52,5 @@ P2(int **ptr)				//\lnlbl[P2start]
> >  }					//\lnlbl[P2end]
> >  
> >  //\end[snippet]
> > -locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> > +locations [0:r1; 2:r1; ptr; o0a]	(* \lnlbl[locations_] *)
> >  exists (2:r2=1)				(* \lnlbl[exists_] *)
> > diff --git a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> > index 4bfbc548..a7ade20e 100644
> > --- a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> > +++ b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> > @@ -19,6 +19,8 @@ C C-multwrite-reread-2
> >   *)
> >  
> >  {
> > +	int *0:r1;			(* \fcvexclude *)
> > +	int *2:r1;			(* \fcvexclude *)
> >  	int o0a=0;
> >  	int o1a=0;
> >  	int oiv=0;
> > @@ -53,5 +55,5 @@ P2(int **ptr)				//\lnlbl[P2start]
> >  }					//\lnlbl[P2end]
> >  
> >  //\end[snippet]
> > -locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
> > +locations [0:r1; 2:r1; ptr; o0a]	(* \lnlbl[locations_] *)
> >  exists (2:r2=1)				(* \lnlbl[exists_] *)
> 
> I needed to apply diff below for warning-free compilation of
> code generated by klitmus7.
> 
> -------------------------------------
> diff --git a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> index f8aa12a6..7e30b77d 100644
> --- a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> +++ b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> @@ -26,7 +26,7 @@ C C-multwrite-reread-1
>  
>  P0(int **ptr, int *o0a)                        //\lnlbl[P0start]
>  {
> -       int r1;
> +       int *r1;
>  
>         rcu_assign_pointer(*ptr, o0a);
>         synchronize_rcu();
> diff --git a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> index a7ade20e..2648d286 100644
> --- a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> +++ b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> @@ -29,7 +29,7 @@ C C-multwrite-reread-2
>  
>  P0(int **ptr, int *o0a)                        //\lnlbl[P0start]
>  {
> -       int r1;
> +       int *r1;
>  
>         rcu_assign_pointer(*ptr, o0a);
>         r1 = READ_ONCE(*ptr);
> -------------------------------------

I guess the compiler wouldn't like my original much, and again, thank you!

I created a "Make ready for klitmus" commit with attribution.

> And JFYI, here are results from those 3 tests (under x86_64):
> 
> -------------------------------------
> Test C-multwrite-overwrite-1 Allowed
> Histogram (6 states)
> 4       :>2:r1=oiv; 2:r2=0; [o0a]=1; [ptr]=o1a;
> 6       :>2:r1=o1a; 2:r2=0; [o0a]=1; [ptr]=o1a;
> 7       :>2:r1=o0b; 2:r2=0; [o0a]=1; [ptr]=o1a;
> 895528  :>2:r1=oiv; 2:r2=0; [o0a]=1; [ptr]=o0b;
> 1104454 :>2:r1=o1a; 2:r2=0; [o0a]=1; [ptr]=o0b;
> 1       :>2:r1=o0b; 2:r2=0; [o0a]=1; [ptr]=o0b;
> No
> 
> Witnesses
> Positive: 0, Negative: 2000000
> Condition exists (2:r2=1) is NOT validated
> Hash=0d5e5f9efaa163117ebadb4aaf4f60e1
> Observation C-multwrite-overwrite-1 Never 0 2000000
> Time C-multwrite-overwrite-1 15.21
> 
> Test C-multwrite-reread-1 Allowed
> Histogram (5 states)
> 1       :>0:r1=o1a; 2:r1=oiv; 2:r2=0; [o0a]=1; [ptr]=o1a;
> 8       :>0:r1=o1a; 2:r1=o1a; 2:r2=0; [o0a]=1; [ptr]=o1a;
> 5       :>0:r1=o1a; 2:r1=o0a; 2:r2=0; [o0a]=1; [ptr]=o1a;
> 949528  :>0:r1=o0a; 2:r1=oiv; 2:r2=0; [o0a]=0; [ptr]=o0a;
> 1050458 :>0:r1=o0a; 2:r1=o1a; 2:r2=0; [o0a]=0; [ptr]=o0a;
> No
> 
> Witnesses
> Positive: 0, Negative: 2000000
> Condition exists (2:r2=1) is NOT validated
> Hash=718a1b4cb7886b1cce0aba7b2e03c928
> Observation C-multwrite-reread-1 Never 0 2000000
> Time C-multwrite-reread-1 22.18

Hmmm...  To have half a chance of this one finding the bug, you would
need to boot with rcupdate.rcu_expedited=1.  And/or make klitmus put
large delays between each pair of statements.  :-/

But still, good to see that these litmus tests are now something that
klitmus can deal with!

							Thanx, Paul

> Test C-multwrite-reread-2 Allowed
> Histogram (6 states)
> 3       :>0:r1=o0a; 2:r1=oiv; 2:r2=0; [o0a]=0; [ptr]=o1a;
> 4       :>0:r1=o0a; 2:r1=o1a; 2:r2=0; [o0a]=0; [ptr]=o1a;
> 8       :>0:r1=o0a; 2:r1=o0a; 2:r2=0; [o0a]=0; [ptr]=o1a;
> 975539  :>0:r1=o0a; 2:r1=oiv; 2:r2=0; [o0a]=0; [ptr]=o0a;
> 1024445 :>0:r1=o0a; 2:r1=o1a; 2:r2=0; [o0a]=0; [ptr]=o0a;
> 1       :>0:r1=o0a; 2:r1=o0a; 2:r2=0; [o0a]=0; [ptr]=o0a;
> No
> 
> Witnesses
> Positive: 0, Negative: 2000000
> Condition exists (2:r2=1) is NOT validated
> Hash=b12db077cd3506d26ef6e7512c7e068f
> Observation C-multwrite-reread-2 Never 0 2000000
> Time C-multwrite-reread-2 19.36
> ---------------------------------------
> 
> Thanks, Akira
