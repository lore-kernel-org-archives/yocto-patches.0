Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2771.1796691898812326700
 for <yocto-patches@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 17:04:59 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wBnFNoeVxdr0p4AAA--.843S3;
	Tue, 08 Dec 2026 09:02:22 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAD3iGm2VxdrExJOAA--.38222S2;
	Tue, 08 Dec 2026 09:04:54 +0800 (CST)
Message-ID: <e9011cd6-5341-4db6-ad30-76ffb2c1c1e2@cetc.com.cn>
Date: Tue, 8 Dec 2026 09:04:54 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [PATCH 1/1] refpolicy: backport pipewire and cdi
 updates
To: yocto-patches@lists.yoctoproject.org
Cc: rchiluka@qti.qualcomm.com, ievlogie@qti.qualcomm.com,
 Kemal Rasim Sh <kshakir@qti.qualcomm.com>
References: <20261207132849.1349047-1-kshakir@qti.qualcomm.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261207132849.1349047-1-kshakir@qti.qualcomm.com>
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAD3iGm2VxdrExJOAA--.38222S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYPCmsWt+sFsAABsX
X-CM-DELIVERINFO: =?B?ioKn4ac9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOEkTYeE62+DeeO976bFwx8sRe4OCL7q2SBbdFjmEJctmuRusHuLmT96Y+V+tL+IV5SdE
	iZwsRAmaVl0U3Ull6+YvO8QGucCo99WT0s/0VcYf9i6R4zDjrgG5qr9e4/rqqg==
X-Coremail-Antispam: 1Uk129KBj9fXoWfXr4kWrWDCw13tr48Cw4ftFc_yoW5AF1kCo
	WfGwn7XF97AF18AFWIkFsxGFyj9395Ww48Xry5GryUJF1rJFyDZr4xZwnrXw15WF1kXr15
	JryUJry5uFWxta15l-sFpf9Il3svdjkaLaAFLSUrUUUUUb8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn5xqx4xG64xvF2IEw4CE5I8CrVC2j2Wlc2xSY4AK67AK6w7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYr7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	GVWUXwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxkIecxEwVAFwVWkMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuY
	vjxUFYL9UUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Tue, 08 Dec 2026 01:05:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5691
Content-Type: text/plain; charset="utf-8"; format="flowed"

Hi Kemal,

For master branch, you only need to bump SRCREV to include these fixes.

For LTS branches, you need to do backport. But these backported patches 
need to be in refpolicy_common.inc because they apply to all refpolicy 
variants.

A kind reminder: this patch does not have [meta-selinux] in the title.

Regards,
Qi

