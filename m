Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7284.1796715242044335840
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 23:34:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=UCY2iqjj;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.180.131, mailfrom: nirameka@qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B861NDw956433;
	Tue, 8 Dec 2026 07:33:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KFE9fEVTIPS
	VWpEX0rkxvC+BmeLJvjCUCzMMyO0V64k=; b=UCY2iqjjgDbOAlC0mpAznSDZOQM
	fcnQOYV0ZQK+qsWwXDHCh6sFby9/8XrU2cXLXWJeO2v9FdzdnS6fX3i7nawW3QYV
	tdns1qxHQttUg1pbcjThKUEPrGH93ZAjb5wcRR7yKEgfe++krovlIE11LddRtW2X
	UDE9/lW61K7Zn0k3mVVmjn66bXNR1MNy+mG5kbjyzR+Sj6bNdi1sge6fmINx1Tji
	U0RadTJL5Ehy7C2SuxwX13jrdTvnZ7HdvbXAQGTOoGJF2UbI4R5o8/Tm+Bgo1TuD
	LaWY+edxrJnBhwL02n87vS5vYuo1PSafLS8Ndy04UNFSf4drimtjXj8jlug==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hct12m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:33:49 +0000 (GMT)
Received: from pps.filterd (nalasppmta01.qualcomm.com [127.0.0.1])
	by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87Xmwi150329;
	Tue, 8 Dec 2026 07:33:48 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-nirameka-lv.qualcomm.com [10.81.87.106])
	by NALASPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B87XlIV150315
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:33:48 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4849491)
	id 384B925036; Mon,  7 Dec 2026 23:33:45 -0800 (PST)
From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
To: yocto-patches@lists.yoctoproject.org
Cc: chenqi_hycx@cetc.com.cn, Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
Subject: [meta-selinux] [wrynose] [PATCH v2] refpolicy: backport libvirt swtpm and namespace fixes
Date: Mon,  7 Dec 2026 23:33:40 -0800
Message-ID: <20261208073340.440293-1-nirameka@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207194546.3301384-1-nirameka@qti.qualcomm.com>
References: <20261207194546.3301384-1-nirameka@qti.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17b2dd cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8
 a=WNeBtcggay23Etj9HuEA:9 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: agx9haaAGXxy7CzXQsvjjtHOkMt5vbFi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX6jCieSna4UL1
 /0JHLqjNGaRSPJbxOO1nP6KgMuBXNxVuQF5N/pcVFlBCOuIIahZ5Kj3i3BVe0AGWsCEggz++LlS
 rWy0eYfV0DjwBCClmlYM9m1dTZ9/tN1rFI48bruQFpMNElLnngD5PHG8L5vtV/xVqIA71I0MtYy
 0cxTPgLGWaWiKtGbbKVzwBNkU7hqJopUh2PgbiQSqSkW8oSRlTtiwTogJ/GNBqU348UcJ2xudsn
 diwwwe29xk9kpViDdugjFcJJFLAFkWQTRTKFpqeZVt+Z1ETmyWKNqo00NGYyzPQ74cPxAxLKYkP
 XqOxGtdeVxmKWaZ3rvQaHkg6SZKw9No+8+u8YeAgFhBoAQOO2h7TVpLTJVWvYM26Htww+whZkci
 fU7W46uri+XpkYDz9CWWuH6gD94whBMSITCydQA8/kYKZmX5VUntw/xn+C42+NbwqOkDk8PsuB+
 tU+hTtX/kO0lcCnuGtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX2CUCpRlleeO9
 dPTEMeAbbtWzErxnFIzjaXJbWTXYAx//DrTSoaHKvctHWarBdLBB9AWJNCIX1TE+9x3QDsakRYz
 5JB9EPpMvjGl9YAsJDXTpl8B0c5pU5k=
X-Proofpoint-GUID: agx9haaAGXxy7CzXQsvjjtHOkMt5vbFi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080026
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 07:34:11 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5693
Content-Type: text/plain; charset="utf-8"

Backport upstream refpolicy changes required for libvirt-managed
swtpm guest vTPMs on the wrynose branch.

The swtpm change adds the file contexts and permissions needed for
libvirt to manage and execute swtpm under guest virtualization
domains.

The namespace change allows virtd_t to detach the inherited /dev
mount while setting up a QEMU private mount namespace.

Both changes are already merged in upstream refpolicy and apply
cleanly to the refpolicy revision used by wrynose.

