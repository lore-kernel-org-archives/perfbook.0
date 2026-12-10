Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912516;
	b=rVLNedIiOo+TZkKxmf3dTqvE/uefY3SJuqea6UpHSD02BTE6R70febfPB0r5DlH9g9Y0
	 8zfzC59CVMacCvvmkXRLxjR7+Q/z3PN5Alb9elEjRnBHfXaqyjJmgzJ8SKElROKxmxSLw
	 2OAqQQpn3bave5HUP2xy8DIkAWKO5nvME+mdTO/x4cUJpp01+RI+BKkwzYV1HUCu/F5LP
	 0in3KQDJvFPopsokDhCxaOfeqSvqsupZ4ej4UkBAaYyQjN47aGa16u0JNj5THRoeC73Bi
	 WPzjEyhjKo/fUAUJZtac0hqjvTTYzdFdkCKRShEK1H5ktJ5GDWz1riO/pRTiGEZfe+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8QoTt3fMX9QHrFIIFEw5wSb6KFamjZH5TLRz+En7HEw=;
	b=KSZjPJJwrETNqmaCI5HEnZFA6Evq1nXg/ohV2Z8ODi8HJeGTDcgaJE4B6ASM3nJMvNJb
	 y3Z0LVi+pFOa995oCwIsQ0DH+0RlvBbUlyFGj12Wj5psIL4Z8fDqkKT3H1IIaeI6zRspI
	 g0CmFPYDQ3TNkUGDUTyHHGjsxzv0FHCuB8l7MWimLwb8G5Bt/d5frzmM+BZ240OQHT6eb
	 VF0om7MUNeePjzeuzCQ1dKq/LMUrMJZuHHTeBnSuKeznCFCqEBWSWf+hxDrOWPzGA4Ac9
	 dIKhj+B0iMZnPOykn3h3JDLjZ08NMoxlPLugpkaTX5pCU0z+ysUSTZSjhYqdiPW9UlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csvQnv4H;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99714606A31A
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 14:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99714606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csvQnv4H
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1484166a91.3
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 06:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912515; x=1797517315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QoTt3fMX9QHrFIIFEw5wSb6KFamjZH5TLRz+En7HEw=;
        b=csvQnv4H9cXNUKnP46s37vNzu+OF3lUesuAz5eNk2UM0nNFau/jqzeZ6Qa2GjLbm8F
         f9NRxph/7UA+kQQk6yrd+hR095CJMX1UZXQ++LPJgSJcWkO/cB4QNEgIDzfeQ1FisEo2
         l1U/gVqWGDW/URej6IqFe2X8EMN9qM7yNwjPNAS83qD+rYkYtNZWP624wL6RvVkPAeOZ
         4/+FyZHNyXOOf+3w5yyUEX/ObDM3ejhuscO+RhUcNGrq4yNuCCZtboCLHenIMbG+xMFY
         L2wxzCtj4IQa6zxEfgyurXI/SUxTWgiMep1XWnY2Ts9MD6pFKEkWP1qKEaut7WNcaM1y
         BEFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912515; x=1797517315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QoTt3fMX9QHrFIIFEw5wSb6KFamjZH5TLRz+En7HEw=;
        b=PoZIEHVscZgor5LneFKDmyAunF8DoCKuj6y0WFtzn3AOlHPrrZ6SITB9ehELw/YkHv
         wAPoZ/cZ6O7hOu/3fZPlSk+md/7I6Fka2Mldc8EmbMoFiao1yZu5aSVlZfFihY/QV0u1
         nEM8Pch23szAOCWWAgXauJVZ4t6pcnkU9V8oZjGGAt3hADvY1KKfg8DOkij7ttWkKe38
         BqlguBBpahJuMuZhzco76jTiME+NxpDCIyMCIXiEmjG1yGGNG3Eq23eJvCDTs3lQS0+e
         4bhCuh6BQerGiqHArlEAufnasKo+8lAnvTSDqq0HGhSDq4iXD5MOywM1PGmJMwi6WuEi
         ekig==
X-Gm-Message-State: AB4q+uGY8V/OVo3nICdLnIuYqLxWgxccmmbLPT9RYXegts2szh4VuJGH
	A8dyBnCtX/xf8+j6Zfd+6Ou4VyUpLGGI/VnPAx4hU3+rhNtJnsChGwqt
