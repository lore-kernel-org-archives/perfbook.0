Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894742;
	b=vgrbXt0nZVw4q/kW2BIAOaWGC04HoA9eDnRZtSGV+kzfmms4FXYi+9TBdxBlsuKlQBJ2
	 Dn1SzemeBtAuJPctSNAVzlWSYaaRO5A4OrkNJ9dqE6wKdOtFTb1M04/XzKQz3NRZC0kbK
	 Ry2X1ridKflrtYBmFW4JAh0USRlxdecL/9Y6Bf0Hx4N6PDu41OLAoi/kA3ARjt95v3bJy
	 E9X91b35pQz4+uSHxrhyL+5dDHBXN3XBceXAb3d0HaVVMKHBxmB1KtGe7z8khW0tANW39
	 bxFRoSP4tBcVt2CB6ODTBdRctdJ16dV1tjWE4XE+8VmQgIK8ZbwqXSyiuZ66MiwIHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kNCsi8MXf0fue8Lm3/5BeR3ohD846/1Ib8lecoyXPyY=;
	b=mzNzalKxGTqzXBbONAFz0ocsOcJPNPmtfsMtacSoU/rx09OzQ8fXU+qIUnu+W5WaaugK
	 UEeq2RLUrgL1UsbFpKNn5RWkQtkTeK+ZYEuC4JwwAUfb/INY2TMpb8X0rJaHqbtarpbI4
	 ewVdpuUq/HWbap3T0ccFQ++mAzOt5uXLFW8ADZpvTs4LqBiF1NE3PiEBRccECP2wpaGFt
	 TVrhAspvdfmYEpL2Rtq/vNM24m4sAnjpRNQ/P8AXSoYHE2i92XRYZ5BG9iYijS3CjUadA
	 FFQkmh0+xjivfRlto93vfsNnlbO5YqjcV9uUbUdQwyT7inj0+26uz0U+OTcrdMVRWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjuDwhF0;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BBD606A31A
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjuDwhF0
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc758830601so379214a12.2
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894741; x=1797499541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNCsi8MXf0fue8Lm3/5BeR3ohD846/1Ib8lecoyXPyY=;
        b=CjuDwhF0bnYj7VitxX03II5ggyJ1K8D3zeArAg54Q6tZQLEnJN4q4H40h5wvnMxfsb
         IssXX7bnQEHPtDcgS1q5ITsJGtO/b7PmjNANi2WQzZjaoKQnxgdZEzvwHB+HH04lcYsR
         lmT68LwFF3OLsJV2a1WH2zX3BisbLTVTVAhta5JyYJ3JhPaxY+xW+WLMcTlEUy/8QfAy
         3/JqI5m0O5jNUx6C1yNw1ys6xeEUDYjxRU9m4aRocoPsRBj7Lrd1gMtohBcBR0r5yL2R
         sBIpWxq2+evqJdnVYlWecROHFY69wvArZ1zW1n3BHoeFbQHqHvqzAm0lIREpGKuE4upo
         I2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894741; x=1797499541;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNCsi8MXf0fue8Lm3/5BeR3ohD846/1Ib8lecoyXPyY=;
        b=GAvgzSZBKJYISYAMnt1EpLg6nZTWKzGHE4jYlbfPKpnqrTSXaOY1yw590nvIUEUInv
         NiouOt9a61/UcjKP9LaKfyFxXSZBs0+oiL+2QxJGeq6L2GAWD5Z1PqMbfUTIi7nz7OEA
         z143EuY2q1gy953v4GTn3luDJTZG8e6MO5QHYxBcM0ncYhFE5pj8WVfWTAy3xstwjcIW
         Rqlt+C0Hzg/8HygL+W7+6pvMgpmzj6hZ/6cgdTYbIxmGPX0QgNO0n4UNXhV8RPauxECW
         zoLp74WiWu2+nGPac73pZNx3O9Yel+EJkXIq9I0myeZzgVOdd13N0vGYIvlEGSjr8Lm3
         Vyhg==
X-Gm-Message-State: AB4q+uEd5ym7MIn0ykPSzz2JpvoKiz2V6sAFMx9MERWorlZAW8k7NJxP
	idaEdOOQsdcvqtbg2gPkqmJEBReaWeg3dHm1gvoFvSFfQ/CIb46L4LjF
