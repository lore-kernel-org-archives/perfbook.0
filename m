Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927239;
	b=P0bgvYHA0XQ+3mYnCHlaGDJD7FfH6ejyvrxz5JMah7G1KqMUok8zsODjNC5G4zB6Prnv
	 HUFtRjTU/msF/1ZbG/n0J0n0PqYyxrzTTcFT8AGY+CJXSEEGUsbNTBUKtIl+jIkI1ZtVG
	 wNl2/JwO+h6L386O0Y5bvcMnRd6FUzmGU06rNoD9XrFhQDsxjEKOXqCgjySroY5YVv3MB
	 bN0VJg+h2tmFBiAixTsALUzwsEcFneL2jsH8L5a5uO44j0hv27fb7BHmLPBsIQTDcPPed
	 GfWLZW5jPN6zFB+tX7BbrRRyB1RST/hQq4CYtPUIT6AXXKofNrMzL2H4wG1Pym32d3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927239;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cAvBiojcEjyaFrGRk+NWqWDVR0Nk3q18zurTmL1Wx3o=;
	b=pX8wTBf/RfaIyh8aGR+ZwXKSjuGIfLYlZ5646s8M7GuM1ZIqJCX6WYmyXCb7JlOEh482
	 2wc3wzPPoKgTz/c/RyCpgVcv2jvA1zFR7iiN3MxMC0LITGQrw8z5WU+lkkLFlH9xzpVr+
	 GlCt76SdlFMhoTJ+LLIGzXaummkfzaP+3AQwjxX6uGkAjGMnxj0DyYb8MwyUj1y+2cpIy
	 Uzx7RFeG88WFEqwsypwF1t0jX272BDiUwe1vYPzz6eKFkwM/lE0xqGj+hwmVNQFBxEwjs
	 CYSrzerI6lA07BN7nE6apHkwpQIHlHPJdlfn7j/YXUoTH/9mMNJNS8FlXGrTkasegvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/Lcpx8T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26093606A31D
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 18:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/Lcpx8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033CB1F0092B;
	Thu, 10 Dec 2026 18:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927239;
	bh=cAvBiojcEjyaFrGRk+NWqWDVR0Nk3q18zurTmL1Wx3o=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=b/Lcpx8TUuH5mp01H2vch/qSqpTFTJFqqvn1zb4FSM8LqteMuDZBP5NIICk2+pYDQ
	 /B3QV00BNatr4PEruCVBrrbvo4hgYJbLA968j/JrkP/NSPjRl3GkQzmzNP5xcLW/UE
	 Rjn+UWC2xzZ+G/7nPlZjtBIuHZkmomnfyRXxASIRYYhEHJH2rOp35/SGjkyJrrF69R
	 Fvsc+MU/GukA8E/9BE/DObdgEeNDsCiXhmLVLEMPrAxzrnEGjJT4ExFfwpGiGrgvT3
	 hyENC0xLzzjdYawPvik+HJkgSn+mEkxmacHtyUByVAVMjoDzEXQZb3ydQCXcLqlv5R
	 lRsnVh/2p33Pg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id C6024CE1307; Thu, 10 Dec 2026 10:27:18 -0800 (PST)
Date: Thu, 10 Dec 2026 10:27:18 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Akira Yokosawa <akiyks@gmail.com>
Cc: perfbook@vger.kernel.org
Subject: Re: [PATCH -perfbook 0/7] Misc updates
Message-ID: <d40fd3f8-3b6d-4d7a-bd5f-79a30ab6a218@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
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
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>

On Thu, Dec 10, 2026 at 06:16:20PM +0900, Akira Yokosawa wrote:
> Hi Paul,
> 
> Here is a set of misc updates collected so far.
> 
> Patch 1/7 is a quick fix to a warning from "make punctcheck"
> I think it is what you wanted to do.

I clearly wasn't paying attention, so thank you for the fix!

> Patches 2/7 and 3/7 are followups to C-multwrite-* litmus tests
> regarding comment blocks.  I think this looks much nicer then
> adding \fcvexclude in every line of comments.

*MUCH* nicer, thank you very much!!!

> Patches 4/7 -- 6/7 are minor tweaks for compatibility of
> out build scripts and LaTeX package uses.
> 
> Patch 7/7 is a routine update of RCU test ratio.

And thank you for making sure that perfbook can be built in a variety
of environments and for keeping the test ratio up to date.

Queued and pushed!

							Thanx, Paul

>         Thanks, Akira
> --
> Akira Yokosawa (7):
>   intro: Silence warning from "make punctcheck"
>   Enhance fcvextract.pl with keywords of \fcvoff \fcvon
>   Suppress header comments in C-multwrite- litmus tests
>   Add setups for zref-clever's "equation" type reference
>   Update QPDF recipe to cope with strict output file name
>   utilities/gen_snippet_d.pl: Use grep command passed via env-var GREP
>   Update rcu-test.dat for Linux v7.3
> 
>  CodeSamples/formal/data/rcu-test.dat            |  2 ++
>  .../formal/herd/C-multwrite-overwrite-1.litmus  |  2 +-
>  .../formal/herd/C-multwrite-reread-1.litmus     |  2 +-
>  .../formal/herd/C-multwrite-reread-2.litmus     |  2 +-
>  Makefile                                        |  9 +++++----
>  intro/intro.tex                                 |  3 +--
>  perfbook-lt.tex                                 |  8 ++++++++
>  utilities/fcvextract.pl                         | 13 +++++++++++++
>  utilities/gen_snippet_d.pl                      | 17 +++++++++++------
>  9 files changed, 43 insertions(+), 15 deletions(-)
> 
> 
> base-commit: e399a8841f864156a86c2150f5e39f79aa5039fc
> -- 
> 2.43.0
> 