X-Gm-Gg: AZFdTZcOKNu9OTuwVBSJIonmWvcCPBA0eRvdOA4tG9xUgw5B5o2YANlV8djyst2CBtV
	unqdLrDQN7nhPmUuBo/MRw4366+AW29iBzAHPCkDX+PQ2jlbNMCcfXqCXhY2euP2h4m3In1Xa2t
	HbZVRYRjcc/7uqcx5OzaqlEUrKcCVo00RbwKwFCDLUkGY04IV+am66IXLcd2nE0TSFLt3NxlawZ
	VobryL8+jnkHOprljGt+KO+mN3ogKJWdCq/+saI5NT/WWCdYdCuXo57qevZHThD+3Gfsl52VdCh
	oJb5pBH7XXk1uIxM94ysMfmu6KDoolEo1i7tsFxzXdlI84cr+DsDojLGb4BaaF9mMw9WC9AsOpX
	avxH084uKZgxUUkE3ygsQCt19I8aVP27ZMPC6DjPOfSx5bRGQ5wojzUbYG7VzJQB2RsYu8WsXeq
	ZZ0kljagkNNFsfmdpwPVizwnvVsqe5FBkzikWG7sCyXbE9aO1AJ7A0O1SfuMhBIg4/nRvMSTPxC
	0MV2GNv7wJwBYJz+WCVmdePL3CV0hFs6a4KbY8iODzs5XBr7uICAScAjBKUlzwW5hchwsepnRPl
	kFuIG/kVHEwNUsqS5PiQqNF4qo894+t/bRA8oTzMlyckg3ikMrseib4j/qDWOf8huz4z/dqyFA=
	=
X-Received: by 2002:a17:90b:2e49:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b86f52fd59mr6127165a91.44.1796912514832;
        Thu, 10 Dec 2026 06:21:54 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d2104bbsm4293833a91.1.2026.12.10.06.21.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:21:54 -0800 (PST)
Message-ID: <4d20df59-6ce1-421e-b902-d786d25459e1@gmail.com>
Date: Thu, 10 Dec 2026 23:21:55 +0900
X-Mailing-List: perfbook@vger.kernel.org
List-Id: <perfbook.vger.kernel.org>
List-Post: <mailto:perfbook@vger.kernel.org>
List-Help: <mailto:perfbook+help@vger.kernel.org>
List-Subscribe: <mailto:perfbook+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:perfbook+unsubscribe@vger.kernel.org>
List-Owner: <mailto:perfbook+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -perfbook 0/7] Misc updates
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Paul,

Sorry but looks like I have made some mistake and corrupted the email
thread.

I think you can still pick each patch one by one, (with RESEND 3/7).
Alternatively, please use pull request below if you'd like.

        Thanks, Akira

---
The following changes since commit e399a8841f864156a86c2150f5e39f79aa5039fc:

  C-multwrite-reread-2.litmus: Optimize grace periods (2026-12-09 12:03:12 -0800)

are available in the Git repository at:

  https://github.com/akiyks/perfbook.git misc-updates-20261210

for you to fetch changes up to f05e9b386e79be5202c1f21a15f1e109e611edef:

  Update rcu-test.dat for Linux v7.3 (2026-12-10 23:06:20 +0900)

----------------------------------------------------------------
Akira Yokosawa (7):
      intro: Silence warning from "make punctcheck"
      Enhance fcvextract.pl with keywords of \fcvoff \fcvon
      Suppress header comments in C-multwrite- litmus tests
      Add setups for zref-clever's "equation" type reference
      Update QPDF recipe to cope with strict output file name
      utilities/gen_snippet_d.pl: Use grep command passed via env-var GREP
      Update rcu-test.dat for Linux v7.3

 CodeSamples/formal/data/rcu-test.dat                   |  2 ++
 CodeSamples/formal/herd/C-multwrite-overwrite-1.litmus |  2 +-
 CodeSamples/formal/herd/C-multwrite-reread-1.litmus    |  2 +-
 CodeSamples/formal/herd/C-multwrite-reread-2.litmus    |  2 +-
 Makefile                                               |  9 +++++----
 intro/intro.tex                                        |  3 +--
 perfbook-lt.tex                                        |  8 ++++++++
 utilities/fcvextract.pl                                | 13 +++++++++++++
 utilities/gen_snippet_d.pl                             | 17 +++++++++++------
 9 files changed, 43 insertions(+), 15 deletions(-)
