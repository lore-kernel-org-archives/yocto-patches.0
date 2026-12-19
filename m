Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23559.1797721251793075245
 for <yocto-patches@lists.yoctoproject.org>;
 Sat, 19 Dec 2026 15:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=i0I1A3Z1;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=PLr7YXwu;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJMuLdH1427949
	for <yocto-patches@lists.yoctoproject.org>; Sat, 19 Dec 2026 23:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=8rioLmhgdWet7KgX7U0BzPVaC4ayFAPzKZg
	djuhuWFM=; b=i0I1A3Z1PVuA1xq529PbyRD7+gxuMmZOUoR0c32OFFcdHzOSb7f
	1m6PubXS0Wm7yMuu3XTAD536zMNfFtGymH4hfPQIjLMVtPbKUzdlENu9eRvlyOZ/
	CFhi2a++SHAyEWN9ILlEMqHg/lSuFcDfDR3wyeX4qzzJhtF/HE/ritzqdKSh0Fed
	t2iwqXHNR2bQ0ByJE3UYKrddYlwBB8dZm6f9VZhmuVdCI2EjiIvHb498DqDHBr6U
	vbE+WpAI/FMQ/FF/SsjnJK/CTTrT4g0+pQOcL4f3G548MVVbLsIHJGxplpcGaK4g
	tiqE/c1Mlut6bv8zRUvCw824eyBijd3315A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8hwjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <yocto-patches@lists.yoctoproject.org>; Sat, 19 Dec 2026 23:00:50 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so925767b3a.1
        for <yocto-patches@lists.yoctoproject.org>; Sat, 19 Dec 2026 15:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797721249; x=1798326049; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8rioLmhgdWet7KgX7U0BzPVaC4ayFAPzKZgdjuhuWFM=;
        b=PLr7YXwu46eiNvJvDBDw+YKNfFnsHn+xTENIv2qs3WxYUUt6Rl2C/+l2leg+YI73fp
         TtuBfb62Ug0WUPIe4IMlWjw/JRtkhHtPaBp54aIqHu2jdt4Lg4D6VNnx/IpeJj0JwRnR
         sqAFxuzZhls8q8Cdjpw+OMhm7/3RdgMH18miYfFgn3847rX6pIMJM8Rea2EsBh/oGPcp
         4CRe0QQRen1aB3vv2SttHRGAQ00DUpng4F+OYBZdw33NXKjvHKmP1bXPrKvaYWnVVkqn
         BoYkG40jRgNYs/ofPGxutUXU4QkvmKQuQUtUz/mUYh7sRv/tmAmGetrI7yyP1zmENtpO
         dTBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721249; x=1798326049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8rioLmhgdWet7KgX7U0BzPVaC4ayFAPzKZgdjuhuWFM=;
        b=smPnSXkw2P7DxIbaCvTRt2Zb86rweEg4e6rxiiAY4aWdRsvuvRTfZZ/2rp71QBCECI
         GZndLN9YqmWNtXeujwCKYxxy6e36rro56kesoO72gzugplDwI7G53nRO4PJNX110FRkH
         HbXctfi/gQUE8R0VIcu5OIjYxm1OOY1j0prDMu17+swm5fLJYbAxym5bz7qiuzvt0U5b
         AgE8lcjgxYXuopZyT4kyHziCm0fRSfayhKUJ7w5E42u+5Lovp66ZiSsv3btahA2PwYXx
         suW0nuwnRd1IN0gOkr5qcs7Mapij5u+aEV/ky+yS1A7bzN9mhvPShAwIknKLzj+WJLnq
         aLew==
X-Gm-Message-State: AB4q+uGNYlmpYznSGoDfmx5crn7aFLzEgN3MlJfCZXXe/8GSRQ08Zmee
	QHBA5icNqBJaZMnmKX06eB7LEi2CYtPYwtTnT2kE9YIgrxoaVITL/Up/2pQc0igfUA2RWVZNDNO
	p8CaqOM0fKHYn8Tyfix2CS7RVi/n0dJxGNXqG36cpQUQFKduYEiPX6AfA7uX0eI52nHXLroZ2mO
	cK1fBZVONOqViQ
X-Gm-Gg: AZFdTZdrAY3EY/0oo+SXU8Ph174a3BK0cFpqJoGWQB693SidWzEHhbGKfhIV6XobGwU
	nOFBbOOSp25xAjUAq9MZC4511zVDi1ARCqfWXgy3XJkZDZLkNuDIcMfQSJWqK2JH5vGyr49e/5e
	xH6TyQ/WnlYKVXcB54I/T2YkWYaHMXPNvCORHz4nS1NhASgRno4cTYn7qcDywSwQ3ovT/kiy61w
	o8lFyWJLKEM6lXC3AHJ2RuJISLoaquzouZWVYbE0sveEsDyRzTbn05Ka880YQlNR1PXgFBxDIYD
	7sksRPvW0kb/ddrBDJMAXoCawIB1jNuFv/TE3Q1xW/v/jl5brMVomlrdOjFjMlUoBSm94w+D4l+
	YdOwhxSA/GvnOtY2CJLQ0G4In2rgnBn9cHX+PXblDKXv06TWU6kjpBDcONPQ3kKkKxeC+8x5YQD
	grOnqeV33J4wipeKsIiBTCmKyAlQ+OBkKf6bYnciuV+ZvJbYdnv8rqQuWIOILJol3C7UIWoXRVm
	bN6T0HDh5B62QpLZToSjtt4Vg==
