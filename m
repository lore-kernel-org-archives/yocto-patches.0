Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3928.1796795007381913344
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 21:43:27 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wBnSuLd6RhrZjYBAA--.4115S3;
	Wed, 09 Dec 2026 13:40:46 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowADneWp16hhrChtPAA--.63265S2;
	Wed, 09 Dec 2026 13:43:17 +0800 (CST)
Message-ID: <db601ec7-227f-49a3-8a56-e87d73c82984@cetc.com.cn>
Date: Wed, 9 Dec 2026 13:43:09 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [meta-selinux] [wrynose] [PATCH v2] refpolicy:
 backport libvirt swtpm and namespace fixes
To: yocto-patches@lists.yoctoproject.org
Cc: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
References: <20261207194546.3301384-1-nirameka@qti.qualcomm.com>
 <20261208073340.440293-1-nirameka@qti.qualcomm.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261208073340.440293-1-nirameka@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: C6CowADneWp16hhrChtPAA--.63265S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYQCmsYB58RyAADsv
X-CM-DELIVERINFO: =?B?Q/D6h6c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoONyw0oSnqsYq+A9DilVZAIgI4f2KtXLh4CAGHbZ4aanFgzTfYpLgARPz2efQmzPbVimi
	+vXy/6EhU/fa9c8I1022cS0cGXmE1ZjEcCrKGV0PoCnjSo4sdOC5IIvQOALA8w==
X-Coremail-Antispam: 1Uk129KBj9fXoWfJw1fJFyDAw4fuF4fArWxKrX_yoW8GryUJo
	W0gFW3ZF4Fqry29a4qkw43JryUZ3yFg3ZrKas8XF9FyayrJF17AFs7Gws8Xw4xWa4UCryY
	yr93J3WfAF9rJrWrl-sFpf9Il3svdjkaLaAFLSUrUUUUUb8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn5kqx4xG64xvF2IEw4CE5I8CrVC2j2Wlc2xSY4AK67AK6r4rYxn0WfAS
	r-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUUbcAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI
	8I6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJ
	M28CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2I
	x0cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j
	6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuY
	vjxU7zBTDUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 05:43:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5712

Merged

Regards,
Qi

