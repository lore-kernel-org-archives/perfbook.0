Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411498;
	b=kzPrOjoP2a+ZLJlQ3dEnJ5exrnZWsVzTeAg7IGRHrTPs0bdhPlfZfU+hanzx2zRgW2A6
	 wk5w3kO546N36My11ctXSUSJfsz2I1PGDHo5D9UDMOrkH80/jcSplC1tHqEtBQdbO5U87
	 w86Am9l7/U6D+GgyEayDw/EdF8Zii10mTFoaVtsSB3G9dk5dXOQw92OLR0SbWRbFeUsAM
	 jb1fVcy11RCoKNbJIZQ29rkkF5jmG+XmnSjPi4Hkc4q3biN/rk96JlhI+0kZc0yritaSR
	 Ppo6+4L2eNqemB+D80TkzmlM5PYMs6dlnmXWOmRhyq8cMapCX5h9TMqI/BacAsEpgHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411498;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5sOo01p1zdB0PXBA+aG4hU+u6jndwGyMJh6GvNo9td8=;
	b=tMW1tGD+ck7EDIfSvr1gmImUVAlRmuT3G7lg+qOTT996t+x4zVD26aSeACaFM8I3FWe8
	 L7jNC91cqacLpKG4sFkblzGIXXnPtgypNhJKXd9+vpJOY7rG9W67jTIX8EjzjYpu0dRox
	 QkamUgfkE3IqoXePGiMZvgAUXuuqbdzFnprW9Hb6Bbw/dK1tmZuZPwQyVYNv5UQqLtsyw
	 z3Gu+tQwwDRcdcGwA1ld9t5rj7V4Us3lxVMKcLxfZgt6QniWiP2Y4pm0b9woc0E64RHBk
	 ZD+S/3FMHhZjxTUNX/IVQ1VoOczOW0Pp8KgI7wDtwKPuh8cU00IXsYv4fusHNGOJC8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7MgTvLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA905606A32C
	for <perfbook@vger.kernel.org>; Fri,  4 Dec 2026 19:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7MgTvLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0EC1F00A12;
	Fri,  4 Dec 2026 19:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411498;
	bh=5sOo01p1zdB0PXBA+aG4hU+u6jndwGyMJh6GvNo9td8=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=n7MgTvLoGJsKEyCFe3y5M73eFh9xaNINc3KbBxBXETCpUiwbyab6YkCKq71potrhr
	 rq+bXWm0w8sVkGTDP5lp9M+RoaLs0GOyyVRRUQ2HcDyHKdFRdcQaoi5pJRkcShJVzG
	 RmoJb1JoHhejjTI7bvtrkZzbehgTbH1IgmVKHEYsZrHYhrukcGRcFENDdBJ3Fzl/5T
	 UuO8gAwLeSfqYXOo1ZEOGcr9DtVAKyuo8iEerJDLm6meejW5gctBBcIVhCrK6qMF9+
	 hPAQEFlBiZHR3dh/vuGTgUZvviN4wLXB+YIaquxEiAVxKi3Qqt4Ydi2ZI2jnTHJLPd
	 8FrWCe5TuHSwQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 357FACE0865; Fri,  4 Dec 2026 11:11:38 -0800 (PST)
Date: Fri, 4 Dec 2026 11:11:38 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Akira Yokosawa <akiyks@gmail.com>
Cc: perfbook@vger.kernel.org
Subject: Re: Fw: Perfbook | Failed pipeline for master | 46d8e618
Message-ID: <283091bc-6331-4258-8b35-dd8f3e9fe71c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
 <83e86240-395d-4a38-9f95-42407f8ddb02@gmail.com>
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
In-Reply-To: <83e86240-395d-4a38-9f95-42407f8ddb02@gmail.com>

On Fri, Dec 04, 2026 at 05:27:02PM +0900, Akira Yokosawa wrote:
> Hi,
> 
> On Thu, 3 Dec 2026 21:49:20 -0800, Paul E. McKenney wrote:
> > This one is mine, this commit:
> > 
> > 20200391b2ad ("C-multwrite-overwrite-1.litmus: Demonstrate sync-free RCU updates")
> > 
> > If I do "make clean" then "make", I get the followiong output:
> > 
> > sh ./utilities/precheck.sh
> > sh ./utilities/gen_snippet_d.sh
> > Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
> > Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
> > sed -e 's/setboolean{qqzbg}{true}/setboolean{qqzbg}{false}/' \
> >     -e 's/setboolean{indexon}{true}/setboolean{indexon}{false}/' < perfbook-lt.tex > perfbook-df.tex
> > make: *** No rule to make target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms.litmus', needed by 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms.ltms'.  Stop.
> > 
> > If I remove all of the "snippet" and "lnlbl" commands from this file,
> > the book builds cleanly.  And these very similar files:
> > 
> > CodeSamples/formal/herd/C-multwrite-reread-1.litmus
> > CodeSamples/formal/herd/C-multwrite-reread-2.litmus
> > 
> > cause very similar complaints.
> > 
> > For the moment, I am removing these commands in order to stop breaking
> > everyone builds.  If anyone has hints, I am happy to hear them.  ;-)
> 
> Litmus test sources for code snippets can't have header comment.
> 
> They need to start like this:
> 
> -------------------------
> C C-multwrite-overwrite-1
> //\begin[snippet][labelbase=ln:formal:C-multwrite-overwrite-1:whole,commandchars=\%\@\$]
> ...
> -------------------------
> 
> It is reordered to
> -------------------------
> // Do not edit!
> // Generated by utillities/reorder_ltms.pl
> //\begin{snippet}[labelbase=ln:formal:C-multwrite-overwrite-1:whole,commandchars=\%\@\$]
> C C-multwrite-overwrite-1
> ...
> -------------------------
> 
> , so that .fcv can be extracted as the same as other type of code
> snippets.

Thank you, and moving the \begin[snippet] as you suggest does work!

> Sorry for the inconvenience.

Not a problem.  And to be fair to you, I should have looked again at
the files that were working, but it was late and I was tired.

> I think reorder_ltms.pl can be tweaked to allow header comments.
> 
> Note that you have garbage files under CodeSamples/formal/herd/.
> Run "make neatfreak" if errors like below persists.
> 
> -----
> Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
> Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
> -----

The "make neatfreak" was not needed, but good to know, so again,
thank you!

Should I add .ltms and .fcv to the .gitignore files in the
CodeSamples/formal/{herd/litmus} directories?

							Thanx, Paul
