Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894361;
	b=QD/mu+uM12mnutzYvRwp8XGn3dKEOpSJDo0SvJir0/FN5RxusF3ixHjx9O1jX+1tXxMM
	 WaD4MAaRMgV8gSGITP/Doo0QkvdefDlHoQzXmD9uXsLgOUyz86xC9C039+qISMQS+qw5o
	 BJ7sP2nwS6I9O1UF8utBnkzThLS5u8Fw27WJlm5CtU84JLcZjc5bz2YoVVXW2kAZDCznN
	 gN/Ie1qFWwIoqfCP0rmgsJbkk8iLI1zbnbcIH72imBgBmfOpcRT+Vs47n8WseiGUylPTJ
	 gcL8tOcPF88xlZ0ngPEYxSf1sA+aBTm4OJapRqhCz56BcIFMJRQUHW2o7lxXJNy9/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=n/M+/fh69bp2y+sINQAjzQaZuNNUxdLZ46uZ3qYU7vg=;
	b=obLvrK5HfoIHsaWmma7uurgfuhbB5GFiA1/RcIKijBlqkcGrglVHCfDzisig6vGD+Zgz
	 EWb5jFK7y/a1DBAthatU6DkggnbOj+TuISLMDUNtC2QkUzBpwbvdJhFql6Z1MWoUwnAxx
	 /YzAlLbSiGptNvw0tBs7pzHdoUWFoEOMqjf07LBNEz1hLSNrYNlwhrWDhtle5V6+/9drv
	 y4BCmo3NlU1TD0k7xmiefBQAjIoxdO1vy4lPSGMxcPqeqpMu/jo5tGFHSByxOiC9ZK8m1
	 gjQGb255DXLAiG9MqCUOrcw628qCfAuznjR4Xg4tlYMeKY4VhHxU5YM5/tDS4eGEIfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSgqYCpD;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6F4606A31A
	for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 09:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSgqYCpD
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f052ae3c86so11303885ad.1
        for <perfbook@vger.kernel.org>; Thu, 10 Dec 2026 01:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894361; x=1797499161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/M+/fh69bp2y+sINQAjzQaZuNNUxdLZ46uZ3qYU7vg=;
        b=cSgqYCpDPyi04tKDLTxBW5i6ytd6f8b8lFpdxJSp6Aaf70p+CstkcL1oxq92J7zRCo
         TRQLNZZM2NU1yknQyVihV3oUfsA8oV99ANddd3eL0d8uJByx2mVlinEaiE2hYS5Nyvi1
         47SHl947b+p4T7ahPsnGhFi5G7DFiONn3eqoEk/QDcBT5KRkxvpUfSQrII06JwKOQt6t
         0FOX9/tkuEP1SQ3dEMcPqQ9UNLGgk7XLEkZncVRsr2JJia5s7UPXXD6ZHKeg5sRByADb
         rB85ydokANQFDnJkpX+i9cutfzcX2HK2HXkLKuxNzwbjcunou+0KOPmK9MtVIGNNKkHu
         gteg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894361; x=1797499161;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/M+/fh69bp2y+sINQAjzQaZuNNUxdLZ46uZ3qYU7vg=;
        b=cY6N1Z/ucyo8ei+wls1xWZAt39O6UWGpRUFoqSW2IMnvAZiw+90hWgZcqH481kKCXM
         hljdqC7k0CDvoiPf1wVFwMMrw5J5i5iYEKToccSGCU4NstZJxZqaa6tL1O7F69erdh1P
         1HJMFA16oyqa4OyLf5ridDxaXCXh7E6S6ZrizRRlGgwVYuK+/mkvCGkxlC2vSDVSSu8c
         E2+sa/qKAPHPF1VT0Cay2XaCp823PmCVNt7THTBFP9ge0F3i4NTjf1pT1jNriqbqUW0I
         dLwBUvBax5jFTq1c5+K7FyxRDyAtkgVryblTfitBKqAr3jsvitvZCBHEnROZhkSeMrZ1
         U/7A==
X-Gm-Message-State: AB4q+uHJmsXbh77W1vlpbBUWxRCm/jC1m5YboY2N3K7j68ZYUuR1ks6Y
	T4PWoMhd7p2PJzNGfLFhjcI/0L6aFgnPC/rvNwspdg99OI3xr+Y93FVE