X-Gm-Gg: AZFdTZe1xtwPmc3tkTTbt76pOzk0YINUHJF3/18Cmka+bu2iHrLNSftZLrWAaUUnP2W
	Ol6gAoxCqMhngQLlWg0rJXRssHyEB8nIah+vtc7JKNW/sH95ACwujh4DwOmt5fmGAmzZz/ePHHw
	n0AyTkyCGBqM+xU3Fzm/fV9Juvr0JpPqWPclx5mMOl71uNsi0D22POd845BfeKF5kfrpITSQGFL
	DwhWoqk/V26pDuAo9nS0Ru0c1kB26MNHRD6+NRimDIJrWNL1bEBc/IKUtZ0/sMKeuJchmb30+2T
	lBWMj0J84UHZv94XZlW0TvBfJUc3fQuPf7p7la/G36lo+7ZLOoTYJBuLzxSN5I7zN1TRXTiZ7JP
	/Hho6RnyGz2qI40MF1mHXzRaxkFl740lANodc/v0JTsXYGb04zIj3dtEU56mjhlXXaWl0jnRJtN
	VoemiFwITqbXPXs3sgsGlVPo93YYzrvcqjeIbLctlfG+RzUjYvzqYKxJgzc7hRMir23db9BldPL
	2G0ryUob5JooyhyTY/HXbwPEPkqjBYpDM8IaQOdSH2lu/jX1uwQGrkBg7stUKR0tqMSJLXUgZg8
	egBOazmetfJ1+VlyVaStcByvJXf7X56MxJfE6M8uiUSENtiI+H+f4Anz2xYJbLMnVnk9yz/sZXs
	=
X-Received: by 2002:a17:90b:180a:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b86f393c75mr6269904a91.34.1796894741513;
        Thu, 10 Dec 2026 01:25:41 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fffb973sm2603147a91.0.2026.12.10.01.25.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:25:41 -0800 (PST)
Message-ID: <11c8a597-12ac-483f-8e9a-777452a9f339@gmail.com>
Date: Thu, 10 Dec 2026 18:25:40 +0900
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
Subject: [PATCH -perfbook 6/7] utilities/gen_snippet_d.pl: Use grep command
 passed via env-var GREP
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This seems to be needed under FreeBSD with gnu-grep installed.

Signed-off-by: Akira Yokosawa <akiyks@gmail.com>
---
 utilities/gen_snippet_d.pl | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/utilities/gen_snippet_d.pl b/utilities/gen_snippet_d.pl
index 9d2b0474..c1de0876 100755
--- a/utilities/gen_snippet_d.pl
+++ b/utilities/gen_snippet_d.pl
@@ -19,13 +19,18 @@ my $snippet_key_ltms;
 my $source;
 my @ignore_re;
 my $re;
+my $grep_cmd = 'grep' ;
+
+if (defined $ENV{GREP}) {
+    $grep_cmd = $ENV{GREP} ;
+}
 
 $snippet_key = '\begin{snippet}' ;
 $snippet_key_ltms = '\begin[snippet]' ;
 @ignore_re = ('\.swp$', '~$', '\#$') ;  # to ignore backup of vim and emacs
-@fcvsources = `grep -l -R -F '$snippet_key' CodeSamples` ;
+@fcvsources = `$grep_cmd -l -R -F '$snippet_key' CodeSamples` ;
 @fcvsources = grep { not /\.ltms$/ } @fcvsources ;
-@fcvsources_ltms = `grep -l -R -F '$snippet_key_ltms' CodeSamples` ;
+@fcvsources_ltms = `$grep_cmd -l -R -F '$snippet_key_ltms' CodeSamples` ;
 foreach $re (@ignore_re) {
     @fcvsources = grep { not /$re/ } @fcvsources ;
     @fcvsources_ltms = grep { not /$re/ } @fcvsources_ltms ;
@@ -40,7 +45,7 @@ foreach $source (@fcvsources) {
     my @snippet_commands1 ;
     my $subdir ;
     my $snippet ;
-    @snippet_commands1 = `grep -F '$snippet_key' $source` ;
+    @snippet_commands1 = `$grep_cmd -F '$snippet_key' $source` ;
     chomp @snippet_commands1 ;
     $source =~ m!(.*/[^/]+)/[^/]+! ;
     $subdir = $1 ;
@@ -57,7 +62,7 @@ foreach $source (@fcvsources_ltms) {
     my $subdir ;
     my $snippet ;
 
-    @snippet_commands1 = `grep -F '$snippet_key_ltms' $source` ;
+    @snippet_commands1 = `$grep_cmd -F '$snippet_key_ltms' $source` ;
     chomp @snippet_commands1 ;
     $source =~ m!(.*/[^/]+)/[^/]+! ;
     $subdir = $1 ;
@@ -84,7 +89,7 @@ foreach $source (@fcvsources) {
     my $subdir ;
     my $snippet ;
 
-    @snippet_commands2 = `grep -F '$snippet_key' $source` ;
+    @snippet_commands2 = `$grep_cmd -F '$snippet_key' $source` ;
     chomp @snippet_commands2 ;
     $src_under_sub = $source ;
     $source =~ m!(.*/[^/]+)/[^/]+! ;
@@ -105,7 +110,7 @@ foreach $source (@fcvsources_ltms) {
     my $src_under_sub ;
     my $subdir ;
     my $snippet ;
-    @snippet_commands2 = `grep -F '$snippet_key_ltms' $source` ;
+    @snippet_commands2 = `$grep_cmd -F '$snippet_key_ltms' $source` ;
     chomp @snippet_commands2 ;
     $src_under_sub = $source ;
     $source =~ m!(.*/[^/]+)/[^/]+! ;
-- 
2.43.0