On 12/8/26 15:33, Niranjan Reddy Mekala via yocto-patches wrote:
> Backport upstream refpolicy changes required for libvirt-managed
> swtpm guest vTPMs on the wrynose branch.
>
> The swtpm change adds the file contexts and permissions needed for
> libvirt to manage and execute swtpm under guest virtualization
> domains.
>
> The namespace change allows virtd_t to detach the inherited /dev
> mount while setting up a QEMU private mount namespace.
>
> Both changes are already merged in upstream refpolicy and apply
> cleanly to the refpolicy revision used by wrynose.
>
> Apply the backports through refpolicy_common.inc so they are
> included in all refpolicy variants.
>
> Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> ---
> Changes in v2:
> - Move both backports to refpolicy_common.inc so they apply to all
>    refpolicy variants, as requested by Chen Qi.
> - No changes to the backported policy patches.
>
>   ...ules-services-virt-add-swtpm-support.patch | 146 ++++++++++++++++++
>   ...ervices-virt-mount-namespace-cleanup.patch |  58 +++++++
>   .../refpolicy/refpolicy_common.inc            |   2 +
>   3 files changed, 206 insertions(+)
>   create mode 100644 recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch
>
> diff --git a/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch b/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch
> new file mode 100644
> index 0000000..ed7f43c
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0008-policy-modules-services-virt-add-swtpm-support.patch
> @@ -0,0 +1,146 @@
> +From 911579187e2dfba17bbc4a5b9fff8cce16511ff6 Mon Sep 17 00:00:00 2001
> +From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +Date: Mon, 16 Nov 2026 14:45:01 -0800
> +Subject: [PATCH 1/2] virt: allow libvirt to run swtpm for guest vTPMs
> +
> +Libvirt uses swtpm to provide TPM functionality for guest VMs.
> +During vTPM provisioning and runtime, libvirt manages swtpm
> +log files, TPM state, and communication sockets, and launches
> +swtpm under the guest security context.
> +
> +The current virt policy lacks permissions required for these
> +operations, resulting in AVC denials when using swtpm-backed
> +guest vTPMs. In particular:
> +
> + - virtd_t only has append access to virt_log_t, while libvirt
> +   may open swtpm log files with O_WRONLY|O_CREAT
> + - libvirt relabels TPM state, log files, and sockets during
> +   VM lifecycle operations
> + - swtpm is executed using the guest label via setexeccon()
> + - guest domains need to connect to swtpm UNIX sockets
> + - swtpm log access may traverse a var_log_t symlink
> +   (e.g. /var/log -> volatile/log)
> + - qemu ramfb uses memfd-backed shared memory which requires
> +   mapping svirt_tmpfs_t files
> +
> +Add file contexts for swtpm, allow the required relabel
> +operations, permit guest socket connections, allow guest
> +domains to search generic log paths using the existing logging
> +interface, and enable execution of swtpm under guest
> +virtualization domains.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/commit/61ec9616974d6cdc7ca06991fb217eb0589890f9]
> +Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +(cherry picked from commit 61ec9616974d6cdc7ca06991fb217eb0589890f9)
> +---
> + policy/modules/services/virt.fc |  3 +++
> + policy/modules/services/virt.te | 18 ++++++++++++++----
> + 2 files changed, 17 insertions(+), 4 deletions(-)
> +
> +diff --git a/policy/modules/services/virt.fc b/policy/modules/services/virt.fc
> +index a890ee24f..cded8d72e 100644
> +--- a/policy/modules/services/virt.fc
> ++++ b/policy/modules/services/virt.fc
> +@@ -35,6 +35,7 @@ HOME_DIR/VirtualMachines/isos(/.*)?	gen_context(system_u:object_r:virt_content_t
> + /usr/bin/fence_virtd	--	gen_context(system_u:object_r:virsh_exec_t,s0)
> + /usr/bin/libvirt-qmf	--	gen_context(system_u:object_r:virt_qmf_exec_t,s0)
> + /usr/bin/libvirtd	--	gen_context(system_u:object_r:virtd_exec_t,s0)
> ++/usr/bin/swtpm  	--	gen_context(system_u:object_r:swtpm_exec_t,s0)
> + /usr/bin/virsh		--	gen_context(system_u:object_r:virsh_exec_t,s0)
> + /usr/bin/virtlockd	--	gen_context(system_u:object_r:virtlockd_exec_t,s0)
> + /usr/bin/virtlogd	--	gen_context(system_u:object_r:virtlogd_exec_t,s0)
> +@@ -55,9 +56,11 @@ HOME_DIR/VirtualMachines/isos(/.*)?	gen_context(system_u:object_r:virt_content_t
> + /var/lib/libvirt/isos(/.*)?	gen_context(system_u:object_r:virt_content_t,s0)
> + /var/lib/libvirt/qemu(/.*)?	gen_context(system_u:object_r:svirt_runtime_t,s0-mls_systemhigh)
> + /var/lib/libvirt/lockd(/.*)?	gen_context(system_u:object_r:virtlockd_var_lib_t,s0)
> ++/var/lib/swtpm-localca(/.*)?    gen_context(system_u:object_r:virt_var_lib_t,s0)
> +
> + /var/log/log(/.*)?	gen_context(system_u:object_r:virt_log_t,s0)
> + /var/log/libvirt(/.*)?	gen_context(system_u:object_r:virt_log_t,s0)
> ++/var/log/swtpm(/.*)?    gen_context(system_u:object_r:virt_log_t,s0)
> + /var/log/vdsm(/.*)?	gen_context(system_u:object_r:virt_log_t,s0)
> +
> + /var/vdsm(/.*)?		gen_context(system_u:object_r:virt_runtime_t,s0)
> +diff --git a/policy/modules/services/virt.te b/policy/modules/services/virt.te
> +index 0f6dc341e..e0eb28fd1 100644
> +--- a/policy/modules/services/virt.te
> ++++ b/policy/modules/services/virt.te
> +@@ -120,6 +120,9 @@ type svirt_runtime_t alias svirt_var_run_t;
> + files_runtime_file(svirt_runtime_t)
> + mls_trusted_object(svirt_runtime_t)
> +
> ++type swtpm_exec_t;
> ++domain_entry_file(virt_domain, swtpm_exec_t)
> ++
> + type virt_image_t; # customizable
> + virt_image(virt_image_t)
> + files_mountpoint(virt_image_t)
> +@@ -230,7 +233,7 @@ allow virt_domain self:netlink_kobject_uevent_socket create_socket_perms;
> + allow virt_domain self:netlink_route_socket r_netlink_socket_perms;
> + allow virt_domain self:shm create_shm_perms;
> + allow virt_domain self:tcp_socket create_stream_socket_perms;
> +-allow virt_domain self:unix_stream_socket { accept listen };
> ++allow virt_domain self:unix_stream_socket { accept connectto listen };
> + allow virt_domain self:unix_dgram_socket sendto;
> +
> + allow virt_domain virtd_t:fd use;
> +@@ -257,8 +260,10 @@ stream_connect_pattern(virt_domain, virt_runtime_t, virtlockd_run_t, virtlockd_t
> +
> + dontaudit virt_domain virt_tmpfs_type:file { read write };
> +
> +-append_files_pattern(virt_domain, virt_log_t, virt_log_t)
> ++# qemu ramfb uses memfd-backed shared memory requiring mmap
> ++allow virt_domain svirt_tmpfs_t:file map;
> +
> ++append_files_pattern(virt_domain, virt_log_t, virt_log_t)
> + append_files_pattern(virt_domain, virt_var_lib_t, virt_var_lib_t)
> +
> + kernel_read_system_state(virt_domain)
> +@@ -320,6 +325,7 @@ term_getattr_pty_fs(virt_domain)
> + term_use_generic_ptys(virt_domain)
> + term_use_ptmx(virt_domain)
> +
> ++logging_search_logs(virt_domain)
> + logging_send_syslog_msg(virt_domain)
> +
> + miscfiles_read_localization(virt_domain)
> +@@ -499,6 +505,7 @@ filetrans_pattern(virtd_t, virt_home_t, virt_content_t, dir, "isos")
> + allow virtd_t virtd_keytab_t:file read_file_perms;
> +
> + allow virtd_t svirt_runtime_t:file relabel_file_perms;
> ++allow virtd_t svirt_runtime_t:sock_file relabel_sock_file_perms;
> + allow virtd_t svirt_runtime_t:dir { mounton relabel_dir_perms };
> + manage_dirs_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)
> + manage_files_pattern(virtd_t, svirt_runtime_t, svirt_runtime_t)
> +@@ -558,15 +565,18 @@ manage_lnk_files_pattern(virtd_t, virt_lock_t, virt_lock_t)
> + files_lock_filetrans(virtd_t, virt_lock_t, { dir file lnk_file })
> +
> + manage_dirs_pattern(virtd_t, virt_log_t, virt_log_t)
> +-append_files_pattern(virtd_t, virt_log_t, virt_log_t)
> ++write_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + create_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + read_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + setattr_files_pattern(virtd_t, virt_log_t, virt_log_t)
> ++relabel_files_pattern(virtd_t, virt_log_t, virt_log_t)
> + logging_log_filetrans(virtd_t, virt_log_t, { file dir })
> +
> + manage_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> + manage_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> + manage_sock_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> ++relabel_dirs_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> ++relabel_files_pattern(virtd_t, virt_var_lib_t, virt_var_lib_t)
> + files_var_lib_filetrans(virtd_t, virt_var_lib_t, { file dir })
> +
> + manage_dirs_pattern(virtd_t, virt_runtime_t, virt_runtime_t)
> +@@ -583,7 +593,7 @@ stream_connect_pattern(virtd_t, { virt_image_type svirt_runtime_t }, { virt_imag
> + stream_connect_pattern(virtd_t, virt_runtime_t, virtlockd_run_t, virtlockd_t)
> + stream_connect_pattern(virtd_t, virt_runtime_t, virtlogd_run_t, virtlogd_t)
> +
> +-can_exec(virtd_t, virt_tmp_t)
> ++can_exec(virtd_t, { swtpm_exec_t virt_tmp_t })
> +
> + kernel_read_system_state(virtd_t)
> + kernel_read_network_state(virtd_t)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch b/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch
> new file mode 100644
> index 0000000..f27fa77
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0009-policy-modules-services-virt-mount-namespace-cleanup.patch
> @@ -0,0 +1,58 @@
> +From f0a5bd3b3998cef71dfbed94af08f57c3928371e Mon Sep 17 00:00:00 2001
> +From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +Date: Wed, 18 Nov 2026 15:51:38 -0800
> +Subject: [PATCH 2/2] virt: allow libvirt to unmount /dev in QEMU namespaces
> +
> +Libvirt creates a private mount namespace while setting up a
> +QEMU domain. The namespace initially contains the inherited
> +/dev mount tree.
> +
> +During namespace setup, qemuDomainUnshareNamespace() preserves
> +mounts below /dev and explicitly detaches the inherited /dev
> +mount with:
> +
> +  umount2("/dev", MNT_DETACH)
> +
> +SELinux denies this operation for virtd_t when /dev is labeled
> +device_t:
> +
> +  avc: denied { unmount } for comm="rpc-libvirtd"
> +  scontext=system_u:system_r:virtd_t:s0
> +  tcontext=system_u:object_r:device_t:s0
> +  tclass=filesystem
> +
> +Allow virtd_t to unmount the device filesystem using the
> +existing dev_unmount_fs() interface.
> +
> +Validated on AArch64 with a Windows 11 IoT guest. The loaded
> +policy was verified to grant device_t filesystem unmount
> +access to virtd_t without granting tmpfs_t, hugetlbfs_t, or
> +devpts_t filesystem unmount access.
> +
> +VM start/destroy/start cycles completed successfully in both
> +permissive and enforcing modes. No additional filesystem
> +unmount AVCs were observed, and no stale mounts remained under
> +/run/libvirt/qemu.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/commit/4643998d0c60999be10dbc626aa780ba60d60c25]
> +Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> +(cherry picked from commit 4643998d0c60999be10dbc626aa780ba60d60c25)
> +---
> + policy/modules/services/virt.te | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/policy/modules/services/virt.te b/policy/modules/services/virt.te
> +index e0eb28fd1..e9dc0bf6c 100644
> +--- a/policy/modules/services/virt.te
> ++++ b/policy/modules/services/virt.te
> +@@ -640,6 +640,7 @@ dev_relabel_generic_usb_dev(virtd_t)
> + dev_relabel_all_dev_nodes(virtd_t)
> + dev_relabel_generic_symlinks(virtd_t)
> + dev_mounton(virtd_t)
> ++dev_unmount_fs(virtd_t)
> +
> + domain_use_interactive_fds(virtd_t)
> + domain_read_all_domains_state(virtd_t)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
> index 0546756..9484e32 100644
> --- a/recipes-security/refpolicy/refpolicy_common.inc
> +++ b/recipes-security/refpolicy/refpolicy_common.inc
> @@ -75,6 +75,8 @@ SRC_URI += " \
>           file://0057-policy-modules-system-systemd-make-_systemd_t-MLS-tr.patch \
>           file://0058-policy-modules-system-logging-make-syslogd_runtime_t.patch \
>           file://0059-unconfined-allow-perf-event-access-for-unconfined-do.patch \
> +        file://0008-policy-modules-services-virt-add-swtpm-support.patch \
> +        file://0009-policy-modules-services-virt-mount-namespace-cleanup.patch \
>           "
>   
>   S = "${UNPACKDIR}/refpolicy"

