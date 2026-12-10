Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894183;
	b=tO6dM0byPcnXY5249CACYefhnlsiveMb/Zz6sWxWCWyhSuV7yo7bfP2r+T+nJ6dY+2IC
	 5ota2W0F6TrPG7laldb7XisaQi6VzW6DZBpiTt7L3iuhA3/a+FzuxQnicIuPc4Gxj4zJP
	 Brl93IiNc94MWE2TwCHSMUiYyOdYsB2MqQtvWKhunsMNdNOphWhGVFYINX/nzMrXV3ksQ
	 mR1Hr38i6q30QvXT6DhnHFuRnYL8HYPcW3HldJn+pvbKBrsfPhglUhDkJGj9KDWE+blIs
	 YwYRqoWRgFbTSRMDMbH3yHlZiAttJG/tTrRTAeOjKM3IQUBBV1ceoi2fFxT5JgVQ0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=vXBtgAEg/gfWxl+0WNoMS4wNuCgsaaOoRHi+HNqjing=;
	b=j6KxP1ugUSCJZ4dznWxZc/uYVBSCpo80oA/Y2L8TczNhewHQ9bfOE/AswIqAljbk8WyT
	 m9iZ1R99HjrTIYeAV46yEhwDK4k0Yx82rc4cqfj5UvusY6axQwEyxuExqCqUTCdApyGE/
	 SxdvsObskWTCU41VXGm/HAZhtfeOEShXDBCKMRhB4eM5UFhKwx2L0L/VROVadci0nBHQi
	 TidMB6QSkcJB4074jgs1Rc/7vBHeBWhsE9apAxYLpoEN6+dE8myTUYBJtDx9MachSqRVO
	 kq20FQ3o+tLyBtOtzb7qHEia76WMZCLNjDCGDilyZR2aj2Zb7aVX9aoyB3wYjzDidzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tqnmvea3;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAF4606A31D
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tqnmvea3
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0414c1062so12683405ad.2
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894181; x=1797498981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vXBtgAEg/gfWxl+0WNoMS4wNuCgsaaOoRHi+HNqjing=;
        b=Tqnmvea3j5rhXa1QAlBVz5LWSijkG6xD+efl4S23I25/M42Z5iYTBdi9lCoKTXNp1h
         Runp9OVsJn/84c/GX97PKEK2IMwiZjPUtBTxjW0sr0Lw9LbOJ6QxzBDbzO8fabwinOFK
         aZKuzt8yIgIof55oAlpK8OgWbhDQZpXMgFEC+i6YjVGjKNkdmdu9opVoAD2S+XVrBmJJ
         vYUY6nURVL+dsx7BhRAS2UJoIcVF9TVD2pe6xgCvxHwSYfhNVmXVkGb3hT4PeaAPl+gJ
         ymVVMwT/O7mwZht43nT7ajx96TCaryMZFIsljx/fMpckTcg5o4FBs/YX4EHL5QycagWc
         ZCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894181; x=1797498981;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vXBtgAEg/gfWxl+0WNoMS4wNuCgsaaOoRHi+HNqjing=;
        b=FkJXA0ACtAesqpBNIyE2vZa1Ks4EneAtuAsog0LhLdAYoVtKplnxVucYy/8/XlAW/C
         9DCprDG+KBW1p7uGwVLBc3cgkORcd1POoitfPqXJ/gqri2mACI9tp1Q2GQ2YM7bQcJjn
         MqLtI/7+e3OsHEpsyxuSzHM2ZcyjuRIgh+7H3v0oPLwjozBYsBFHy1X3Wh47ZnU6QOHo
         HrT8bPkoh9zDeES96fQlxb+xJ+baegRvSzEGlQPBn1tIXsxT94uP8Yv2xIRGIlbfswA4
         MVJLplCTpNaOWkaKQNdGaHZuFCheesyYS22fgxaI8p8gGq0BWt7HrimrhZ7pZ7Mj6/ed
         M+Wg==
X-Gm-Message-State: AB4q+uECw5gKrN98HeRuYuXTMkbmbR4fPTDIxYJr09qP6oFio/zfedDY
	+prPWEO/6cLrq9vrDKL+xm6zJQcUA0FTPWhu4L4X+rO0IvI+CO7435ND
