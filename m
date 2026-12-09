Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3878.1796795013898681982
 for <yocto-patches@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 21:43:34 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wD3+OLm6RhrbzYBAA--.4974S3;
	Wed, 09 Dec 2026 13:40:54 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowADnd2iA6hhrHhtPAA--.42048S2;
	Wed, 09 Dec 2026 13:43:28 +0800 (CST)
Message-ID: <1b7ed1f1-5334-4517-904a-5d00e57b3fd5@cetc.com.cn>
Date: Wed, 9 Dec 2026 13:43:27 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [yocto-patches] [meta-selinux][wrynose][PATCH] refpolicy:
 backport wayland, docker and cdi updates
To: yocto-patches@lists.yoctoproject.org
Cc: rchiluka@qti.qualcomm.com, ievlogie@qti.qualcomm.com,
 Kemal Rasim Sh <kshakir@qti.qualcomm.com>
References: <20261208151126.3307282-1-kshakir@qti.qualcomm.com>
 <20261208151126.3307282-2-kshakir@qti.qualcomm.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261208151126.3307282-2-kshakir@qti.qualcomm.com>
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowADnd2iA6hhrHhtPAA--.42048S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYQCmsYCWsSOwABsk
X-CM-DELIVERINFO: =?B?lCq+T6c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOEvcap4Kw3ViopOTCp/rMdfLl7H1e18FrYYYtPTmHcDxit1SZjQa+ZN9pon0NdYHWEVk
	mgKNyl01ZSgBQrfJ7VLbxtQOQVjz7kODgR6Mz8VwrXR3sNvmPnLXeJecBUIRtQ==
X-Coremail-Antispam: 1Uk129KBj9fXoWDWw18ZrW8Cr45ZFWDtF47GFX_yoW3GrW3Ao
	WfGws7XF97AFy8AFWIkFsrGFyj9395Ww4xXry5GryUJF1rJFyUAF4xZwnrJw15WF1kXr15
	Jry5Jry5uFWxta15l-sFpf9Il3svdjkaLaAFLSUrUUUUUb8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn5kqx4xG64xvF2IEw4CE5I8CrVC2j2Wlc2xSY4AK67AK6r4rYxn0WfAS
	r-VFAUDa7-sFnT9fnUUIcSsGvfJTRUUUbcAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI
	8I6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJ
	M28CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2I
	x0cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r10
	6r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuY
	vjxUw1v3UUUUU
List-Id: <yocto-patches.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto-patches@lists.yoctoproject.org>; Wed, 09 Dec 2026 05:43:37 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto-patches/message/5713
Content-Type: text/plain; charset="utf-8"; format="flowed"

Merged

Regards,
Qi