Apply the backports through refpolicy_common.inc so they are
included in all refpolicy variants.

Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
---
Changes in v2:
- Move both backports to refpolicy_common.inc so they apply to all
  refpolicy variants, as requested by Chen Qi.
- No changes to the backported policy patches.

 ...ules-services-virt-add-swtpm-support.patch | 146 ++++++++++++++++++
 ...ervices-virt-mount-namespace-cleanup.patch |  58 +++++++
 .../refpolicy/refpolicy_common.inc            |   2 +
 3 files changed, 206 insertions(+)
 create mode 100644 recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch
 create mode 100644 recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch

diff --git a/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch b/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch
new file mode 100644
index 0000000..ed7f43c
--- /dev/null
+++ b/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch
@@ -0,0 +1,146 @@
+From 911579187e2dfba17bbc4a5b9fff8cce16511ff6 Mon Sep 17 00:00:00 2001
+From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
+Date: Mon, 16 Nov 2026 14:45:01 -0800
+Subject: [PATCH 1/2] virt: allow libvirt to run swtpm for guest vTPMs
+
+Libvirt uses swtpm to provide TPM functionality for guest VMs.
+During vTPM provisioning and runtime, libvirt manages swtpm
+log files, TPM state, and communication sockets, and launches
+swtpm under the guest security context.
+
+The current virt policy lacks permissions required for these
+operations, resulting in AVC denials when using swtpm-backed
+guest vTPMs. In particular:
+
+ - virtd_t only has append access to virt_log_t, while libvirt
+   may open swtpm log files with O_WRONLY|O_CREAT
+ - libvirt relabels TPM state, log files, and sockets during
+   VM lifecycle operations
+ - swtpm is executed using the guest label via setexeccon()
+ - guest domains need to connect to swtpm UNIX sockets
+ - swtpm log access may traverse a var_log_t symlink
+   (e.g. /var/log -> volatile/log)
+ - qemu ramfb uses memfd-backed shared memory which requires
+   mapping svirt_tmpfs_t files
+
+Add file contexts for swtpm, allow the required relabel
+operations, permit guest socket connections, allow guest
+domains to search generic log paths using the existing logging
+interface, and enable execution of swtpm under guest
+virtualization domains.
+
+Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/commit/61ec9616974d6cdc7ca06991fb217eb0589890f9]
+Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
+(cherry picked from commit 61ec9616974d6cdc7ca06991fb217eb0589890f9)
+---
+ policy/modules/services/virt.fc |  3 +++
+ policy/modules/services/virt.te | 18 ++++++++++++++----
+ 2 files changed, 17 insertions(+), 4 deletions(-)
+
+diff --git a/policy/modules/services/virt.fc b/policy/modules/services/virt.fc
+index a890ee24f..cded8d72e 100644
+--- a/policy/modules/services/virt.fc
++++ b/policy/modules/services/virt.fc
+@@ -35,6 +35,7 @@ HOME_DIR/VirtualMachines/isos(/.*)?	gen_context(system_u:object_r:virt_content_t
+ /usr/bin/fence_virtd	--	gen_context(system_u:object_r:virsh_exec_t,s0)
+ /usr/bin/libvirt-qmf	--	gen_context(system_u:object_r:virt_qmf_exec_t,s0)
+ /usr/bin/libvirtd	--	gen_context(system_u:object_r:virtd_exec_t,s0)
++/usr/bin/swtpm  	--	gen_context(system_u:object_r:swtpm_exec_t,s0)
+ /usr/bin/virsh		--	gen_context(system_u:object_r:virsh_exec_t,s0)
+ /usr/bin/virtlockd	--	gen_context(system_u:object_r:virtlockd_exec_t,s0)
+ /usr/bin/virtlogd	--	gen_context(system_u:object_r:virtlogd_exec_t,s0)
+@@ -55,9 +56,11 @@ HOME_DIR/VirtualMachines/isos(/.*)?	gen_context(system_u:object_r:virt_content_t
+ /var/lib/libvirt/isos(/.*)?	gen_context(system_u:object_r:virt_content_t,s0)
+ /var/lib/libvirt/qemu(/.*)?	gen_context(system_u:object_r:svirt_runtime_t,s0-mls_systemhigh)
+ /var/lib/libvirt/lockd(/.*)?	gen_context(system_u:object_r:virtlockd_var_lib_t,s0)
++/var/lib/swtpm-localca(/.*)?    gen_context(system_u:object_r:virt_var_lib_t,s0)
+ 
+ /var/log/log(/.*)?	gen_context(system_u:object_r:virt_log_t,s0)
+ /var/log/libvirt(/.*)?	gen_context(system_u:object_r:virt_log_t,s0)
++/var/log/swtpm(/.*)?    gen_context(system_u:object_r:virt_log_t,s0)
+ /var/log/vdsm(/.*)?	gen_context(system_u:object_r:virt_log_t,s0)
+ 
+ /var/vdsm(/.*)?		gen_context(system_u:object_r:virt_runtime_t,s0)
+diff --git a/policy/modules/services/virt.te b/policy/modules/services/virt.te
+index 0f6dc341e..e0eb28fd1 100644
+--- a/policy/modules/services/virt.te
++++ b/policy/modules/services/virt.te
+@@ -120,6 +120,9 @@ type svirt_runtime_t alias svirt_var_run_t;
+ files_runtime_file(svirt_runtime_t)
+ mls_trusted_object(svirt_runtime_t)
+ 
++type swtpm_exec_t;
++domain_entry_file(virt_domain, swtpm_exec_t)
++
+ type virt_image_t; # customizable
+ virt_image(virt_image_t)
+ files_mountpoint(virt_image_t)
+@@ -230,7 +233,7 @@ allow virt_domain self:netlink_kobject_uevent_socket create_socket_perms;
+ allow virt_domain self:netlink_route_socket r_netlink_socket_perms;
+ allow virt_domain self:shm create_shm_perms;
+ allow virt_domain self:tcp_socket create_stream_socket_perms;
+-allow virt_domain self:unix_stream_socket { accept listen };
++allow virt_domain self:unix_stream_socket { accept connectto listen };
+ allow virt_domain self:unix_dgram_socket sendto;
+ 
+ allow virt_domain virtd_t:fd use;
+@@ -257,8 +260,10 @@ stream_connect_pattern(virt_domain, virt_runtime_t, virtlockd_run_t, virtlockd_t
+ 
+ dontaudit virt_domain virt_tmpfs_type:file { read write };
+ 
+-append_files_pattern(virt_domain, virt_log_t, virt_log_t)
++# qemu ramfb uses memfd-backed shared memory requiring mmap
++allow virt_domain svirt_tmpfs_t:file map;
+ 
++append_files_pattern(virt_domain, virt_log_t, virt_log_t)
+ append_files_pattern(virt_domain, virt_var_lib_t, virt_var_lib_t)
+ 
+ kernel_read_system_state(virt_domain)
+@@ -320,6 +325,7 @@ term_getattr_pty_fs(virt_domain)
+ term_use_generic_ptys(virt_domain)
+ term_use_ptmx(virt_domain)
+ 
++logging_search_logs(virt_domain)
+ logging_send_syslog_msg(virt_domain)
+ 
+ miscfiles_read_localization(virt_domain)
+@@ -499,6 +505,7 @@ filetrans_pattern(virtd_t, virt_home_t, virt_content_t, dir, "isos")
+ allow virtd_t virtd_keytab_t:file read_file_perms;
+ 
+ allow virtd_t svirt_runtime_t:file relabel_file_perms;
++allow virtd_t svirt_runtime_t:sock_file relabel_sock_file_perms;
+ allow virtd_t svirt_runtime_t:dir { mounton relabel_dir_perms };
+ manage_dirs_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)
+ manage_files_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)
+@@ -558,15 +565,18 @@ manage_lnk_files_pattern(virtd_t, virt_lock_t, virt_lock_t)
+ files_lock_filetrans(virtd_t, virt_lock_t, { dir file lnk_file })
+ 
+ manage_dirs_pattern(virtd_t, virt_log_t, virt_log_t)
+-append_files_pattern(virtd_t, virt_log_t, virt_log_t)
++write_files_pattern(virtd_t, virt_log_t, virt_log_t)
+ create_files_pattern(virtd_t, virt_log_t, virt_log_t)
+ read_files_pattern(virtd_t, virt_log_t, virt_log_t)
+ setattr_files_pattern(virtd_t, virt_log_t, virt_log_t)
++relabel_files_pattern(virtd_t, virt_log_t, virt_log_t)
+ logging_log_filetrans(virtd_t, virt_log_t, { file dir })
+ 
+ manage_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
+ manage_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
+ manage_sock_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
++relabel_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
++relabel_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
+ files_var_lib_filetrans(virtd_t, virt_var_lib_t, { file dir })
+ 
+ manage_dirs_pattern(virtd_t, virt_runtime_t, virt_runtime_t)
+@@ -583,7 +593,7 @@ stream_connect_pattern(virtd_t, { virt_image_type svirt_runtime_t }, { virt_imag
+ stream_connect_pattern(virtd_t, virt_runtime_t, virtlockd_run_t, virtlockd_t)
+ stream_connect_pattern(virtd_t, virt_runtime_t, virtlogd_run_t, virtlogd_t)
+ 
+-can_exec(virtd_t, virt_tmp_t)
++can_exec(virtd_t, { swtpm_exec_t virt_tmp_t })
+ 
+ kernel_read_system_state(virtd_t)
+ kernel_read_network_state(virtd_t)
+-- 
+2.43.0
+
diff --git a/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch b/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch
new file mode 100644
index 0000000..f27fa77
--- /dev/null
+++ b/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch
@@ -0,0 +1,58 @@
+From f0a5bd3b3998cef71dfbed94af08f57c3928371e Mon Sep 17 00:00:00 2001
+From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
+Date: Wed, 18 Nov 2026 15:51:38 -0800
+Subject: [PATCH 2/2] virt: allow libvirt to unmount /dev in QEMU namespaces
+
+Libvirt creates a private mount namespace while setting up a
+QEMU domain. The namespace initially contains the inherited
+/dev mount tree.
+
+During namespace setup, qemuDomainUnshareNamespace() preserves
+mounts below /dev and explicitly detaches the inherited /dev
+mount with:
+
+  umount2("/dev", MNT_DETACH)
+
+SELinux denies this operation for virtd_t when /dev is labeled
+device_t:
+
+  avc: denied { unmount } for comm="rpc-libvirtd"
+  scontext=system_u:system_r:virtd_t:s0
+  tcontext=system_u:object_r:device_t:s0
+  tclass=filesystem
+
+Allow virtd_t to unmount the device filesystem using the
+existing dev_unmount_fs() interface.
+
+Validated on AArch64 with a Windows 11 IoT guest. The loaded
+policy was verified to grant device_t filesystem unmount
+access to virtd_t without granting tmpfs_t, hugetlbfs_t, or
+devpts_t filesystem unmount access.
+
+VM start/destroy/start cycles completed successfully in both
+permissive and enforcing modes. No additional filesystem
+unmount AVCs were observed, and no stale mounts remained under
+/run/libvirt/qemu.
+
+Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/commit/4643998d0c60999be10dbc626aa780ba60d60c25]
+Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
+(cherry picked from commit 4643998d0c60999be10dbc626aa780ba60d60c25)
+---
+ policy/modules/services/virt.te | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/policy/modules/services/virt.te b/policy/modules/services/virt.te
+index e0eb28fd1..e9dc0bf6c 100644
+--- a/policy/modules/services/virt.te
++++ b/policy/modules/services/virt.te
+@@ -640,6 +640,7 @@ dev_relabel_generic_usb_dev(virtd_t)
+ dev_relabel_all_dev_nodes(virtd_t)
+ dev_relabel_generic_symlinks(virtd_t)
+ dev_mounton(virtd_t)
++dev_unmount_fs(virtd_t)
+ 
+ domain_use_interactive_fds(virtd_t)
+ domain_read_all_domains_state(virtd_t)
+-- 
+2.43.0
+
diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
index 0546756..9484e32 100644
--- a/recipes-security/refpolicy/refpolicy_common.inc
+++ b/recipes-security/refpolicy/refpolicy_common.inc
@@ -75,6 +75,8 @@ SRC_URI += " \
         file://0057-policy-modules-system-systemd-make-_systemd_t-MLS-tr.patch \
         file://0058-policy-modules-system-logging-make-syslogd_runtime_t.patch \
         file://0059-unconfined-allow-perf-event-access-for-unconfined-do.patch \
+        file://0008-policy-modules-services-virt-add-swtpm-support.patch \
+        file://0009-policy-modules-services-virt-mount-namespace-cleanup.patch \
         "
 
 S = "${UNPACKDIR}/refpolicy"
-- 
2.43.0