X-Gm-Gg: AZFdTZfe3Z+29i1mOGKbXc61vrL6TPBwK9vz3U6WaZTPUoyg5LR+zK18w7RGstRyc22
	bcfDAtKlSJoKqRvwgw4IcG8l4kWX/zLimG4Q+HcGPzk1m/dv3nPdbF6ZMeRCxaBzvXRQkU3UunU
	wh4+2yThVHXKk9WJCb0PhNxcmuEDEiKHP0l9wo3V4T5gW+Mkoqux/tsWuKDuv8jMhJgP44Xdg1/
	NDemVhwK6X2UaWJiyze/IW15VLFk1n2107gqSjqwy+UTA8+Gq8mSs/Ov3c1IaGMlPZt+Ge+DG+0
	e1DfqvxlCAU4NsAD7rf9vg+UvXQsnPgnbaq7WQ59Lf1YXmcwH95wIKaAkTBjunO/mebyeHks1vJ
	zuu2yzdl+novsK0LXRsNZpjviR0q9SYxwpPvwqzWGdvTyPo16exrWot6CJRpcbIRFK+4TO5nbq7
	KzAZTZB3SqmdtFNfEoVwqVvjROlyQ1ShQ5nkq37BsXQFOZ3bi4GY0fL2MoOgyuH+d84zv4jF1yS
	1QgUTbXKkdCQP7Tvd2RluMzuOMyQhlnzkCVf/k2AaWn7HIDorjTm/bmu5Quv0odj4iBtWHiGX/+
	ub5GP1Blu9tpwQjheyqP6z0ZlTM++RkFwNSJGtO+/WzwGu5xaZ/tMGODk1uItbjpiYPFFSLt1g=
	=
X-Received: by 2002:a17:90b:4c89:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b86f6b9120mr5684767a91.23.1796894360772;
        Thu, 10 Dec 2026 01:19:20 -0800 (PST)
Received: from [10.0.2.15] (KD106167137155.ppp-bb.dion.ne.jp. [106.167.137.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f97e252sm1460904a91.3.2026.12.10.01.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:19:20 -0800 (PST)
Message-ID: <e4f5d70e-78f8-4bf5-afb1-dc9021763aef@gmail.com>
Date: Thu, 10 Dec 2026 18:19:20 +0900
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
Subject: [PATCH -perfbook 2/7] Enhance fcvextract.pl with keywords of \fcvoff
 \fcvon
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: perfbook@vger.kernel.org, Akira Yokosawa <akiyks@gmail.com>
References: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Language: en-US
From: Akira Yokosawa <akiyks@gmail.com>
In-Reply-To: <a4471d16-5f85-4916-a281-129f27d41b9d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

While comment blocks in C code are excluded by default when included
as listings (code snippets) into perfbook, those in litmus tests are
not taken care of.

Recently, Paul added a couple of litmus tests whose header comment
blocks are too wide for column width of 2c builds.

It is possible to make those comment blocks hidden by putting
"\fcvexclude" to every line of the comment blocks, which is not nice.

Making fcvextract.pl be able to hide comments automatically would
be trickey as both "(* ... *)" and "/* ... */" (context dependent)
comment styles allowed in litmus tests.

Instead, use new keywords of \fcvoff and \fcvon as markers for
suppressing part (or all) of a comment block to be printed.

Example 1:

    (*
     * comment block line 1
     * comment block line 2                     \fcvoff
     * comment block line 3
     *    ...
     * comment block line n                     \fcvon
     *)

  in .fcv

    (*
     * comment block line 1
     *)

Example 2:

                                           (* \fcvoff *)
    (*
     * comment block line 1
     * comment block line 2
     * comment block line 3
     *    ...
     * comment block line n
     *)

Here, "(* \fcvoff *)" suppresses its own line and the followings,
and closing "*)" at the bottom is treated as the end marker of
suppressed block.
End result:  The whole block is omitted in .fcv

Signed-off-by: Akira Yokosawa <akiyks@gmail.com>
---
 utilities/fcvextract.pl | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/utilities/fcvextract.pl b/utilities/fcvextract.pl
index 788d4509..aeef52c4 100755
--- a/utilities/fcvextract.pl
+++ b/utilities/fcvextract.pl
@@ -168,6 +168,15 @@ while($line = <>) {
     if (eof) {
 	last;
     }
+    if ($extracting == 3) {
+	if ($line =~ /\\fcvon/) {
+	    $extracting = 2;
+	}
+	if ($line =~ /\*\)/ || $line =~ /\*\//) {
+	    $extracting = 2;
+	}
+	next;
+    }
     if ($extracting == 2) {
 	if ($line =~ /$end_re/) {
 	    last;
@@ -175,6 +184,10 @@ while($line = <>) {
 	if ($line =~ /\\fcvexclude/) {
 	    next; # skip this line
 	}
+	if ($line =~ /\\fcvoff/) {
+	    $extracting = 3;
+	    next;
+	}
 	if ($c_src && $line =~ m!$lnlbl_re2!) {
 	    $line = $1 . $esc_bsl . "lnlbl" . $esc_open . $3 . $esc_close . $4 . "\n" ;
 	}
-- 
2.43.0