On 12/8/26 23:11, Kemal Rasim Sh (Consultant) via yocto-patches wrote:
> Backport several SELinux policy updates required for container
> multimedia workloads on wrynose.
>
> The backport includes:
> - Wayland socket labeling and stream connection support.
> - Docker access to user services through a policy-controlled
>    tunable.
> - Support for mounting on XDG Downloads directories through a
>    tunable-controlled policy path.
> - CDI configuration and runtime directory labeling for
>    containerd device discovery.
> - PipeWire policy updates required for multimedia integration.
>
> These changes align wrynose SELinux policy behavior with newer
> upstream refpolicy updates and enable required functionality
> for Docker, Wayland, PipeWire and CDI-based container
> workflows.
>
> Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> ---
>   ...Label-run-cdi-as-container_runtime_t.patch |  52 ++
>   ...Add-wayland_stream_connect-interface.patch |  55 ++
>   ...allow-dockerd-to-connect-to-pipewire.patch |  47 ++
>   ...ckets-under-run-with-wayland_runtime.patch |  31 +
>   ...le-gated-optional-policy-for-dockerd.patch |  81 +++
>   ...olicy-for-PipeWire-multimedia-daemon.patch | 580 ++++++++++++++++++
>   ...e-for-mounting-on-Downloads-director.patch |  53 ++
>   ...le-for-mounting-on-XDG-Downloads-dir.patch |  56 ++
>   ...access-to-etc-cdi-for-CDI-configurat.patch |  41 ++
>   ...Label-run-cdi-as-container_runtime_t.patch |  52 ++
>   ...allow-dockerd-to-connect-to-pipewire.patch |  47 ++
>   ...olicy-for-PipeWire-multimedia-daemon.patch | 580 ++++++++++++++++++
>   .../refpolicy/refpolicy_common.inc            |   9 +
>   13 files changed, 1684 insertions(+)
>   create mode 100644 recipes-security/refpolicy/refpolicy/0060-container-Label-run-cdi-as-container_runtime_t.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0060-wayland-Add-wayland_stream_connect-interface.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0061-docker-allow-dockerd-to-connect-to-pipewire.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0061-wayland-Label-sockets-under-run-with-wayland_runtime.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0062-docker-Add-tunable-gated-optional-policy-for-dockerd.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0062-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0063-xdg-Add-interface-for-mounting-on-Downloads-director.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0064-docker-Add-tunable-for-mounting-on-XDG-Downloads-dir.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0065-container-Allow-access-to-etc-cdi-for-CDI-configurat.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0066-container-Label-run-cdi-as-container_runtime_t.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0067-docker-allow-dockerd-to-connect-to-pipewire.patch
>   create mode 100644 recipes-security/refpolicy/refpolicy/0068-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
>
> diff --git a/recipes-security/refpolicy/refpolicy/0060-container-Label-run-cdi-as-container_runtime_t.patch b/recipes-security/refpolicy/refpolicy/0060-container-Label-run-cdi-as-container_runtime_t.patch
> new file mode 100644
> index 0000000..9c57de7
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0060-container-Label-run-cdi-as-container_runtime_t.patch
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
> diff --git a/recipes-security/refpolicy/refpolicy/0060-wayland-Add-wayland_stream_connect-interface.patch b/recipes-security/refpolicy/refpolicy/0060-wayland-Add-wayland_stream_connect-interface.patch
> new file mode 100644
> index 0000000..6f4cf25
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0060-wayland-Add-wayland_stream_connect-interface.patch
> @@ -0,0 +1,55 @@
> +From 86ee8eb9fb4226ba11e02254b12278c9de446f8a Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Fri, 19 Jun 2026 13:30:02 +0300
> +Subject: [PATCH 2/3] wayland: Add wayland_stream_connect interface
> +
> +Add a new interface, wayland_stream_connect(), to allow domains to
> +connect to a Wayland compositor via a UNIX stream socket.
> +
> +This interface grants the necessary permissions to search the user
> +runtime directory and establish a stream connection to Wayland
> +compositor sockets labeled with wayland_runtime_t.
> +
> +Typical usage includes enabling confined domains (such as container
> +runtimes or applications) to communicate with the Wayland display server.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1166]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/session/wayland.if | 22 ++++++++++++++++++++++
> + 1 file changed, 22 insertions(+)
> +
> +diff --git a/policy/modules/session/wayland.if b/policy/modules/session/wayland.if
> +index 2812dcb30..bc4185c2a 100644
> +--- a/policy/modules/session/wayland.if
> ++++ b/policy/modules/session/wayland.if
> +@@ -99,3 +99,25 @@ interface(`wayland_client_sandboxed_domain',`
> +
> + 	typeattribute $1 wayland_client_sandboxed;
> + ')
> ++
> ++#########################################
> ++## <summary>
> ++##	Connect to the Wayland compositor
> ++##	using a UNIX domain stream socket.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`wayland_stream_connect',`
> ++	gen_require(`
> ++		type wayland_runtime_t;
> ++	')
> ++
> ++	files_search_runtime($1)
> ++	userdom_search_user_runtime($1)
> ++	allow $1 wayland_runtime_t:sock_file write_sock_file_perms;
> ++	allow $1 wayland_runtime_t:unix_stream_socket connectto;
> ++')
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0061-docker-allow-dockerd-to-connect-to-pipewire.patch b/recipes-security/refpolicy/refpolicy/0061-docker-allow-dockerd-to-connect-to-pipewire.patch
> new file mode 100644
> index 0000000..86c006c
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0061-docker-allow-dockerd-to-connect-to-pipewire.patch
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
> diff --git a/recipes-security/refpolicy/refpolicy/0061-wayland-Label-sockets-under-run-with-wayland_runtime.patch b/recipes-security/refpolicy/refpolicy/0061-wayland-Label-sockets-under-run-with-wayland_runtime.patch
> new file mode 100644
> index 0000000..bdaa5a6
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0061-wayland-Label-sockets-under-run-with-wayland_runtime.patch
> @@ -0,0 +1,31 @@
> +From d4a85ae3abdbac8065b6389a103723755866af2c Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Mon, 22 Jun 2026 15:49:44 +0300
> +Subject: [PATCH 3/3] wayland: Label sockets under /run with wayland_runtime_t
> +
> +On some embedded or single-user systems the Wayland socket
> +(e.g. wayland-0) is created directly under /run instead of
> +/run/user/<uid>/. The existing policy only covers per-user runtime
> +directories, leaving these sockets unlabeled.
> +
> +Add a file context rule for /run/wayland-* to ensure such sockets are
> +correctly labeled with wayland_runtime_t, aligning behavior across
> +different system configurations.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1166]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/session/wayland.fc | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/policy/modules/session/wayland.fc b/policy/modules/session/wayland.fc
> +index 73151efba..bd2ccc08e 100644
> +--- a/policy/modules/session/wayland.fc
> ++++ b/policy/modules/session/wayland.fc
> +@@ -1 +1,2 @@
> + /run/user/%{USERID}/wayland-.*	-s	gen_context(system_u:object_r:wayland_runtime_t,s0)
> ++/run/wayland-.*		-s	gen_context(system_u:object_r:wayland_runtime_t,s0)
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0062-docker-Add-tunable-gated-optional-policy-for-dockerd.patch b/recipes-security/refpolicy/refpolicy/0062-docker-Add-tunable-gated-optional-policy-for-dockerd.patch
> new file mode 100644
> index 0000000..2f00d1b
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0062-docker-Add-tunable-gated-optional-policy-for-dockerd.patch
> @@ -0,0 +1,81 @@
> +From fa9fde3e037f395cd2ecc10cc86aa5f413c4528c Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Fri, 19 Jun 2026 13:43:44 +0300
> +Subject: [PATCH 4/4] docker: Add tunable-gated optional policy for dockerd
> + access to user session services
> +
> +Introduce a new tunable to control whether the Docker daemon (dockerd_t)
> +may connect to user session services over UNIX stream sockets.
> +
> +This change adds the following interfaces:
> +
> +    pulseaudio_stream_connect(dockerd_t)
> +    wayland_stream_connect(dockerd_t)
> +
> +These permissions allow dockerd to communicate with PulseAudio and Wayland compositor
> +sockets typically located under /run/user/$UID, which is required for certain container
> +workloads that need access to the host audio or graphical display.
> +
> +The access is gated behind a new tunable:
> +
> +    dockerd_connect_user_services (default: off)
> +
> +When enabled, the rules are applied via tunable_policy(), providing
> +administrators explicit control using setsebool.
> +
> +Both interfaces remain wrapped in optional_policy blocks to ensure the
> +policy compiles and applies cleanly only when the corresponding PulseAudio
> +and Wayland policy modules are present.
> +
> +This approach improves compatibility with containerized desktop workloads
> +while maintaining secure-by-default behavior and modular SELinux policy design.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1167]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/docker.te | 21 +++++++++++++++++++++
> + 1 file changed, 21 insertions(+)
> +
> +diff --git a/policy/modules/services/docker.te b/policy/modules/services/docker.te
> +index f40713d12..cf45fc188 100644
> +--- a/policy/modules/services/docker.te
> ++++ b/policy/modules/services/docker.te
> +@@ -5,6 +5,15 @@ policy_module(docker)
> + # Declarations
> + #
> +
> ++## <desc>
> ++##	<p>
> ++##	Determine whether the Docker daemon can connect to user
> ++##	session services such as PulseAudio and Wayland over
> ++##	UNIX stream sockets.
> ++##	</p>
> ++## </desc>
> ++gen_tunable(dockerd_connect_user_services, false)
> ++
> + container_engine_domain_template(dockerd)
> + container_system_engine(dockerd_t)
> + optional_policy(`
> +@@ -77,6 +86,18 @@ ifdef(`init_systemd',`
> + 	init_stop_generic_units(dockerd_t)
> + ')
> +
> ++optional_policy(`
> ++	tunable_policy(`dockerd_connect_user_services',`
> ++		pulseaudio_stream_connect(dockerd_t)
> ++	')
> ++')
> ++
> ++optional_policy(`
> ++	tunable_policy(`dockerd_connect_user_services',`
> ++		wayland_stream_connect(dockerd_t)
> ++	')
> ++')
> ++
> + ########################################
> + #
> + # Docker CLI local policy
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0062-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch b/recipes-security/refpolicy/refpolicy/0062-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
> new file mode 100644
> index 0000000..b57a11e
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0062-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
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
> diff --git a/recipes-security/refpolicy/refpolicy/0063-xdg-Add-interface-for-mounting-on-Downloads-director.patch b/recipes-security/refpolicy/refpolicy/0063-xdg-Add-interface-for-mounting-on-Downloads-director.patch
> new file mode 100644
> index 0000000..bc4a7e2
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0063-xdg-Add-interface-for-mounting-on-Downloads-director.patch
> @@ -0,0 +1,53 @@
> +From 783395acf331bca7328eb296bd957538400c5690 Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Fri, 31 Jul 2026 14:47:46 +0300
> +Subject: [PATCH 5/6] xdg: Add interface for mounting on Downloads directories
> +
> +Add the xdg_mounton_downloads() interface to allow a domain to use
> +the mounton permission on xdg_downloads_t directories.
> +
> +This interface grants mounton access to XDG Downloads directories and
> +allows searching user home directories, enabling policy modules to
> +optionally permit mounting filesystems on a user's Downloads directory.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1191]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/system/xdg.if | 20 ++++++++++++++++++++
> + 1 file changed, 20 insertions(+)
> +
> +diff --git a/policy/modules/system/xdg.if b/policy/modules/system/xdg.if
> +index 92f2eedf2..64eee78d2 100644
> +--- a/policy/modules/system/xdg.if
> ++++ b/policy/modules/system/xdg.if
> +@@ -1206,6 +1206,26 @@ interface(`xdg_relabel_downloads',`
> + 	userdom_search_user_home_dirs($1)
> + ')
> +
> ++########################################
> ++## <summary>
> ++##	Allow mounting on the xdg downloads directory.
> ++## </summary>
> ++## <param name="domain">
> ++##	<summary>
> ++##	Domain allowed access.
> ++##	</summary>
> ++## </param>
> ++#
> ++interface(`xdg_mounton_downloads',`
> ++	gen_require(`
> ++		type xdg_downloads_t;
> ++	')
> ++
> ++	allow $1 xdg_downloads_t:dir { search_dir_perms mounton_dir_perms };
> ++
> ++	userdom_search_user_home_dirs($1)
> ++')
> ++
> + ########################################
> + ## <summary>
> + ##	Watch the xdg pictures home directories
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0064-docker-Add-tunable-for-mounting-on-XDG-Downloads-dir.patch b/recipes-security/refpolicy/refpolicy/0064-docker-Add-tunable-for-mounting-on-XDG-Downloads-dir.patch
> new file mode 100644
> index 0000000..9321452
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0064-docker-Add-tunable-for-mounting-on-XDG-Downloads-dir.patch
> @@ -0,0 +1,56 @@
> +From 0ff4d905617ef8bb7b70084d66d19e290e2158b4 Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Fri, 31 Jul 2026 14:49:39 +0300
> +Subject: [PATCH 6/6] docker: Add tunable for mounting on XDG Downloads
> + directories
> +
> +Add the dockerd_mounton_xdg_downloads tunable to optionally
> +allow the Docker daemon to mount filesystems on user XDG Downloads
> +directories.
> +
> +When enabled, the tunable grants dockerd_t the mounton permission on
> +xdg_downloads_t through the xdg_mounton_downloads() interface.
> +The tunable is disabled by default.
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1191]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/docker.te | 14 ++++++++++++++
> + 1 file changed, 14 insertions(+)
> +
> +diff --git a/policy/modules/services/docker.te b/policy/modules/services/docker.te
> +index cf45fc188..eb408a30f 100644
> +--- a/policy/modules/services/docker.te
> ++++ b/policy/modules/services/docker.te
> +@@ -14,6 +14,14 @@ policy_module(docker)
> + ## </desc>
> + gen_tunable(dockerd_connect_user_services, false)
> +
> ++## <desc>
> ++##	<p>
> ++##	Determine whether the Docker daemon can mount filesystems
> ++##	on user XDG Downloads directories.
> ++##	</p>
> ++## </desc>
> ++gen_tunable(dockerd_mounton_xdg_downloads, false)
> ++
> + container_engine_domain_template(dockerd)
> + container_system_engine(dockerd_t)
> + optional_policy(`
> +@@ -98,6 +106,12 @@ optional_policy(`
> + 	')
> + ')
> +
> ++optional_policy(`
> ++	tunable_policy(`dockerd_mounton_xdg_downloads',`
> ++		xdg_mounton_downloads(dockerd_t)
> ++	')
> ++')
> ++
> + ########################################
> + #
> + # Docker CLI local policy
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0065-container-Allow-access-to-etc-cdi-for-CDI-configurat.patch b/recipes-security/refpolicy/refpolicy/0065-container-Allow-access-to-etc-cdi-for-CDI-configurat.patch
> new file mode 100644
> index 0000000..ff49906
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0065-container-Allow-access-to-etc-cdi-for-CDI-configurat.patch
> @@ -0,0 +1,41 @@
> +From 9ff44d61ab0e41a9bcdb30bbaf8654e037db85a5 Mon Sep 17 00:00:00 2001
> +From: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +Date: Tue, 16 Jun 2026 17:37:41 +0300
> +Subject: [PATCH] container: Allow access to /etc/cdi for CDI configuration
> +
> +Containerd requires access to /etc/cdi to load Container Device
> +Interface (CDI) configuration files. Without proper permissions,
> +containers fail to read the CDI specs, resulting in errors such as:
> +
> +  CDI: error associated with spec file /etc/cdi:
> +  failed to monitor for changes: permission denied
> +
> +avc:  denied  { watch } for  pid=918 comm="containerd"
> +path="/etc/cdi" dev="sda2" ino=1566137 scontext=system_u:system_r:dockerd
> +type=SYSCALL msg=audit(83241.927:148): arch=c00000b7 syscall=27
> +success=no exit=-13 a0=9 a1=6c64631b2870 a2=fc6 a3=0 items=0 ppid=1
> +pid=918 auid=4294967295 uid=0 gtype=PROCTITLE msg=audit(83241.927:148):
> +proctitle="/usr/bin/containerd"
> +
> +Upstream-Status: Backport [https://github.com/SELinuxProject/refpolicy/pull/1163]
> +
> +Signed-off-by: Kemal Rasim Sh <kshakir@qti.qualcomm.com>
> +---
> + policy/modules/services/container.fc | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/policy/modules/services/container.fc b/policy/modules/services/container.fc
> +index 010387a3a..812b46cee 100644
> +--- a/policy/modules/services/container.fc
> ++++ b/policy/modules/services/container.fc
> +@@ -40,6 +40,7 @@ HOME_DIR/\.docker(/.*)?		gen_context(system_u:object_r:container_conf_home_t,s0)
> +
> + /etc/containers(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> + /etc/cni(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> ++/etc/cdi(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> + /etc/docker(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> + /etc/containerd(/.*)?		gen_context(system_u:object_r:container_config_t,s0)
> +
> +--
> +2.43.0
> +
> diff --git a/recipes-security/refpolicy/refpolicy/0066-container-Label-run-cdi-as-container_runtime_t.patch b/recipes-security/refpolicy/refpolicy/0066-container-Label-run-cdi-as-container_runtime_t.patch
> new file mode 100644
> index 0000000..9c57de7
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0066-container-Label-run-cdi-as-container_runtime_t.patch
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
> diff --git a/recipes-security/refpolicy/refpolicy/0067-docker-allow-dockerd-to-connect-to-pipewire.patch b/recipes-security/refpolicy/refpolicy/0067-docker-allow-dockerd-to-connect-to-pipewire.patch
> new file mode 100644
> index 0000000..86c006c
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0067-docker-allow-dockerd-to-connect-to-pipewire.patch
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
> diff --git a/recipes-security/refpolicy/refpolicy/0068-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch b/recipes-security/refpolicy/refpolicy/0068-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
> new file mode 100644
> index 0000000..b57a11e
> --- /dev/null
> +++ b/recipes-security/refpolicy/refpolicy/0068-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch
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
> diff --git a/recipes-security/refpolicy/refpolicy_common.inc b/recipes-security/refpolicy/refpolicy_common.inc
> index 0546756..205c631 100644
> --- a/recipes-security/refpolicy/refpolicy_common.inc
> +++ b/recipes-security/refpolicy/refpolicy_common.inc
> @@ -75,6 +75,15 @@ SRC_URI += " \
>           file://0057-policy-modules-system-systemd-make-_systemd_t-MLS-tr.patch \
>           file://0058-policy-modules-system-logging-make-syslogd_runtime_t.patch \
>           file://0059-unconfined-allow-perf-event-access-for-unconfined-do.patch \
> +        file://0060-wayland-Add-wayland_stream_connect-interface.patch \
> +        file://0061-wayland-Label-sockets-under-run-with-wayland_runtime.patch \
> +        file://0062-docker-Add-tunable-gated-optional-policy-for-dockerd.patch \
> +        file://0063-xdg-Add-interface-for-mounting-on-Downloads-director.patch \
> +        file://0064-docker-Add-tunable-for-mounting-on-XDG-Downloads-dir.patch \
> +        file://0065-container-Allow-access-to-etc-cdi-for-CDI-configurat.patch \
> +        file://0066-container-Label-run-cdi-as-container_runtime_t.patch \
> +        file://0067-docker-allow-dockerd-to-connect-to-pipewire.patch \
> +        file://0068-pipewire-add-policy-for-PipeWire-multimedia-daemon.patch \
>           "
>   
>   S = "${UNPACKDIR}/refpolicy"