On 12/7/26 21:28, Kemal Rasim Sh (Consultant) via yocto-patches wrote:
> Backport upstream refpolicy changes required for PipeWire
> support in containerized environments on the wrynose
> branch.
>
> The backport includes:
> - labeling CDI runtimes as container_runtime_t
> - allowing dockerd to connect to PipeWire sockets
> - adding SELinux policy support for the PipeWire daemon
>
> Update refpolicy-targeted to include the backported
> patches.
>
> Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> ---
>   .../refpolicy/refpolicy-targeted_git.bb       |   3 +
>   ...Label-run-cdi-as-container_runtime_t.patch |  52 ++
>   ...allow-dockerd-to-connect-to-pipewire.patch |  47 ++
>   ...olicy-for-PipeWire-multimedia-daemon.patch | 580 ++++++++++++++++++
>   4 files changed, 682 insertions(+)
>   create mode 100644 recipes-security/refpolicy/refpolicy/0008-container-Label-run-cdi-as-container_runtime_t.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0009-docker-allow-dockerd-to-connect-to-pipewire.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
>
> diff --git a/recipes-security/refpolicy/refpolicy-targeted_git.bb b/recipes-security/refpolicy/refpolicy-targeted_git.bb
> index b4bec46..4c7c2af 100644
> --- a/recipes-security/refpolicy/refpolicy-targeted_git.bb
> +++ b/recipes-security/refpolicy/refpolicy-targeted_git.bb
> @@ -14,4 +14,7 @@ include refpolicy_${PV}.inc
>   SRC_URI += " \
>           file://0001-refpolicy-targeted-Revert-users-Move-unconfined_u-definition-to-unconfi.patch \
>           file://0002-refpolicy-targeted-make-unconfined_u-the-default-sel.patch \
> +        file://0008-container-Label-run-cdi-as-container_runtime_t.patch \
> +        file://0009-docker-allow-dockerd-to-connect-to-pipewire.patch \
> +        file://0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch \
>           "
> diff --git a/recipes-security/refpolicy/refpolicy/0008-container-Label-run-cdi-as-container_runtime_t.patch b/recipes-security/refpolicy/refpolicy/0008-container-Label-run-cdi-as-container_runtime_t.patch
> new file mode 100644
> index 0000000..9c57de7
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0008-container-Label-run-cdi-as-container_runtime_t.patch
> @@ -0,0 +1,52 @@
> +From 6fbd66150ea407a697922da73bb3515bc4cc61d8 Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Tue, 1 Dec 2026 16:14:19 +0200
> +Subject: [PATCH 8/8] container: Label /run/cdi as container_runtime_t
> +
> +The Container Device Interface (CDI) specification defines two
> +default locations for CDI specification files:
> +
> +  /etc/cdi
> +  /run/cdi
> +
> +While /etc/cdi contains persistent CDI configuration and is labeled
> +as container_config_t, the /run/cdi directory contains runtime-generated
> +CDI specifications that are recreated dynamically and do not persist
> +across reboots.
> +
> +Without a dedicated label, /run/cdi inherits the generic var_run_t
> +type, preventing containerd from monitoring CDI specifications and
> +resulting in denials such as:
> +
> +  avc: denied { watch } for pid=917 comm="containerd"
> +  path="/run/cdi" dev="tmpfs" ino=5459
> +  scontext=system_u:system_r:dockerd_t:s0
> +  tcontext=system_u:object_r:var_run_t:s0
> +  tclass=dir
> +
> +Label /run/cdi as container_runtime_t to match its runtime nature
> +and allow container runtimes to access and monitor CDI specifications
> +stored in the runtime CDI directory.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1295]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/container.fc | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/policy/modules/services/container.fc b/policy/modules/services/container.fc
> +index fbeec81db..3944888f0 100644
> +--- a/policy/modules/services/container.fc
> ++++ b/policy/modules/services/container.fc
> +@@ -44,6 +44,7 @@ HOME_DIR/\.docker(/.*)?		gen_context(system_u:object_r:container_conf_home_t,s0)
> + /etc/docker(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> + /etc/containerd(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> +
> ++/run/cdi(/.*)?		gen_context(system_u:object_r:container_runtime_t,s0)
> + /run/containers(/.*)?		gen_context(system_u:object_r:container_runtime_t,s0)
> + /run/crun(/.*)?		gen_context(system_u:object_r:container_runtime_t,s0)
> + /run/libpod(/.*)?		gen_context(system_u:object_r:container_runtime_t,s0)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0009-docker-allow-dockerd-to-connect-to-pipewire.patch b/recipes-security/refpolicy/refpolicy/0009-docker-allow-dockerd-to-connect-to-pipewire.patch
> new file mode 100644
> index 0000000..86c006c
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0009-docker-allow-dockerd-to-connect-to-pipewire.patch
> @@ -0,0 +1,47 @@
> +From f25d2311a830be56dbbd274c7196c680987478fd Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Wed, 2 Dec 2026 13:30:24 +0200
> +Subject: [PATCH 9/9] docker: allow dockerd to connect to pipewire
> +
> +Extend the existing dockerd_connect_user_services
> +tunable to include PipeWire support by adding:
> +
> +    pipewire_stream_connect(dockerd_t)
> +
> +This allows dockerd to communicate with PipeWire user
> +session services when the tunable is enabled.
> +
> +The rule is wrapped in an optional_policy block so it
> +is only applied when the PipeWire policy module is
> +present.
> +
> +This brings PipeWire support in line with the existing
> +PulseAudio and Wayland permissions.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1296]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/docker.te | 6 ++++++
> + 1 file changed, 6 insertions(+)
> +
> +diff --git a/policy/modules/services/docker.te b/policy/modules/services/docker.te
> +index c038a7ba3..db6ee3c45 100644
> +--- a/policy/modules/services/docker.te
> ++++ b/policy/modules/services/docker.te
> +@@ -93,6 +93,12 @@ ifdef(`init_systemd',`
> + 	init_stop_generic_units(dockerd_t)
> + ')
> +
> ++optional_policy(`
> ++	tunable_policy(`dockerd_connect_user_services',`
> ++		pipewire_stream_connect(dockerd_t)
> ++	')
> ++')
> ++
> + optional_policy(`
> + 	tunable_policy(`dockerd_connect_user_services',`
> + 		pulseaudio_stream_connect(dockerd_t)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch b/recipes-security/refpolicy/refpolicy/0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
> new file mode 100644
> index 0000000..b57a11e
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0010-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
> @@ -0,0 +1,580 @@
> +From 74cdfe59a8da9493516e1b510f0568fa36d5b75c Mon Sep 17 00:00:00 2001
> +From: Chiluka Rohith <rchiluka@qti.qualcomm.com>
> +Date: Thu, 30 Apr 2026 14:59:49 +0530
> +Subject: [PATCH 10/10] pipewire: add policy for PipeWire multimedia daemon
> +
> +Add a new SELinux policy module for the PipeWire multimedia daemon.
> +PipeWire is a low-latency audio/video server that replaces PulseAudio
> +and JACK on modern Linux systems.
> +
> +The policy supports two mutually exclusive modes selected at build time
> +via ifdef(`pipewire_system_service'):
> +
> +User-service mode (default):
> +- userdom_user_application_domain for pipewire_t
> +- Role access via pipewire_role template in .if, called from
> +  unprivuser.te and staff.te following the pulseaudio_role pattern
> +- Runtime socket directory under $XDG_RUNTIME_DIR/pipewire via
> +  userdom_user_runtime_filetrans
> +- Home state under ~/.local/share/pipewire (pipewire_home_t)
> +- systemd --user integration via systemd_user_daemon_domain and
> +  systemd_user_app_status/systemd_user_app_socket_create
> +- Session D-Bus via dbus_all_session_bus_client and
> +  dbus_connect_all_session_bus
> +- Validated on Fedora VM (aarch64) in enforcing mode
> +
> +System-service mode (ifdef pipewire_system_service):
> +- init_daemon_domain for pipewire_t
> +- dac_override for /dev/snd/* access when running as system user
> +- Persistent state under /var/lib/pipewire (pipewire_var_lib_t)
> +- Runtime socket under /run/pipewire via files_runtime_filetrans
> +- DMA buffer access via dev_rw_dma_dev
> +- System D-Bus registration via dbus_system_domain
> +
> +Common to both modes:
> +- pipewire_client_t: separate domain for pw-cat and client utilities
> +  (pw-play, pw-record etc. are symlinks to pw-cat and inherit its label)
> +- ALSA sound device access via dev_read_sound/dev_write_sound
> +- Shared memory (memfd) via pipewire_tmpfs_t for zero-copy audio buffers
> +- sysfs read for hardware discovery, procfs read for scheduling info
> +- NSS lookups via auth_use_nsswitch
> +- ALSA config via alsa_read_config (optional)
> +- RTKit scheduling via rtkit_scheduled (optional)
> +- PulseAudio compatibility via pulseaudio_stream_connect (optional)
> +- Suppress harmless /proc scan denials via
> +  domain_dontaudit_read_all_domains_state
> +
> +Interfaces added in pipewire.if:
> +- pipewire_role: 4-arg template matching pulseaudio_role pattern
> +- pipewire_stream_connect: connect to daemon socket
> +- pipewire_rw_stream_sockets: post-connect socket I/O
> +- pipewire_rw_tmpfs_files: shared memory buffer access
> +- pipewire_use_fds / pipewire_use_client_fds: fd inheritance
> +- pipewire_domtrans / pipewire_domtrans_client: domain transitions
> +- pipewire_read_home_files: read pipewire home content
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1109]
> +
> +Signed-off-by: Chiluka Rohith <rchiluka@qti.qualcomm.com>
> +---
> + policy/modules/apps/pipewire.fc    |  21 +++
> + policy/modules/apps/pipewire.if    | 225 +++++++++++++++++++++++++++++
> + policy/modules/apps/pipewire.te    | 214 +++++++++++++++++++++++++++
> + policy/modules/roles/staff.te      |   4 +
> + policy/modules/roles/unprivuser.te |   4 +
> + 5 files changed, 468 insertions(+)
> + create mode 100644 policy/modules/apps/pipewire.fc
> + create mode 100644 policy/modules/apps/pipewire.if
> + create mode 100644 policy/modules/apps/pipewire.te
> +
> +diff --git a/policy/modules/apps/pipewire.fc b/policy/modules/apps/pipewire.fc
> +new file mode 100644
> +index 000000000..10276c7d9
> +--- /dev/null
> ++++ b/policy/modules/apps/pipewire.fc
> +@@ -0,0 +1,21 @@
> ++# PipeWire daemon executable.
> ++/usr/bin/pipewire		--	gen_context(system_u:object_r:pipewire_exec_t,s0)
> ++
> ++# pw-cat is a standalone client utility (plays/captures audio via a running
> ++# PipeWire daemon); it runs in pipewire_client_t, not pipewire_t.
> ++# pw-play, pw-record, pw-midiplay etc. are symlinks to pw-cat and
> ++# automatically inherit this label — no separate entries needed.
> ++/usr/bin/pw-cat			--	gen_context(system_u:object_r:pipewire_client_exec_t,s0)
> ++
> ++# System-service runtime directory (/run/pipewire).
> ++/run/pipewire(/.*)?		gen_context(system_u:object_r:pipewire_runtime_t,s0)
> ++
> ++# User-session runtime sockets live under $XDG_RUNTIME_DIR/pipewire and are
> ++# labelled at runtime via userdom_user_runtime_filetrans; no static entry needed.
> ++
> ++# Persistent system-service state.
> ++/var/lib/pipewire(/.*)?		gen_context(system_u:object_r:pipewire_var_lib_t,s0)
> ++
> ++# User home configuration and state.
> ++HOME_DIR/\.config/pipewire(/.*)?	gen_context(system_u:object_r:pipewire_home_t,s0)
> ++HOME_DIR/\.local/share/pipewire(/.*)?	gen_context(system_u:object_r:pipewire_home_t,s0)
> +diff --git a/policy/modules/apps/pipewire.if b/policy/modules/apps/pipewire.if
> +new file mode 100644
> +index 000000000..f24a7466f
> +--- /dev/null
> ++++ b/policy/modules/apps/pipewire.if
> +@@ -0,0 +1,225 @@
> ++## <summary>PipeWire multimedia daemon.</summary>
> ++
> ++########################################
> ++## <summary>
> ++##	Role access for PipeWire (user-service mode).
> ++##	Call this from unprivuser.te / staff.te in the same
> ++##	way pulseaudio_role is called.
> ++## </summary>
> ++## <param name="role_prefix">
> ++##	<summary>
> ++##	The prefix of the user role (e.g., "user" for user_r).
> ++##	</summary>
> ++## </param>
> ++## <param name="user_domain">
> ++##	<summary>
> ++##	User domain for the role (e.g., user_t).
> ++##	</summary>
> ++## </param>
> ++## <param name="user_exec_domain">
> ++##	<summary>
> ++##	User exec domain for execute and transition access
> ++##	(e.g., user_application_exec_domain).
> ++##	</summary>
> ++## </param>
> ++## <param name="role">
> ++##	<summary>
> ++##	Role allowed access (e.g., user_r).
> ++##	</summary>
> ++## </param>
> ++#
> ++template(`pipewire_role',`
> ++	gen_require(`
> ++		attribute_role pipewire_roles;
> ++		type pipewire_t, pipewire_exec_t;
> ++		type pipewire_client_t, pipewire_client_exec_t;
> ++		type pipewire_home_t, pipewire_tmpfs_t, pipewire_runtime_t;
> ++	')
> ++
> ++	roleattribute $4 pipewire_roles;
> ++
> ++	domtrans_pattern($2, pipewire_exec_t, pipewire_t)
> ++	domtrans_pattern($3, pipewire_exec_t, pipewire_t)
> ++	domtrans_pattern($2, pipewire_client_exec_t, pipewire_client_t)
> ++	domtrans_pattern($3, pipewire_client_exec_t, pipewire_client_t)
> ++
> ++	allow $3 pipewire_t:process { ptrace signal_perms };
> ++	allow $3 pipewire_t:fd use;
> ++	ps_process_pattern($3, pipewire_t)
> ++
> ++	allow pipewire_t $3:unix_stream_socket connectto;
> ++	allow pipewire_t $3:process signull;
> ++
> ++	# Allow the user domain to manage and relabel pipewire home state files
> ++	# (e.g. restorecon after reinstall, stale file cleanup).
> ++	allow $2 pipewire_home_t:dir { manage_dir_perms relabel_dir_perms };
> ++	allow $2 pipewire_home_t:file { mmap_manage_file_perms relabel_file_perms };
> ++	allow $2 pipewire_home_t:lnk_file { manage_lnk_file_perms relabel_lnk_file_perms };
> ++
> ++	# Allow the user domain to manage and relabel runtime sock files
> ++	# (e.g. stale socket cleanup after daemon crash).
> ++	allow $2 pipewire_runtime_t:dir { manage_dir_perms relabel_dir_perms };
> ++	allow $2 pipewire_runtime_t:sock_file { manage_sock_file_perms relabel_sock_file_perms };
> ++
> ++	# Allow the user domain to manage shared memory files created by the daemon.
> ++	pipewire_mmap_rw_tmpfs_files($2)
> ++	allow $2 pipewire_tmpfs_t:file relabel_file_perms;
> ++
> ++	optional_policy(`
> ++		systemd_user_app_status($1, pipewire_t)
> ++		systemd_user_app_socket_create($1, pipewire_t, pipewire_runtime_t)
> ++	')
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Execute a domain transition to run the PipeWire daemon.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed to transition.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_domtrans',`
> ++	gen_require(`
> ++		type pipewire_t, pipewire_exec_t;
> ++	')
> ++
> ++	corecmd_search_bin($1)
> ++	domtrans_pattern($1, pipewire_exec_t, pipewire_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Execute a domain transition to run a PipeWire client utility
> ++##	(e.g. pw-cat).
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed to transition.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_domtrans_client',`
> ++	gen_require(`
> ++		type pipewire_client_t, pipewire_client_exec_t;
> ++	')
> ++
> ++	corecmd_search_bin($1)
> ++	domtrans_pattern($1, pipewire_client_exec_t, pipewire_client_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Connect to the PipeWire daemon over a Unix stream socket.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_stream_connect',`
> ++	gen_require(`
> ++		type pipewire_t, pipewire_runtime_t;
> ++	')
> ++
> ++	files_search_runtime($1)
> ++	stream_connect_pattern($1, pipewire_runtime_t, pipewire_runtime_t, pipewire_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Read and write connected PipeWire daemon stream sockets.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_rw_stream_sockets',`
> ++	gen_require(`
> ++		type pipewire_t;
> ++	')
> ++
> ++	allow $1 pipewire_t:unix_stream_socket rw_socket_perms;
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Allow a domain to use file descriptors passed from PipeWire.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_use_fds',`
> ++	gen_require(`
> ++		type pipewire_t;
> ++	')
> ++
> ++	allow $1 pipewire_t:fd use;
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Use file descriptors inherited from PipeWire clients.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_use_client_fds',`
> ++	gen_require(`
> ++		type pipewire_client_t;
> ++	')
> ++
> ++	allow $1 pipewire_client_t:fd use;
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Allow a domain to read, write, and map PipeWire shared memory (tmpfs) files.
> ++##	These are memfd files passed between the daemon and its clients for
> ++##	zero-copy audio buffer sharing.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_mmap_rw_tmpfs_files',`
> ++	gen_require(`
> ++		type pipewire_tmpfs_t;
> ++	')
> ++
> ++	fs_search_tmpfs($1)
> ++	mmap_rw_files_pattern($1, pipewire_tmpfs_t, pipewire_tmpfs_t)
> ++')
> ++
> ++########################################
> ++## <summary>
> ++##	Allow a domain to read PipeWire home directory content.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`pipewire_read_home_files',`
> ++	gen_require(`
> ++		type pipewire_home_t;
> ++	')
> ++
> ++	userdom_search_user_home_dirs($1)
> ++	read_files_pattern($1, pipewire_home_t, pipewire_home_t)
> ++	read_lnk_files_pattern($1, pipewire_home_t, pipewire_home_t)
> ++')
> +diff --git a/policy/modules/apps/pipewire.te b/policy/modules/apps/pipewire.te
> +new file mode 100644
> +index 000000000..a30e2da62
> +--- /dev/null
> ++++ b/policy/modules/apps/pipewire.te
> +@@ -0,0 +1,214 @@
> ++policy_module(pipewire)
> ++
> ++########################################
> ++#
> ++# Declarations
> ++#
> ++
> ++## <desc>
> ++##	<p>
> ++##	Run PipeWire as a system-wide daemon launched by the systemd system
> ++##	instance.  When false (default), PipeWire runs as a per-user session
> ++##	service launched by systemd --user.
> ++##	Define pipewire_system_service at build time to enable system-service mode.
> ++##	</p>
> ++## </desc>
> ++
> ++attribute_role pipewire_roles;
> ++
> ++#
> ++# pipewire_t — the PipeWire multimedia daemon.
> ++#
> ++type pipewire_t;
> ++type pipewire_exec_t;
> ++ifdef(`pipewire_system_service',`
> ++	init_daemon_domain(pipewire_t, pipewire_exec_t)
> ++',`
> ++	userdom_user_application_domain(pipewire_t, pipewire_exec_t)
> ++	role pipewire_roles types pipewire_t;
> ++')
> ++
> ++#
> ++# pipewire_client_t — domain for pw-cat and other PipeWire client utilities.
> ++# pw-cat, pw-play, pw-record, etc. are standalone clients that connect to a
> ++# running PipeWire daemon; they are separate programs and must not run in
> ++# pipewire_t.
> ++#
> ++type pipewire_client_t;
> ++type pipewire_client_exec_t;
> ++userdom_user_application_domain(pipewire_client_t, pipewire_client_exec_t)
> ++role pipewire_roles types pipewire_client_t;
> ++
> ++type pipewire_home_t alias pipewire_var_lib_t;
> ++userdom_user_home_content(pipewire_home_t)
> ++
> ++type pipewire_runtime_t;
> ++files_runtime_file(pipewire_runtime_t)
> ++
> ++type pipewire_tmpfs_t;
> ++userdom_user_tmpfs_file(pipewire_tmpfs_t)
> ++
> ++########################################
> ++#
> ++# pipewire_t — common policy (both system and user instances)
> ++#
> ++
> ++allow pipewire_t self:capability sys_nice;
> ++allow pipewire_t self:process { getsched setsched signal sigchld };
> ++allow pipewire_t self:fifo_file rw_fifo_file_perms;
> ++allow pipewire_t self:unix_stream_socket { create_stream_socket_perms connectto };
> ++
> ++# Manage the daemon's own runtime socket/pid directory.
> ++manage_dirs_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtime_t)
> ++manage_files_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtime_t)
> ++manage_sock_files_pattern(pipewire_t, pipewire_runtime_t, pipewire_runtime_t)
> ++
> ++# Shared memory (memfd) files passed to clients via file-descriptor passing
> ++# for zero-copy audio buffer sharing.
> ++mmap_manage_files_pattern(pipewire_t, pipewire_tmpfs_t, pipewire_tmpfs_t)
> ++fs_tmpfs_filetrans(pipewire_t, pipewire_tmpfs_t, file)
> ++
> ++# Audio hardware access.
> ++dev_read_sound(pipewire_t)
> ++dev_write_sound(pipewire_t)
> ++
> ++# Device enumeration via sysfs (discovering ALSA/USB audio devices at startup).
> ++dev_read_sysfs(pipewire_t)
> ++
> ++# Suppress noisy denials when PipeWire probes /proc/<pid>/status of other
> ++# processes during client enumeration; these are harmless stat-only calls.
> ++domain_dontaudit_read_all_domains_state(pipewire_t)
> ++
> ++# Read /proc state for scheduling and memory info.
> ++kernel_read_system_state(pipewire_t)
> ++
> ++files_read_etc_files(pipewire_t)
> ++files_read_usr_files(pipewire_t)
> ++files_map_usr_files(pipewire_t)
> ++
> ++logging_send_syslog_msg(pipewire_t)
> ++
> ++miscfiles_read_localization(pipewire_t)
> ++
> ++# NSS/name-service lookups to resolve user names for session ownership checks.
> ++auth_use_nsswitch(pipewire_t)
> ++
> ++# ALSA configuration files (/etc/alsa/*, ~/.asoundrc).
> ++optional_policy(`
> ++	alsa_read_config(pipewire_t)
> ++')
> ++
> ++# PulseAudio compatibility layer (pipewire-pulse connects to PulseAudio clients).
> ++optional_policy(`
> ++	pulseaudio_stream_connect(pipewire_t)
> ++')
> ++
> ++# Real-time scheduling priority via rtkit-daemon.
> ++optional_policy(`
> ++	rtkit_scheduled(pipewire_t)
> ++')
> ++
> ++# Read systemd journal for log correlation.
> ++optional_policy(`
> ++	systemd_read_journal_files(pipewire_t)
> ++')
> ++
> ++########################################
> ++#
> ++# pipewire_t — system-service-only policy
> ++#
> ++
> ++ifdef(`pipewire_system_service',`
> ++	# CAP_DAC_OVERRIDE is required to open /dev/snd/* devices that are owned
> ++	# by root:audio when PipeWire runs as a system-wide daemon (not as the
> ++	# session user).
> ++	allow pipewire_t self:capability dac_override;
> ++
> ++	# Persistent state directory under /var/lib/pipewire.
> ++	manage_dirs_pattern(pipewire_t, pipewire_var_lib_t, pipewire_var_lib_t)
> ++	manage_files_pattern(pipewire_t, pipewire_var_lib_t, pipewire_var_lib_t)
> ++	files_var_lib_filetrans(pipewire_t, pipewire_var_lib_t, { dir file })
> ++
> ++	# Runtime socket/pid directory transition under /run/pipewire.
> ++	files_runtime_filetrans(pipewire_t, pipewire_runtime_t, dir, "pipewire")
> ++
> ++	# DMA buffer access for zero-copy audio with hardware that supports it
> ++	# (e.g. /dev/dma_heap on newer kernels).
> ++	dev_rw_dma_dev(pipewire_t)
> ++
> ++	# System D-Bus registration (org.PipeWire.* service name on the system bus).
> ++	optional_policy(`
> ++		dbus_system_domain(pipewire_t, pipewire_exec_t)
> ++	')
> ++')
> ++
> ++########################################
> ++#
> ++# pipewire_t — user-service-only policy
> ++#
> ++
> ++ifndef(`pipewire_system_service',`
> ++	# Home directory state (~/.local/share/pipewire).
> ++	# mmap_manage_file_perms includes map permission needed for config file mmap.
> ++	manage_dirs_pattern(pipewire_t, pipewire_home_t, pipewire_home_t)
> ++	allow pipewire_t pipewire_home_t:file mmap_manage_file_perms;
> ++	manage_lnk_files_pattern(pipewire_t, pipewire_home_t, pipewire_home_t)
> ++
> ++	# Runtime socket directory transition under $XDG_RUNTIME_DIR/pipewire.
> ++	userdom_user_runtime_filetrans(pipewire_t, pipewire_runtime_t, dir, "pipewire")
> ++
> ++	# Session D-Bus (register org.PipeWire.* on the per-user session bus).
> ++	optional_policy(`
> ++		dbus_all_session_bus_client(pipewire_t)
> ++		dbus_connect_all_session_bus(pipewire_t)
> ++	')
> ++
> ++	# Allow systemd --user to start the user-service instance.
> ++	optional_policy(`
> ++		systemd_user_daemon_domain(user, pipewire_exec_t, pipewire_t)
> ++		systemd_user_daemon_domain(staff, pipewire_exec_t, pipewire_t)
> ++	')
> ++')
> ++
> ++########################################
> ++#
> ++# pipewire_client_t — pw-cat and other client utilities
> ++#
> ++# pw-cat is a standalone client that connects to a running PipeWire daemon
> ++# to play back or capture audio; it does not implement the daemon itself.
> ++#
> ++
> ++allow pipewire_client_t self:process { getsched signal };
> ++allow pipewire_client_t self:fifo_file rw_fifo_file_perms;
> ++allow pipewire_client_t self:unix_stream_socket { create_stream_socket_perms connectto };
> ++
> ++auth_use_nsswitch(pipewire_client_t)
> ++
> ++files_read_usr_files(pipewire_client_t)
> ++files_map_usr_files(pipewire_client_t)
> ++
> ++kernel_read_system_state(pipewire_client_t)
> ++
> ++miscfiles_read_localization(pipewire_client_t)
> ++
> ++# Connect to the PipeWire daemon socket and map its shared memory buffers.
> ++pipewire_stream_connect(pipewire_client_t)
> ++pipewire_rw_stream_sockets(pipewire_client_t)
> ++pipewire_mmap_rw_tmpfs_files(pipewire_client_t)
> ++pipewire_use_fds(pipewire_client_t)
> ++pipewire_use_client_fds(pipewire_t)
> ++
> ++# Read media files from the user's home, and allow capture tools such as
> ++# pw-record to manage user-selected output files in /tmp.
> ++userdom_read_user_home_content_files(pipewire_client_t)
> ++userdom_manage_user_tmp_files(pipewire_client_t)
> ++userdom_tmp_filetrans_user_tmp(pipewire_client_t, file)
> ++
> ++optional_policy(`
> ++	alsa_read_config(pipewire_client_t)
> ++')
> ++
> ++optional_policy(`
> ++	dbus_all_session_bus_client(pipewire_client_t)
> ++	dbus_connect_all_session_bus(pipewire_client_t)
> ++')
> +diff --git a/policy/modules/roles/staff.te b/policy/modules/roles/staff.te
> +index b464dc219..dfd4bfca8 100644
> +--- a/policy/modules/roles/staff.te
> ++++ b/policy/modules/roles/staff.te
> +@@ -166,6 +166,10 @@ ifndef(`distro_redhat',`
> + 		pulseaudio_role(staff, staff_t, staff_application_exec_domain, staff_r)
> + 	')
> +
> ++	optional_policy(`
> ++		pipewire_role(staff, staff_t, staff_application_exec_domain, staff_r)
> ++	')
> ++
> + 	optional_policy(`
> + 		pyzor_role(staff, staff_t, staff_application_exec_domain, staff_r)
> + 	')
> +diff --git a/policy/modules/roles/unprivuser.te b/policy/modules/roles/unprivuser.te
> +index d8d0e0278..888950f7c 100644
> +--- a/policy/modules/roles/unprivuser.te
> ++++ b/policy/modules/roles/unprivuser.te
> +@@ -134,6 +134,10 @@ ifndef(`distro_redhat',`
> + 		pulseaudio_role(user, user_t, user_application_exec_domain, user_r)
> + 	')
> +
> ++	optional_policy(`
> ++		pipewire_role(user, user_t, user_application_exec_domain, user_r)
> ++	')
> ++
> + 	optional_policy(`
> + 		pyzor_role(user, user_t, user_application_exec_domain, user_r)
> + 	')
> +--
> +2.43.0
> +

