Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523325;
	b=WknHyoUEshVzsZ8UddeGIkRKTD6yWjcmJbJBluq4+M81pvUc8dK1/bPPiMpK4Nw+oGmS
	 pi7fTQfx8/1NOuGU7xYvIEPLGkHdhMVfoeIK1L53B3RZcw0vDyqorHTJ2nbtHYRoDeN+T
	 p/4Yer9680CaQYcUuzOuaytnWcZtFfZkeQ7HjBXQnmFJjLlnh26tG/EVs4ivx/Mb7xG9+
	 xkOsTUpwxrDS9QaSIWW/5QV2Iss1UIzj5fvnMdCBO3W1CDwh0aYwLu9qoVK07iTqXONmQ
	 pcyO+pIfuIfILaieFwRDzbAri4PkgBrU4auTP12EwKygRkh31fj0vI4fJBjkY7kKgHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523325;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sDTLejtn4Hn+FL95FmP02LlZfKfvyDg+s/DRIXvhbqk=;
	b=nEjSSbPxwXvGwdal+H3vjuT3JtdY+DYjY10u3iv9UioelvPMLeeFKYOQgC8pFtexnqOj
	 lRODJlP/5osIMFAr12i+2h6LUsMECpbyfJ42O7NXNi4syPSgVaxs9W/Inx0y1DjXiAf/B
	 wQoYraEHlJaIWSMBcE9nTPMfQnwQZIXrewLXMKLJNzzVHcDaM+nhYWwjh1wVfcHEvPOMD
	 SBAOGvjKSleRZ13OLOnBQQY9G+AlyKvVcmPtfQMuEwb6GZDji0Y6fqrOM4WmgdNiZSWVB
	 3VHWb1EC3qgW0MOukvcVUB3Km0sSwhgREdUGOQ1SHixZ3I20B989cCiti1qr+89E+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JU3Sr4u8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE1E606A31F
	for <perfbook@vger.kernel.org>; Sun,  6 Dec 2026 02:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JU3Sr4u8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54AE1F0092B;
	Sun,  6 Dec 2026 02:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523324;
	bh=sDTLejtn4Hn+FL95FmP02LlZfKfvyDg+s/DRIXvhbqk=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=JU3Sr4u864rEOBJEkfvAuEXxWxtzKvPHKagOxD1kSXnJj5tyUX9I1VBx7kvy3B0PA
	 Y+5HfqwyIZ1leQzIgCyXSp5t1LKqnLjdWRm7cYBYp/3Z7FBtC1brR51Bs7QPVOGbbM
	 IrxOzry5tEUp+ze0wDBzkayd1zcZ+U1Q1ZNUkcQyy2xyMt/N/yxq4tJiuF0uDOQ4m0
	 tqH42Ig4LJ8te3KIkFqlPU3FO7QHlrzJY3yto0vKMIEQwjCP0UKfVL5RMN4DSrxPt6
	 f1GReK/vt+eEzz5rrnutjusSsMn96zW7A5LL5uvmWAm1fIpwUVDEcEkN37pBeNc61o
	 ygJ/sdp8UNlCA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 719C6CE054B; Sat,  5 Dec 2026 18:15:24 -0800 (PST)
Date: Sat, 5 Dec 2026 18:15:24 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Akira Yokosawa <akiyks@gmail.com>
Cc: perfbook@vger.kernel.org
Subject: Re: Fw: Perfbook | Failed pipeline for master | 46d8e618
Message-ID: <4d163f22-5376-47d9-a44a-3fe8f0748f78@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
 <83e86240-395d-4a38-9f95-42407f8ddb02@gmail.com>
 <283091bc-6331-4258-8b35-dd8f3e9fe71c@paulmck-laptop>
 <e45a5451-5a03-4511-9f60-7aca90574a4f@gmail.com>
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
In-Reply-To: <e45a5451-5a03-4511-9f60-7aca90574a4f@gmail.com>