X-Gm-Gg: AZFdTZdIUVN3sc9muo+OCBSkzwh5zjIE/Pq/clfyM99DeARR9Pxg89FMej36c9HdGGR
	ya8kCSTZpuNdx1Ycpj3/uvh/V5x53QxbmDJ3n6BK7CivVeLJNwuJ8l1+ATdcsUBGCyv923A1Zoy
	6L+uLavTKfukbBrIK8wea4YP2R9CN9mqNfgGMqk8AUHiUDuCZLQzypHUv0y3eWJG6ea3KYyBKhq
	vOfIqq1XO+VS076UyFBKPa+h/ZM2l8AevHeEAu5vQt/BK6RZguATQ+3bmgzBWTFj10I+mkJS2e3
	SOzKabzuk5ORHSC+rsKeFzPmbXl2EGly6NZwZlUBvMlU0079dCEqPiwPNoZkGQVZFBC2gAmZY0w
	JPCDWhoUUzZjFWe102TaPlJMCmSRWawdPoo0MNN5grNnMfTTqLJsA2wjFDKpVcMyG6QPevGj6Nu
	Z6I2ea4u6YAzJlHfciUA2wa2u79y3ZWTn6A6BpKmrCwZE7brr2w0MN8g4RUYF0htuTltNdBGANu
	iKHs2621cwEkbI+a86I4d34J5eg0NVzFJhR6yL/nDreEx48RNAdG3MuxC5upTHTiPVHmq4Z+roJ
	bWmXlm5rj/3AtVassubNOhIp0l83jcl/8XakF3nD6e5knQ3Yj/yNFNMgjU/H+Ip8tfPLp1s90g=
	=
X-Received: by 2002:a17:903:3c4e:b0:2ef:f61c:f72 with SMTP id d9443c01a7336-2f42c56c8b1mr49045205ad.72.1796894181239;
        Thu, 10 Dec 2026 01:16:21 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c7ba4sm35652655ad.41.2026.12.10.01.16.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:16:20 -0800 (PST)
Message-ID: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Date: Thu, 10 Dec 2026 18:16:20 +0900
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
Content-Language: en-US
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
From: Akira Yokosawa <akiyks@gmail.com>
Subject: [PATCH -perfbook 0/7] Misc updates
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Paul,

Here is a set of misc updates collected so far.

Patch 1/7 is a quick fix to a warning from "make punctcheck"
I think it is what you wanted to do.

Patches 2/7 and 3/7 are followups to C-multwrite-* litmus tests
regarding comment blocks.  I think this looks much nicer then
adding \fcvexclude in every line of comments.

Patches 4/7 -- 6/7 are minor tweaks for compatibility of
out build scripts and LaTeX package uses.

Patch 7/7 is a routine update of RCU test ratio.

        Thanks, Akira
--
Akira Yokosawa (7):
  intro: Silence warning from "make punctcheck"
  Enhance fcvextract.pl with keywords of \fcvoff \fcvon
  Suppress header comments in C-multwrite- litmus tests
  Add setups for zref-clever's "equation" type reference
  Update QPDF recipe to cope with strict output file name
  utilities/gen_snippet_d.pl: Use grep command passed via env-var GREP
  Update rcu-test.dat for Linux v7.3

 CodeSamples/formal/data/rcu-test.dat            |  2 ++
 .../formal/herd/C-multwrite-overwrite-1.litmus  |  2 +-
 .../formal/herd/C-multwrite-reread-1.litmus     |  2 +-
 .../formal/herd/C-multwrite-reread-2.litmus     |  2 +-
 Makefile                                        |  9 +++++----
 intro/intro.tex                                 |  3 +--
 perfbook-lt.tex                                 |  8 ++++++++
 utilities/fcvextract.pl                         | 13 +++++++++++++
 utilities/gen_snippet_d.pl                      | 17 +++++++++++------
 9 files changed, 43 insertions(+), 15 deletions(-)


base-commit: e399a8841f864156a86c2150f5e39f79aa5039fc
-- 
2.43.0