X-Received: by 2002:a17:90b:562f:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b9b3f0bd9fmr1480749a91.14.1797721246425;
        Sat, 19 Dec 2026 15:00:46 -0800 (PST)
X-Received: by 2002:a17:90b:562f:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b9b3f0bd9fmr1480733a91.14.1797721245445;
        Sat, 19 Dec 2026 15:00:45 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b22abesm5893729a91.8.2026.12.19.15.00.44
        for <yocto-patches@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:00:45 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Subject: [meta-security][PATCH] Replace BBFILE_COLLECTIONS checks with bb.utils.have_layer()
Date: Sat, 19 Dec 2026 23:00:37 +0000
Message-ID: <20261219230037.28499-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: VvRHekGGuSYGXCVUimAwHZWBeRsk6nB3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA5MSBTYWx0ZWRfXzcSYgACxxLyc
 EVlofhhT9ojWV7EioUTeWEBoY1Tk2UF/XhUuUqKTvIUC9jg2/b7PtaAsalUBu49rm8KO3wKzrIw
 KZwFgKhJdfBA0/VwLkBmKNRbnczR8bg=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b270ca2 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=KeE41f38_uOnA83QCEoA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: VvRHekGGuSYGXCVUimAwHZWBeRsk6nB3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA5MSBTYWx0ZWRfXzk2On7KQQ6hH
 CU9EOTVa8pEgy+phs5n0aOeBFU3/2dOA9S/aWbgD06VS/xRHzuXOFrRevgNvBBe0ZMbnnvDNllz
 RlApulTRcmb3u4qElJQ6HPHH0jeH9e4zg78RmfrvzVjIz2WEzgiC5/wvP1COIeNJLCaO6lb66cR
 LRCmp6sgjVWswsEZXcOZzottfzhOC+EOokYw5RoY63Msu8F3DNSkSaqP154kv7PwSq1ezDFC9g2
 eoG7oKPlzirUepuqGAna6PY6aauUyxQeGwFZs9GO9DE981QyIXaYPSq4vzJOqg72L2IMxiW4Xqc
 Y6vsEtK4Gyfqpd+uetiYav17JmP0zW6DBgAC6bMGg/pLx9fzaKmV2zHQI6S+t5TMbnrbKlbDqAN
 gtQYW6O1PK6Yt6PyyAAgLbxKIvZ6zPuaUZX2nFiKn01XQ1P4PMRs8Hcv+ZahEf3jXIezpeEYEcF
 /oAC1ffkM3sqZzQWYWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190091
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Sat, 19 Dec 2026 23:00:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5784
Content-Type: text/plain; charset="utf-8"

Commit 9b3065dd5e9c ("Updates for new layer format") converted the
layer.conf files, but some recipes still look for a layer in
BBFILE_COLLECTIONS. Nothing sets that variable with the new layer
format, so those checks are always false: swtpm builds without CUSE
even when meta-filesystems is present, security-test-image loses its
TPM, Parsec and IMA packagegroups, and parsec-service its TPM provider.
apparmor would fail to parse with the apache2 PACKAGECONFIG.

Check for the layers by their new names with bb.utils.have_layer(), and
update the meta-parsec README, which names the old TPM layer.

Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta-parsec/README.md                                     | 2 +-
 .../recipes-parsec/parsec-service/parsec-service_1.5.0.bb | 2 +-
 meta-security/recipes-core/images/security-test-image.bb  | 8 ++++----
 meta-security/recipes-mac/AppArmor/apparmor_4.0.3.bb      | 2 +-
 meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb                | 2 +-
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/meta-parsec/README.md b/meta-parsec/README.md
index 913bba7..c881c4d 100644
--- a/meta-parsec/README.md
+++ b/meta-parsec/README.md
@@ -42,7 +42,7 @@ local.conf:
 PKCS11 and MBED-CRYPTO providers build-in.
   The TPM provider will also be built by default if:
 - DISTRO_FEATURES contains "tmp2" and
-- "tpm-layer" (meta-tpm) is included in BBLAYERS
+- the meta-tpm layer is included in BBLAYERS
 
 The trusted service provider depends on libts recipe from meta-arm layer. 
 