On Sat, Dec 05, 2026 at 06:21:57PM +0900, Akira Yokosawa wrote:
> On Fri, 4 Dec 2026 11:11:38 -0800, Paul E. McKenney wrote:
> > On Fri, Dec 04, 2026 at 05:27:02PM +0900, Akira Yokosawa wrote:
> [...]
> 
> >> Note that you have garbage files under CodeSamples/formal/herd/.
> >> Run "make neatfreak" if errors like below persists.
> >>
> >> -----
> >> Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
> >> Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
> >> -----
> > 
> > The "make neatfreak" was not needed, but good to know, so again,
> > thank you!
> > 
> > Should I add .ltms and .fcv to the .gitignore files in the
> > CodeSamples/formal/{herd/litmus} directories?
> 
> No, they are already taken care of in top-level .gitignore.
> 
> I have a couple of comments on new litmus tests.
> 
> * On C-multwrite-overwrite-1.litmus:
> 
> It has "locations [1:r1; ptr; o0a]", but P1() doesn't have local
> variable r1.  Do you mean "locations [1:r1; ptr; o0a]"?
> 
> If that's the case, as it is not a plain int type, it needs a type
> declaration in the initialization block.  Otherwise, output of klitumus7
> won't run as expected.
> 
> Please have a look at C-MP+o-xchg-rcusync-o+o-xchg-rcusync-o+rl-o-o-rul.litmus
> for type declaration of non-int local variables.

Good point, that should be 2:r1.  Does this diff below make things look
better?

> * On C-multwrite-reread-1.litmus and C-multwrite-reread-2.litmus
> 
> Again they have "[1:r1; ptr; o0a]", but no r1 in P1().
> Which r1 do you mean?

Ah, both 0:r1 and 2:r1!

> * Header comments in code snippets
> 
> Your moving //\begin[snippet]... above header comments would result
> in too wide code snippets for 2c builds when you start including
> them into perfbook.
> 
> As a tentative workaround, putting \fcvexclude at each line of
> those header comments can suppress them from rendered.

I will apply this when I include it in the text, thank you!

And thank you for digging into this!!!

							Thanx, Paul

------------------------------------------------------------------------

diff --git a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
index 2d802cd2..a1f18493 100644
--- a/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus
@@ -12,6 +12,7 @@ C C-multwrite-overwrite-1
  *)
 
 {
+	int *2:r1;			(* \fcvexclude *)
 	int o0a=0;
 	int o0b=0;
 	int o1a=0;
@@ -44,5 +45,5 @@ P2(int **ptr)				//\lnlbl[P2start]
 }					//\lnlbl[P2end]
 
 //\end[snippet]
-locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
+locations [2:r1; ptr; o0a]		(* \lnlbl[locations_] *)
 exists (2:r2=1)				(* \lnlbl[exists_] *)
diff --git a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
index 867311e0..f8aa12a6 100644
--- a/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-reread-1.litmus
@@ -16,6 +16,8 @@ C C-multwrite-reread-1
  *)
 
 {
+	int *0:r1;			(* \fcvexclude *)
+	int *2:r1;			(* \fcvexclude *)
 	int o0a=0;
 	int o1a=0;
 	int oiv=0;
@@ -50,5 +52,5 @@ P2(int **ptr)				//\lnlbl[P2start]
 }					//\lnlbl[P2end]
 
 //\end[snippet]
-locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
+locations [0:r1; 2:r1; ptr; o0a]	(* \lnlbl[locations_] *)
 exists (2:r2=1)				(* \lnlbl[exists_] *)
diff --git a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
index 4bfbc548..a7ade20e 100644
--- a/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
+++ b/CodeSamples/formal/herd/C-multwrite-reread-2.litmus
@@ -19,6 +19,8 @@ C C-multwrite-reread-2
  *)
 
 {
+	int *0:r1;			(* \fcvexclude *)
+	int *2:r1;			(* \fcvexclude *)
 	int o0a=0;
 	int o1a=0;
 	int oiv=0;
@@ -53,5 +55,5 @@ P2(int **ptr)				//\lnlbl[P2start]
 }					//\lnlbl[P2end]
 
 //\end[snippet]
-locations [1:r1; ptr; o0a]		(* \lnlbl[locations_] *)
+locations [0:r1; 2:r1; ptr; o0a]	(* \lnlbl[locations_] *)
 exists (2:r2=1)				(* \lnlbl[exists_] *)
