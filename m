Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363360;
	b=djN98ELsEfcNnLWJunEcPh7Oslc+Ic0odC3Eo1SjYAOHvwVQuEhLDGzsNti2UOAfZGr3
	 H+DA+KnRgjwpPh4ArdQ4j6NMxEKaVo4EM8wporzw75nDZJ9YbiWj+c5w4Dr8Jy3AP/6yl
	 2RMtgq28lW7ltE394BoJJK172I6J5DdjGuk8mxJ8FvM5s4t0GtDOptbF5zCW2OQqZ/FEc
	 ZCbT2LjdBBbPlwk5B5QaKjqgRB4N+/GqaVPU3vWKRA5gzOWiG67+OUeTrkaeo06cz08tG
	 gv+7peJgQ+fEhuEQmq0Tif/TZbdbw8p2zEQROUBeV1AV3db75KT1UU5nhRYqFVilpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363360;
	h=Received:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=l9CmeoBYSfxtFfxJ504VNGXF3HjKcuut9nzgV1+TQDw=;
	b=URODii9KqL3hPQhErwU33fzbbB8ZyOXoozGNkwXSA7hH7bgsxnP8NbEhtPof5X33RHTz
	 xZkJtas0Am2SrsuDVdJic5Ye1AyIAodY0Crr1vBzfpGaqYzuMmNH31A9BDvlVTWOQwS6D
	 +K6K0GzIv2tftcQ3/n++nTelVdbs3V6AE7Jabz8zwecAMsiILjb4FVFf88Ipm07y5d0dV
	 Fu+b1IpfZgh2/QgRMG85JjGNfsrGNjSJXLnXFzWqfUWlCmHzqyP4OscGA/IH29F2qTnq3
	 QqG3eEdZ83dhC4RRC+sYqjAfvILAd9QM3wqYXOpNcDV3RZPAh3QLsY5oWxVtVeSrg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpG0MJon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2776606A32C
	for <perfbook@vger.kernel.org>; Fri,  4 Dec 2026 05:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpG0MJon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5D41F000C2
	for <perfbook@vger.kernel.org>; Fri,  4 Dec 2026 05:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796363360;
	bh=l9CmeoBYSfxtFfxJ504VNGXF3HjKcuut9nzgV1+TQDw=;
	h=Date:From:To:Subject:Reply-To;
	b=YpG0MJonXNnfHEYm+9NAiFSJbqNCasNUrShD413QaKl0RDPzfoTzLWHIvdQjRYW3m
	 9JqRBLv4H34CfxGZ2AueH7lc0YsDV3OdjKnAOiD8HqTzboglGJ0ehdvv9YKEeqcury
	 ewUolGyXdPcrCcp9yYtuHh/UVM7yFqLYzoNATAx0huV1iyFgmKGGGI6WKyVk0dwHs+
	 F9tIwbrBj7nZblswOk8QHP+qPnJi5EkN6A5fqqfGf09/rL7s8SfzU2Mxnb6cdOOX9M
	 yoUWI6Lsn6sYR/mkXyeeIKZqxQE3phqWUEibbkoaNGKYIOpxpXVh/ez6MouRRVC0qy
	 Nop065619HN0Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 153D5CE097D; Thu,  3 Dec 2026 21:49:20 -0800 (PST)
Date: Thu, 3 Dec 2026 21:49:20 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: perfbook@vger.kernel.org
Subject: Fw: Perfbook | Failed pipeline for master | 46d8e618
Message-ID: <0f531833-a153-4373-b101-57979f8f9e6c@paulmck-laptop>
Reply-To: paulmck@kernel.org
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

This one is mine, this commit:

20200391b2ad ("C-multwrite-overwrite-1.litmus: Demonstrate sync-free RCU updates")

If I do "make clean" then "make", I get the followiong output:

sh ./utilities/precheck.sh
sh ./utilities/gen_snippet_d.sh
Makefile:578: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1@whole.fcv' given more than once in the same rule
Makefile:583: target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms' given more than once in the same rule
sed -e 's/setboolean{qqzbg}{true}/setboolean{qqzbg}{false}/' \
    -e 's/setboolean{indexon}{true}/setboolean{indexon}{false}/' < perfbook-lt.tex > perfbook-df.tex
make: *** No rule to make target 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms.litmus', needed by 'CodeSamples/formal/herd/C-multwrite-overwrite-1.ltms.ltms'.  Stop.

If I remove all of the "snippet" and "lnlbl" commands from this file,
the book builds cleanly.  And these very similar files:

CodeSamples/formal/herd/C-multwrite-reread-1.litmus
CodeSamples/formal/herd/C-multwrite-reread-2.litmus

cause very similar complaints.

For the moment, I am removing these commands in order to stop breaking
everyone builds.  If anyone has hints, I am happy to hear them.  ;-)

							Thanx, Paul

----- Forwarded message from GitLab <gitlab@mg.gitlab.com> -----

Date: Fri, 04 Dec 2026 02:41:23 +0000
From: GitLab <gitlab@mg.gitlab.com>
To: paulmck@kernel.org
Reply-To: GitLab <noreply@gitlab.com>
Subject: Perfbook | Failed pipeline for master | 46d8e618



Pipeline #3151590134 has failed!

Project: Perfbook ( https://gitlab.com/linux-kernel/perfbook )
Branch: master ( https://gitlab.com/linux-kernel/perfbook/-/commits/master )

Commit: 46d8e618 ( https://gitlab.com/linux-kernel/perfbook/-/commit/46d8e61821e0affa16c55272e80c3cd345dc166a )
Commit Message: CodeSamples/defer/rcutorture.h: Check for overw...
Commit Author: Paul E. McKenney


Pipeline #3151590134 ( https://gitlab.com/linux-kernel/perfbook/-/pipelines/3151590134 ) triggered by Leonardo Brás ( https://gitlab.com/LeoBras )
had 1 failed job.

Job #18634633826 ( https://gitlab.com/linux-kernel/perfbook/-/jobs/18634633826/raw )

Stage: build
Name: generate_pdfs

-- 
You're receiving this email because of your account on gitlab.com.




----- End forwarded message -----