diff --git a/meta-parsec/recipes-parsec/parsec-service/parsec-service_1.5.0.bb b/meta-parsec/recipes-parsec/parsec-service/parsec-service_1.5.0.bb
index 857a3c8..6280776 100644
--- a/meta-parsec/recipes-parsec/parsec-service/parsec-service_1.5.0.bb
+++ b/meta-parsec/recipes-parsec/parsec-service/parsec-service_1.5.0.bb
@@ -17,7 +17,7 @@ SRC_URI[parsec-service-1.5.0.sha256sum] = "819f1f658a1c62fee1b4986fe33232d5dc539
 B = "${CARGO_VENDORING_DIRECTORY}/${BP}"
 
 have_TPM = "${@bb.utils.contains('DISTRO_FEATURES', 'tpm2', 'TPM', '', d)}"
-PACKAGECONFIG ??= "PKCS11 MBED-CRYPTO ${@bb.utils.contains('BBFILE_COLLECTIONS', 'tpm-layer', '${have_TPM}', '', d)}"
+PACKAGECONFIG ??= "PKCS11 MBED-CRYPTO ${@bb.utils.have_layer('meta-tpm', d, '${have_TPM}', '')}"
 
 PACKAGECONFIG[TPM] = "-F tpm-provider -F tss-esapi/generate-bindings,,tpm2-tss,tpm2-tss libtss2-tcti-device"
 PACKAGECONFIG[PKCS11] = "-F pkcs11-provider -F cryptoki/generate-bindings,"
diff --git a/meta-security/recipes-core/images/security-test-image.bb b/meta-security/recipes-core/images/security-test-image.bb
index e7e354e..d7846d4 100644
--- a/meta-security/recipes-core/images/security-test-image.bb
+++ b/meta-security/recipes-core/images/security-test-image.bb
@@ -6,10 +6,10 @@ IMAGE_FEATURES += "ssh-server-openssh"
 
 IMAGE_INSTALL:append = "\
     ${@bb.utils.contains("DISTRO_FEATURES", "smack", "smack-test", "",d)} \
-    ${@bb.utils.contains("BBFILE_COLLECTIONS", "tpm-layer", "packagegroup-security-tpm","", d)} \
-    ${@bb.utils.contains("BBFILE_COLLECTIONS", "tpm-layer", "packagegroup-security-tpm2","", d)} \
-    ${@bb.utils.contains("BBFILE_COLLECTIONS", "parsec-layer", "packagegroup-security-parsec","", d)} \
-    ${@bb.utils.contains("BBFILE_COLLECTIONS", "integrity", "packagegroup-ima-evm-utils","", d)} \
+    ${@bb.utils.have_layer("meta-tpm", d, "packagegroup-security-tpm", "")} \
+    ${@bb.utils.have_layer("meta-tpm", d, "packagegroup-security-tpm2", "")} \
+    ${@bb.utils.have_layer("meta-parsec", d, "packagegroup-security-parsec", "")} \
+    ${@bb.utils.have_layer("meta-integrity", d, "packagegroup-ima-evm-utils", "")} \
 "
 
 TEST_SUITES = "ssh ping apparmor clamav openscap samhain sssd checksec smack suricata aide firejail"
diff --git a/meta-security/recipes-mac/AppArmor/apparmor_4.0.3.bb b/meta-security/recipes-mac/AppArmor/apparmor_4.0.3.bb
index 76025bd..e156f3b 100644
--- a/meta-security/recipes-mac/AppArmor/apparmor_4.0.3.bb
+++ b/meta-security/recipes-mac/AppArmor/apparmor_4.0.3.bb
@@ -41,7 +41,7 @@ PACKAGECONFIG[aa-decode] = ",,,bash"
 
 python() {
     if 'apache2' in d.getVar('PACKAGECONFIG').split() and \
-       'webserver' not in d.getVar('BBFILE_COLLECTIONS').split():
+       not bb.utils.have_layer('meta-oe-webserver', d):
         raise bb.parse.SkipRecipe('Requires meta-webserver to be present.')
 }
 
diff --git a/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb b/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb
index 50d2cfc..5ce6657 100644
--- a/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb
+++ b/meta-tpm/recipes-tpm/swtpm/swtpm_0.10.2.bb
@@ -23,7 +23,7 @@ TSS_GROUP = "tss"
 PACKAGECONFIG ?= "openssl gnutls"
 PACKAGECONFIG += "${@bb.utils.contains('DISTRO_FEATURES', 'selinux', 'selinux', '', d)}"
 PACKAGECONFIG += "${@bb.utils.contains('DISTRO_FEATURES', 'seccomp', 'seccomp', '', d)}"
-PACKAGECONFIG += "${@bb.utils.contains('BBFILE_COLLECTIONS', 'filesystems-layer', 'cuse', '', d)}"
+PACKAGECONFIG += "${@bb.utils.have_layer('meta-oe-filesystems', d, 'cuse', '')}"
 PACKAGECONFIG[openssl] = "--with-openssl, --without-openssl, openssl"
 # expect, bash, tpm2-pkcs11-tools (tpm2_ptool), tpmtool and certtool is
 # used by swtpm-create-tpmca (the last two is provided by gnutls)
-- 
2.43.0

