### name: Simplified Chinese
### native: 简体中文
### author: Crow (first translation; corrections welcome)
### crow: 0.8.14
### font: Noto Sans CJK SC, PingFang SC, Microsoft YaHei

## Tests (ERR-171)
i18n-test-args = { $server }：{ $count ->
    [one] { $count } 台服务器
   *[other] { $count } 台服务器
}
i18n-test-plain = 你好


## appearance
appearance-choose-a-picture-for-the = 为服务器群页面选择一张图片

## app-archive
app-archive-stored-data-purged = 已彻底清除存储的数据
app-archive-data-purged-in-days = 数据将在 { $days } 天后彻底清除
app-archive-data-purged-in-1-day = 数据将在 1 天后彻底清除
app-archive-data-purged-today = 数据将在今日彻底清除
app-archive-purge-due = 已到清除期限
app-archive-purging-is-off-data-kept = 已关闭清除 · 保留数据
app-archive-never-purging-is-switched-off = 永不清除 — 已关闭数据清除
app-archive-is-the-bastion-for-move = { $name } 是 { $users } 的跳板机：请先迁移这些服务器，再进行归档
app-archive-could-not-archive = 无法归档 { $name }：{ $e }
app-archive-could-not-archive-the-vault = 无法归档：保险库不可用
app-archive-archived-its-data-is-purged = 已归档 { $name } · 数据清除时间：{ $purge_due_text }
app-archive-could-not-restore = 无法恢复 { $name }：{ $e }
app-archive-restored-to-the-fleet = 已将 { $name } 恢复到服务器群
app-archive-could-not-purge-s-data = 无法彻底清除 { $name } 的数据：{ $e }

## app-bastions
app-bastions-is-still-the-bastion-for = { $name } 仍是 { $users } 的跳板机：请先迁移这些服务器
app-bastions-is-a-bastion-servers-can = { $name } 已设为跳板机：可通过它添加其他服务器
app-bastions-is-no-longer-a-bastion = { $name } 已取消跳板机角色

## app-certificates
app-certificates-isnt-managed-by-certbot-or = { $name } 上的 { $cert_path } 不受 certbot 或 acme.sh 管理：请在证书来源处续期。
app-certificates-certbot-dry-run-renew-reload = certbot：试运行、续期 { $name }、重载{ $inv }{ $inv2 }、确认
app-certificates-acme-sh-renew-reload-confirm = acme.sh：续期 { $domain }、重载、确认
app-certificates-renew = 续期 { $label }

## app-checks
app-checks-http-a-word-the-page = HTTP：页面必须包含的关键词 · DNS：必须解析到的地址
app-checks-name-optional = 名称（可选）
app-checks-type-what-to-check-first = 请先输入要检查的内容。
app-checks-an-http-check-needs-a = HTTP 检查需要以 http:// 或 https:// 开头的 URL。
app-checks-a-tcp-check-is-host = TCP 检查格式为 host:port，例如 db.lan:5432。
app-checks-added-checked-every-s-while = 已添加“{ $name }”：Crow 运行期间每 { $every_secs } 秒检查一次。

## app-clankers
app-clankers-set-leave-blank-to-keep = 已设置 · 留空以保持不变，或粘贴新密钥
app-clankers-e-g-sk-proj = 例如 sk-proj-...
app-clankers-e-g-gpt-4o-mini = 例如 gpt-4o-mini
app-clankers-model-cannot-be-empty = 模型名称不能为空
app-clankers-the-vault-is-busy-try = 保险库正忙，请重试
app-clankers-unknown-provider = 未知服务商
app-clankers-no-encryption-key = 无加密密钥
app-clankers-not-saved = 未保存：{ $e }
app-clankers-is-the-primary-clanker = { $name } 已设为主 AI 助手
app-clankers-is-the-backup-clanker = { $display_name } 已设为备用 AI 助手
app-clankers-no-backup-clanker = 未设置备用 AI 助手
app-clankers-provider-call-stats-reset = 已重置服务商调用统计
app-clankers-no-ai-provider-has-an = 尚未配置任何 AI 服务商的 API 密钥。请在上方点击“⚙ 编辑密钥”添加。
app-clankers-via-the-backup-the-primary =
    由备用模型 { $provider_label } 提供（主模型失败：{ $why }）
    {""}
    { $text }
app-clankers-via =
    由 { $provider_label } 提供
    {""}
    { $text }

## app-configs
app-configs-the-fleet = 服务器群
app-configs-group = 分组 { $scope }
app-configs-type-a-key-or-pick = 输入配置项，或从列表中选择
app-configs-a-directive-needs-its-arguments = 该指令需要提供参数
app-configs-could-not-be-parsed = 无法解析 { $selected }：{ $e }
app-configs-no-config-file-selected = 未选择配置文件。
app-configs-isnt-one-of-the-files = { $path } 不在 Crow 于此服务器管理的文件列表中
app-configs-this-servers-configs-are-still = 此服务器的配置仍在加载中；未写入任何更改
app-configs-is-not-loaded = { $file } 尚未加载
app-configs-couldnt-re-read-it = { $file }：无法重新读取：{ $e }
app-configs-not-saved = { $file }：未保存：{ $e }
app-configs-filter-configs = 筛选配置...
app-configs-reverted-firewall-rules-to-baseline = 已将防火墙规则还原至基线
app-configs-the-vault-is-busy = 保险库正忙
app-configs-no-snapshot-nothing-applied = 未创建快照，未应用任何更改：{ $e }
app-configs-the-snapshot-failed-so-nothing = 快照创建失败，因此未应用任何更改：{ $e }
app-configs-type-exactly-to-stage-this = 请准确输入 { $risk_confirm_keyword } 以暂存此更改。
app-configs-audit-commit-created = 已创建审计提交：{ $description }
app-configs-rolled-back-firewall-to-revision = 已将防火墙回滚至版本 v{ $version }
app-configs-this-machine = 本机
app-configs-was-written-but-its-history = { $file } 已写入，但未能记录其变更历史：{ $e }
app-configs-baseline-not-pinned = 未固定基线：{ $e }
app-configs-baseline-not-unpinned = 未取消固定基线：{ $e }
app-configs-couldnt-be-read-or-recorded = 无法读取或记录：{ $e }

## app-containers
app-containers-done = 完成：{ $summary }
app-containers-failed = { $summary } 失败：{ $e }
app-containers-no-ai-provider-has-a = 尚未配置任何 AI 服务商密钥。请在“设置 → Clankers (AI)”中添加。
app-containers-every-network = 所有网络
app-containers-this-machine-only = 仅限本机

## app-danger
app-danger-the-vault-is-busy = 保险库正忙
app-danger-asking-to = 正在请求 { $label } 执行 { $verb }…
app-danger-type-exactly-to-confirm = 请准确输入 { $keyword } 以确认。
app-danger-no-active-server = 无当前活动服务器
app-danger-stopped-lab-container-s-failed = 已停止 { $ok } 个实验容器，{ $failed } 个失败
app-danger-unknown-action = 未知操作

## app-drift
app-drift-a-file-sshd-config-or = 搜索任意服务器上的文件（sshd_config）或设置（PermitRootLogin）…
app-drift-couldnt-read-on-a-server = 无法在服务器上读取 { $failed }：{ $failed2 }
app-drift-the-baselines-content-wasnt-kept = 未保存该基线的内容（仅保留哈希值），因此无法推送
app-drift-not-reachable-right-now = 当前无法连接
app-drift-put-back-to-the-baseline = 将 { $path } 还原为 { $e } 基线
app-drift-bring-back = 还原 { $path } · { $n } { $n ->
        [one] 台服务器
       *[other] 台服务器
    }
app-drift-the-vault-is-busy = 保险库正忙
app-drift-crow-has-no-copy-of = Crow 没有来自该服务器的此文件副本
app-drift-only-the-hash-of-that = 仅保留了该副本的哈希值，因此无法推送到其他服务器：请打开保险库并重新读取
app-drift-s-is-now-the-baseline = { $name } 的 { $path } 现已成为 { $app } 的基线。此后其他服务器都将以此作为比对标准。
app-drift-not-accepted = 未接受：{ $e }

## app-dr
app-dr-plan-name-e-g-orders = 预案名称，例如 orders database
app-dr-rto-minutes = RTO（分钟）
app-dr-rpo-minutes = RPO（分钟）
app-dr-drill-notes-e-g-restored = 演练记录，例如：从昨晚的备份转储恢复至 Multipass 虚拟机
app-dr-what-matters-one-per-line =
    关键资产，每行一项：
    /var/lib/postgresql
    /etc/nginx
    orders database
app-dr-backups-one-per-line-path =
    备份条目，每行一项（路径或通配符 | timer）：
    /var/backups/db/*.sql.gz | pg-dump.timer
app-dr-rebuild-1-launch-a-fresh =
    ## 重建步骤
    1. 启动一台全新服务器（添加服务器）
    2. 恢复数据：zcat /var/backups/db/latest.sql.gz | psql orders
    3. 推送基线配置（配置漂移 → 还原）
    4. 检查站点状态（健康检查）
app-dr-give-the-plan-a-name = 请为预案命名并选择其覆盖范围。
app-dr-saved = 已保存。
app-dr-save-the-plan-first = 请先保存预案。
app-dr-not-reachable-right-now-nothing = 当前无法连接：未能执行任何检查
app-dr-drill-started-follow-the-runbook = 演练已开始：请按操作手册执行（恢复至 Multipass 虚拟机或临时服务器），完成后点击“结束演练”。
app-dr-drill-recorded-min-the-rto = 演练已记录：耗时 { $minutes } 分钟，{ $met ->
        [yes] 符合
       *[no] 超出
    } { $rto_minutes } 分钟的 RTO 目标。
app-dr-group = 分组 { $g }
app-dr-plan-written-to-keep-a = 预案已写入 { $path }：请另存一份副本，以便在 Crow 不可用时查阅。
app-dr-couldnt-write = 无法写入 { $path }：{ $e }

## app-files
app-files-chmod = chmod { $after } { $path }：{ $e }
app-files-that-name-has-control-characters = 该名称包含控制字符；请自行从终端打开。

## app-firewall
app-firewall-8080-or-a-range-8000 = 8080，或端口范围 8000:8100
app-firewall-anywhere-or-an-address-cidr = 任意来源，或指定地址 / CIDR
app-firewall-why-this-rule-exists = 此规则的用途说明
app-firewall-reading-s-firewall = 正在读取 { $name } 的防火墙配置…
app-firewall-ran = 已执行：{ $summary }
app-firewall-failed = 失败：{ $summary } — { $e }
app-firewall-type-exactly-to-apply-this = 请准确输入 { $risk_confirm_keyword } 以应用此更改。
app-firewall-not-applied-no-firewall-crow = 未应用：此主机上未找到 Crow 可管理的防火墙。
app-firewall-not-applied-crow-reads-but = 未应用：Crow 仅读取 { $label }，从不写入修改。
app-firewall-not-applied = 未应用：{ $e }

## app-fleet-run
app-fleet-run-the-baselines-content-wasnt-kept = { $path }：未保存该基线的内容（仅保留哈希值），因此无法推送
app-fleet-run-push-baseline = 推送基线 { $path }
app-fleet-run-rolling-reboot = 滚动重启 · { $n } { $n ->
        [one] 台服务器
       *[other] 台服务器
    }
app-fleet-run-the-machine-crow-runs-on = 运行 Crow 的本机：请自行重启
app-fleet-run-not-reachable-right-now-so = 当前无法连接，Crow 无法监测其恢复上线
app-fleet-run-reboot-via = 通过 { $label } 重启
app-fleet-run-restart-the-lab-container = 重启实验容器
app-fleet-run-the-machine-crow-runs-on-2 = 运行 Crow 的本机
app-fleet-run-a-lab-container-reached-without = 实验容器，无需通过 SSH 连接
app-fleet-run-not-reachable-right-now-the = 当前无法连接：新密钥需通过当前连接获取
app-fleet-run-new-host-keys-re-pin = 生成新主机密钥、重新固定并验证新登录
app-fleet-run-not-pinned = 未固定
app-fleet-run-other-machines = 其他机器
app-fleet-run-anyone-else-who-sshes-to = 其他通过 SSH 连接这些服务器的用户将看到主机密钥变更，需要重新验证
app-fleet-run-rotate-host-keys = 轮换主机密钥 · { $n } { $n ->
        [one] 台服务器
       *[other] 台服务器
    }
app-fleet-run-the-machine-crow-runs-on-3 = 运行 Crow 的本机（您自身的登录会话）
app-fleet-run-not-reachable-right-now = 当前无法连接
app-fleet-run-end-every-ssh-login-but = 终止除 Crow 之外的所有 SSH 登录会话
app-fleet-run-no-key-is-removed-anyone = 不会移除任何密钥：密钥仍有效的用户可重新登录（如需阻止，请轮换或移除密钥）
app-fleet-run-revoke-sessions = 吊销会话 · { $n } { $n ->
        [one] 台服务器
       *[other] 台服务器
    }
app-fleet-run-crow-has-only-the-public = Crow 仅持有此密钥的公钥部分，无法用它登录
app-fleet-run-no-server-logs-in-with = 没有服务器使用 { $name } 登录；无需轮换。
app-fleet-run-couldnt-generate-the-new-key = 无法生成新密钥：{ $e }
app-fleet-run-new-key-written-to-if = 新密钥已写入 { $dir }；如果取消操作，它将保留在该处且未被使用
app-fleet-run-install-new-key-verify-switch = 安装新密钥、验证、切换并移除旧密钥
app-fleet-run-install-key-verify-switch = 安装密钥、验证并切换
app-fleet-run-switched-old-key-removed = 已切换；旧密钥已移除
app-fleet-run-type-exactly-to-start = 请准确输入 { $keyword } 以开始。
app-fleet-run-in-background = { $title } · 已完成 { $done } / { $total }
app-fleet-run-approved-by = 由 { $by } 批准。
app-fleet-run-crow = crow：{ $title } — { $summary }
app-fleet-run-pinned-was = 已固定 { $r }（原为 { $before }）

## app-groups
app-groups-group-name-e-g-workers = 分组名称（例如 workers、edge、data）

## app-hardening
app-hardening-why-this-risk-is-acceptable = 说明为何此风险可接受（接受风险时必填）
app-hardening-write-why-the-risk-is = 请先填写此风险可接受的原因：该原因将记录在报告和审计日志中。
app-hardening-accepted-its-no-longer-flagged = 已接受：地图及此处不再标记此项，报告中将列出您的说明。
app-hardening-accepted-as-a-risk = 已作为可接受风险
app-hardening-not-an-ssh-server-crow = 非 SSH 服务器（Crow 会通过新的 SSH 登录验证每项修复）
app-hardening-not-reachable-right-now = 当前无法连接
app-hardening-neither-ufw-nor-firewalld-is = 未安装 ufw 或 firewalld：请先安装其一（apt install ufw 或 dnf install firewalld），然后再修复
app-hardening-crow-logs-in-as-root = Crow 使用密钥以 root 身份登录：prohibit-password 已经是可保持的最安全设置
app-hardening-report-written-to = 报告已写入 { $path }
app-hardening-couldnt-write-the-report-to = 无法将报告写入 { $path }：{ $e }

## app-history-view
app-history-view-disk = 磁盘 { $mount }

## app-incidents
app-incidents-on = { $name } 上的 { $detail }
app-incidents-days = { $secs } 天
app-incidents-hours = { $secs } 小时
app-incidents-no-ai-provider-has-a = 尚未配置任何 AI 服务商密钥。请在“设置 → Clankers (AI)”中添加。
app-incidents-timeline-written-to = 时间线已写入 { $path }
app-incidents-couldnt-write = 无法写入 { $path }：{ $e }
app-incidents-the-last = { $name }，最近 { $secs }

## app-journal
app-journal-no-ai-provider-has-an = 尚未配置任何 AI 服务商 API 密钥。请在“设置 → Clankers”中添加。
app-journal-and-worse = { $label } 及更高级别
app-journal-answered-by-the-backup-the =
    由备用模型 { $provider_label } 回答：主模型失败（{ $why }）。
    {""}
    { $text }
app-journal-nothing-to-export = 没有可导出的内容
app-journal-copied = 已复制 { $lines } { $lines ->
        [one] 行
       *[other] 行
    }

## app-keys
app-keys-enrolled-into-group = 已将“{ $name }”纳管至分组“{ $target_group }”
app-keys-removed-key-from-memory-file = 已从内存中移除密钥（保留磁盘文件）
app-keys-key-name-cannot-be-empty = 密钥名称不能为空
app-keys-group-name-cannot-be-empty = 分组名称不能为空
app-keys-path-cannot-be-empty = 路径不能为空
app-keys-directory-does-not-exist = 目录不存在：{ $expanded }
app-keys-e-g-id-ed25519-bastion = 例如 id_ed25519_bastion
app-keys-e-g-nelson-crow = 例如 nelson@crow
app-keys-e-g-staging-fleet-edge = 例如 Staging Fleet、Edge Bastions
app-keys-e-g-work-keys-or = 例如 ~/work-keys 或 /etc/ssh
app-keys-enter-key-name = 输入密钥名称…

## app-lab
app-lab-crows-key = Crow 的密钥：{ $e }
app-lab-multipass = Multipass：{ $e }
app-lab-couldnt-save-in-the-vault = 无法将 { $name } 保存到保险库：{ $e }
app-lab-is-in-the-fleet = { $name } 已加入服务器群（{ $host }）
app-lab-launching = 正在启动 { $name }
app-lab-importing = 正在导入 { $name }
app-lab-deleted = 已删除 { $vm }
app-lab-done = { $vm }：{ $label } 已完成

## app-logsearch
app-logsearch-text-or-regex-e-g = 文本或正则表达式，例如 Out of memory|segfault
app-logsearch-unit-optional-e-g-nginx = 单元（可选），例如 nginx.service
app-logsearch-a-name-to-save-it = 保存名称
app-logsearch-no-reachable-server-in = { $label } 中没有可连接的服务器。
app-logsearch-couldnt-read-its-journal-no = 无法读取其日志（无 journalctl 或无法连接）
app-logsearch-name-the-search-to-save = 请先命名此搜索以进行保存。
app-logsearch-a-saved-search-needs-text = 保存的搜索需要指定文本、单元或优先级：匹配所有内容的规则会持续触发告警。
app-logsearch-saved-switch-alert-on-to = 已保存“{ $name }”。开启“告警”开关即可在命中时收到通知。
app-logsearch-no-ai-provider-has-a = 尚未配置任何 AI 服务商密钥。请在“设置 → Clankers (AI)”中添加。

## app
app-no-server-is-enrolled-yet = 尚未纳管任何服务器。
app-detecting = 正在检测...

## app-notify
app-notify-blank-if-the-server-needs = 若服务器无需登录请留空
app-notify-set-leave-blank-to-keep = 已设置 · 留空以保持不变
app-notify-the-smtp-password-or-app = SMTP 密码或应用专用密码
app-notify-you-example-com-oncall-example = you@example.com, oncall@example.com
app-notify-e-g-22-07-or = 例如 22-07，或留空
app-notify-the-form-isnt-open = 表单未打开
app-notify-the-port-is-a-number = 端口必须是数字，例如 465 或 587
app-notify-the-digest-interval-is-a = 汇总间隔必须是分钟数
app-notify-theres-a-username-but-no = 填写了用户名但未填写密码
app-notify-the-vault-is-busy-try = 保险库正忙，请重试
app-notify-the-vault-is-locked = 保险库已锁定
app-notify-saved-alerts-are-mailed-while = 已保存。Crow 运行期间将通过邮件发送告警。
app-notify-not-saved = 未保存：{ $e }
app-notify-the-saved-password-cant-be = 保险库锁定时无法读取已保存的密码
app-notify-sent-to-check-the-inbox = 已发送至 { $to }。请检查收件箱（及垃圾邮件文件夹）。
app-notify-nothing-was-sent = 未发送任何内容
app-notify-the-smtp-password-cant-be = 无法读取 SMTP 密码（保险库是否已锁定？）

## app-onboard
app-onboard-e-g-10-0-4 = 例如 10.0.4.32 或 prod-db.internal
app-onboard-e-g-prod-db-01 = 例如 prod-db-01
app-onboard-e-g-postgres-primary = 例如 postgres, primary
app-onboard-test-node = test-node · { $distro }
app-onboard-the-servers-address-is-missing = 缺少服务器地址。
app-onboard-that-isnt-an-address-a = 这不是有效的地址：请输入不含空格的主机名或 IP。
app-onboard-the-user-to-log-in = 缺少用于登录的用户名。
app-onboard-pick-the-key-crow-logs = 请选择 Crow 用于登录的密钥，或临时使用一次密码。
app-onboard-type-the-servers-password-crow = 请输入服务器密码：Crow 仅使用一次以安装其密钥。
app-onboard-trust-the-servers-host-key = 请先信任该服务器的主机密钥（或重新检查）。
app-onboard-give-it-a-name = 请为其指定一个名称。
app-onboard-is-already-the-name-of = { $name } 已被另一台服务器使用。
app-onboard-no-home-directory = 未找到主目录
app-onboard-no-free-crow-ed25519-file = ~/.ssh 中没有可用的 crow_ed25519 文件名
app-onboard-saving-crows-key-in-the = 将 Crow 的密钥保存到保险库时出错：{ $e }
app-onboard-enter-the-servers-password-on = 请在第 2 步（凭据）中输入服务器密码
app-onboard-the-bastion = 跳板机
app-onboard-cant-go-through-the-bastion = 无法通过跳板机连接：{ $e }
app-onboard-the-host-key-changed-remove = 主机密钥已变更。如果该变更符合预期，请自行从 ~/.ssh/known_hosts 中移除旧条目。
app-onboard-no-host-key-was-fetched = 未从服务器获取到主机密钥；请重新探测。
app-onboard-couldnt-write-ssh-known-hosts = 无法写入 ~/.ssh/known_hosts：{ $e }
app-onboard-server-enrolled-into-fleet = 服务器“{ $name }”已纳管至服务器群
app-onboard-password-login = 密码登录：{ $why }
app-onboard-logged-in-with-the-password = 已使用密码登录一次并安装了 Crow 的密钥（{ $fingerprint }）
app-onboard-key-only-from-now-on = 今后仅使用密钥登录
app-onboard-password-login-2 = 密码登录：{ $e }

## app-overview
app-overview-search-services = 搜索服务…  ( / )
app-overview-search-command-user-pid = 搜索命令、用户、PID…  ( / )
app-overview-search-name-group-shell = 搜索名称、用户组、Shell…  ( / )
app-overview-search-port-address-comment = 搜索端口、地址、备注…  ( / )
app-overview-couldnt-read-updates = 无法读取更新信息：{ $e }
app-overview-failed = { $failed } 项失败
app-overview-on = 开启
app-overview-off = 关闭
app-overview-established-listening = { $established } 个已建立，{ $listening } 个监听中
app-overview-no-ai-provider-has-a = 尚未配置任何 AI 服务商密钥。请在“设置 → Clankers (AI)”中添加。

## app-palette
app-palette-page = 页面
app-palette-this-server = 当前服务器
app-palette-danger-zone = 危险操作区
app-palette-offline-unreachable-down = 离线 不可达 宕机
app-palette-server = 服务器
app-palette-terminal = 终端
app-palette-terminal-on = { $name } 上的终端
app-palette-place = 位置
app-palette-fleet = 服务器群
app-palette-fleet-map = 服务器群地图
app-palette-fleet-setup-policies = 分组与策略
app-palette-patching = 补丁更新
app-palette-rollouts = 批量发布
app-palette-drift-config-search = 配置漂移与配置搜索
app-palette-audit-log = 审计日志
app-palette-settings = 设置
app-palette-ssh-keys = SSH 密钥
app-palette-fleet-config = 服务器群配置
app-palette-action = 操作
app-palette-add-a-server = 添加服务器
app-palette-check-posture-now = 立即检查安全态势
app-palette-reconnect-to-this-server = 重新连接此服务器
app-palette-lock-the-vault = 锁定保险库
app-palette-take-a-snapshot = 创建快照
app-palette-security-stance-2fa = 防护状态 (2FA)
app-palette-about-crow = 关于 Crow
app-palette-key = 密钥
app-palette-config = 配置
app-palette-service = 服务
app-palette-process = 进程
app-palette-pid = PID { $pid } · { $user }
app-palette-search-servers-pages-config-files = 搜索服务器、页面、配置文件、操作、密钥…

## app-password-login
app-password-login-crow-doesnt-connect-to-this = Crow 尚未使用自己的密钥连接此服务器。请先配置密钥登录（添加服务器 → 安装 Crow 的密钥），再关闭密码登录。
app-password-login-password-login-is-already-off = ✓ 此服务器已关闭密码登录。
app-password-login-this-sshd-config-doesnt-include = 此 sshd_config 未包含 sshd_config.d，因此 Crow 的附加配置文件不会生效。请在 sshd_config 面板中将 PasswordAuthentication 设为 no，然后重载 sshd。
app-password-login-couldnt-read-sshds-settings = 无法读取 sshd 设置：{ $e }

## app-patching
app-patching-every-server = 所有服务器
app-patching-group = 分组 { $g }
app-patching-any-time-e-g-sun = 任意时间 · 例如 Sun 02-05
app-patching-the-machine-crow-runs-on = 运行 Crow 的本机：请自行打补丁
app-patching-not-reachable-right-now = 当前无法连接
app-patching-its-updates-havent-been-read = 尚未读取其更新信息：请先点击“刷新”
app-patching-couldnt-read-its-updates = 无法读取其更新信息：{ $e }
app-patching-no-pending = 无待安装的 { $label }
app-patching-cant-be-rebooted-from-here = 无法从此处重启（{ $why }），因此已将其排除在需要重启的任务之外
app-patching-then-reboot-if-needed = {" "}· 如需要则随后重启
app-patching-rebooted = { $done }；已重启：{ $m }

## app-people
app-people-failed-exit = `{ $cloned }` 失败（退出码 { $status }）：{ $stderr }
app-people-a-keys-fingerprint-sha256-or = 密钥指纹（SHA256:…）或备注
app-people-username-e-g-alice = 用户名，例如 alice
app-people-their-public-key-ssh-ed25519 = 对方公钥：ssh-ed25519 AAAA… alice@laptop
app-people-revoke-keys-lock-and-expire = 吊销密钥、锁定并使账户过期
app-people-revoke-keys-delete-the-account = 吊销密钥并删除账户（保留主目录）
app-people-text = { $user }：{ $verb }（共 { $count } { $count ->
        [one] 步
       *[other] 步
    }）
app-people-remove-the-key-from = 从 { $count } { $count ->
        [one] 个账户
       *[other] 个账户
    }中移除该密钥
app-people-fill-in-the-username-and = 请先填写用户名及其公钥。
app-people-no-server-in-has-been = { $label } 中尚未读取任何服务器：请先点击“重新读取”。
app-people-create-add-their-key = 创建 { $user }{ $sudo ->
        [yes] {" "}并赋予 sudo 权限
       *[no] {""}
    }，添加其公钥
app-people-add-the-key-to = 为 { $user } 添加该公钥

## app-plugins
app-plugins-local-vms-containers = 本地虚拟机与容器
app-plugins-multipass-vms = Multipass 虚拟机
app-plugins-local-lab-containers = 本地实验容器
app-plugins-is-on = 已开启
app-plugins-is-off = 已关闭
app-plugins-mails = 发送邮件至 { $s }
app-plugins-not-set-up-yet = 尚未设置
app-user-plugins-couldnt-create = 无法创建 { $path }：{ $e }
app-user-plugins-changed-while-reviewing = { $name } 在您审核期间发生了变化，请重新审核。
app-user-plugins-accepted = 已接受 { $name }：其文件已固定。
app-user-plugins-refused = 已拒绝 { $name }。
app-user-plugins-revoked = 已撤销对 { $name } 的信任。
app-user-plugins-state-new = 新插件
app-user-plugins-state-accepted = 已接受
app-user-plugins-state-changed = 已变更 · 请重新审核
app-user-plugins-state-refused = 已拒绝
app-user-plugins-state-invalid = 无法加载
app-user-plugins-not-accepted-now = 自您接受以来，此插件的文件已发生变更，因此已停用。请在“设置 → 插件”中重新审核。
app-user-plugins-later-stage = 修改服务器或在本机运行的操作将在后续版本中提供。
app-user-plugins-needs-settings = 缺少设置：{ $names }
app-user-plugins-needs-input = 需要填写 { $name } 的值
app-user-plugins-dry-run-first = 请先使用当前参数执行试运行。
app-user-plugins-dry-run-still-going = 试运行仍在进行中。
app-user-plugins-dry-run-failed = 试运行失败：执行前请先查看其输出。
app-user-plugins-type-keyword = 输入 { $keyword } 以运行。
app-user-plugins-stopped = 已停止
app-user-plugins-needs-install = 请先安装此插件（点击“安装”）：当前文件尚未执行安装流程。
app-user-plugins-missing-here = 本机缺少依赖：{ $names }
app-user-plugin-settings-secret-saved = 已保存 · 输入以替换
app-user-plugin-settings-needed = 必填
app-user-plugin-settings-vault-locked = 请解锁保险库以保存机密信息。
app-user-plugin-settings-saved = { $name }：设置已保存。
app-user-plugin-fleet-done = 完成
app-user-plugin-fleet-failed = 失败
app-user-plugin-fleet-no-ssh = 实验容器：在本机执行的操作需要 SSH 连接
app-user-plugin-fleet-no-servers = 没有可运行该操作的服务器：请更改目标范围。
app-user-plugin-fleet-no-result = 插件未为此服务器返回任何结果
app-user-plugin-fleet-title = { $label } · { $plugin }

## app-providers
app-providers-set-type-to-replace = 已设置 · 输入以替换
app-providers-not-set = 未设置
app-providers-default = 默认：{ $d }
app-providers-the-vault-is-busy-try = 保险库正忙，请重试
app-providers-the-vault-is-locked-or = 保险库已锁定或未设置密码，无法读取云服务商机密信息
app-providers-no-provider-accounts-yet-set = 尚未添加云服务商账号。请在“设置 → 云服务商”中配置。
app-providers-no-encryption-key = 无加密密钥
app-providers-this-provider-cant-list-instances = 该云服务商不支持列出实例
app-providers-no-longer-listed-by = { $m }（不再出现在 { $name } 的列表中）
app-providers-now-lists-for-it-crow = { $m }：{ $name } 当前列出的地址为 { $addrs }；Crow 仍在使用旧地址连接

## app-recovery
app-recovery-checking-the-host = 正在检查主机…
app-recovery-connecting = 正在连接…
app-recovery-is-reachable-again = { $name } 已恢复连接
app-recovery-type-exactly-to-trust-the = 请准确输入 { $name } 以信任新密钥。
app-recovery-no-key-was-fetched-from = 未从服务器获取到密钥；无可信任项。
app-recovery-known-hosts-wasnt-changed = known_hosts 未修改：{ $e }

## app-region
app-region-located = 已定位 { $found } 台
app-region-by-geoip = { $by_geoip } 台通过 GeoIP 定位
app-region-without-cloud-metadata = { $unknown } 台无云元数据
app-region-unreachable = { $failed } 台不可达
app-region-asking-server-s = 正在查询 { $count } 台服务器…
app-region-geoip-unavailable = { $note } · GeoIP 不可用：{ $e }

## app-render
app-render-as = 身份 { $name } · { $name2 } · { $session_label }
app-render-no-active-server-selected = 未选择活动服务器
app-render-select-a-server-tab-or = 请选择一个服务器标签页，或纳管一台新的 Linux 主机以查看服务和配置。
app-render-go-to-fleet-overview = ⬢ 前往服务器群总览
app-render-enroll-new-server = + 纳管新服务器
app-render-not-built-yet = { $active_view } · 尚未实现
app-render-fleet = 服务器群
app-render-lab-container = 实验容器
app-render-ssh-connecting = SSH · 连接中
app-render-ssh-connected = SSH · 已连接
app-render-ssh = SSH · { $label }

## app-rollouts
app-rollouts-the-machine-crow-runs-on = 运行 Crow 的本机：请自行运行
app-rollouts-not-reachable-right-now = 当前无法连接
app-rollouts-the-files-new-content = 文件的新内容
app-rollouts-that-baselines-content-wasnt-kept = 未保存该基线的内容（仅保留哈希值），因此无法批量发布。
app-rollouts-write-the-command-to-run = 请先输入要执行的命令。
app-rollouts-as-root = 以 root 身份：{" "}
app-rollouts-rollout-command = 批量发布 · 命令
app-rollouts-the-files-path-must-be = 文件路径必须为绝对路径，例如 /etc/nginx/conf.d/app.conf。
app-rollouts-write-the-files-new-content = 请先填写文件的新内容（或从某台服务器的副本或基线开始）。
app-rollouts-reading-each-servers-current-file = 正在读取各服务器当前文件以生成预览；读取完成后请重新制定计划。
app-rollouts-already-identical = 内容已完全一致
app-rollouts-write = 写入 { $path } (+{ $add } −{ $del })
app-rollouts-create = 创建 { $path }
app-rollouts-couldnt-read-its-copy = 无法读取其副本：{ $e }
app-rollouts-its-copy-hasnt-been-read = 尚未读取其副本
app-rollouts-rollout = 批量发布 · { $path }
app-rollouts-remove-it-didnt-exist = 删除 { $path }（原文件不存在）
app-rollouts-put-back-as-it-was = 将 { $path } 还原为原样
app-rollouts-roll-back = 回滚 { $path } · { $n } { $n ->
        [one] 台服务器
       *[other] 台服务器
    }

## app-secrets
app-secrets-the-key-stored-there-is = 此处存储的密钥格式无效
app-secrets-not-saved-set-up-the = 未保存：请先设置保险库密码，然后再保存
app-secrets-not-saved = 未保存
app-secrets-the-os-keyring-no-longer = 系统密钥环中已找不到 Crow 的加密密钥，因此有 { $lost } 条已保存的机密信息无法读取并已清除。请重新输入。
app-secrets-the-vault-is-busy = 保险库正忙
app-secrets-moved-ai-api-key-s = 已将 { $n } 个 AI API 密钥从明文迁移至加密保险库。
app-secrets-couldnt-move-ai-api-keys = 无法将 AI API 密钥迁移至保险库：{ $e }
app-secrets-the-os-keyring-no-longer-2 = 系统密钥环中已找不到 Crow 的加密密钥，因此无法读取已保存的云服务商令牌和 AI 密钥。请重新输入。
app-secrets-ai-api-keys-are-still = AI API 密钥仍以明文存储：{ $why }。
app-secrets-ai-api-keys-are-still-2 = 由于没有可用的系统密钥环，AI API 密钥仍以明文存储。请启用保险库密码以进行加密。

## app-server-facts
app-server-facts-reconnecting-to = 正在重新连接到 { $name }…
app-server-facts-is-connected-again = { $name } 已重新连接
app-server-facts-couldnt-reconnect-to = 无法重新连接到 { $name }：{ $e }

## app-session
app-session-enter-master-password = 输入主密码…
app-session-password-cannot-be-empty = 密码不能为空
app-session-6-digit-2fa-code-is = 需要输入 6 位 2FA 验证码
app-session-this-computer = 本机
app-session-enter-master-password-min-8 = 输入主密码（至少 8 个字符）…
app-session-re-type-password = 再次输入密码…
app-session-6-digit-code-e-g = 6 位验证码（例如 123456）
app-session-password-must-be-at-least = 密码长度至少为 8 个字符
app-session-passwords-do-not-match = 两次输入的密码不一致
app-session-please-enter-the-6-digit = 请输入身份验证器中的 6 位确认码
app-session-invalid-6-digit-code-check = 6 位验证码无效。请检查身份验证器后重试

## app-settings
app-settings-not-changed = 未更改：{ $message }
app-settings-not-changed-2 = 未更改：{ $e }
app-settings-value = 值…

## app-team
app-team-not-allowed = 不允许操作：{ $why }。
app-team-passphrase = 口令
app-team-name-e-g-ana = 名称，例如 ana
app-team-their-passphrase-8-characters-they = 对方的口令（至少 8 个字符；之后对方可自行修改）
app-team-a-second-members-passphrase = 另一位成员的口令
app-team-signed-in-as = 已作为 { $name }（{ $name2 }）登录。
app-team-that-passphrase-isnt-right = 该口令不正确。
app-team-give-the-member-a-name = 请为该成员指定一个不重复的名称。
app-team-team-mode-is-on-is = 团队模式已开启：{ $name } 已成为首位管理员并已登录。今后每次启动 Crow 时都会询问当前操作人员。
app-team-added-as = 已将 { $name } 添加为 { $name2 }。
app-team-thats-the-last-admin-make = 这是最后一位管理员：请先将其他成员设为管理员。
app-team-no-members-left-team-mode = 已无剩余成员：团队模式已关闭，Crow 恢复为单用户模式。
app-team-needs-a-second-members-approval = 需要第二位成员批准：需由另一位有权执行服务器群操作的成员输入其口令

## app-terminal
app-terminal-shell = shell { $i }
app-terminal-follows-the-shells-title-when = 留空时跟随 shell 标题
app-terminal-couldnt-start-a-terminal = 无法启动终端：{ $e }

## app-updates
app-updates-downloading-and-verifying-crow = 正在下载并校验 Crow { $version }…
app-updates-couldnt-start-the-new-version = 无法启动新版本：{ $e }

## app-users
app-users-not-applied = 未应用：{ $e }
app-users-ran = 已执行：{ $summary }
app-users-failed = 执行失败：{ $summary } — { $e }
app-users-not-applied-the-passwords-dont = 未应用：两次输入的密码不一致
app-users-new-password = 新密码
app-users-again = 再次输入
app-users-e-g-alice-deploy = 例如 alice、deploy
app-users-e-g-alice-wonderland-optional = 例如 Alice Wonderland（可选）
app-users-password = 密码
app-users-not-applied-crow-logs-in = 未应用：Crow 正以 { $user } 身份登录此服务器；删除该账户会将 Crow（以及通过 Crow 操作的你）锁在门外。请先将服务器切换至其他账户。
app-users-not-applied-thats-the-key = 未应用：这是 Crow 登录此服务器所用的密钥；吊销它会将 Crow 锁在门外。请先为服务器切换其他密钥（密钥 → 切换），再吊销此密钥。

## app-vault-manage
app-vault-manage-current-password = 当前密码
app-vault-manage-2fa-code = 2FA 验证码
app-vault-manage-new-password-8-characters = 新密码（至少 8 个字符）
app-vault-manage-new-password-again = 再次输入新密码
app-vault-manage-the-new-passwords-dont-match = 两次输入的新密码不一致
app-vault-manage-password-changed-your-secrets-and = 密码已更改。你的机密信息和 2FA 设置保持不变。
app-vault-manage-tick-i-understand-first = 请先勾选“我已了解”。
app-vault-manage-crow-is-open-now-no = Crow 现已处于开放状态：无需密码，由系统密钥环保管密钥。
app-vault-manage-still-locked-couldnt-hand-the = 仍处于锁定状态：无法将密钥交由系统密钥环保管（{ $e }）。

## about
about-debug-build = 调试构建
about-release-build = 发布构建
about-about-crow = 关于 Crow
about-crow = Crow
about-native-linux-server-manager-over = 基于 SSH 的原生 Linux 服务器管理工具
about-website = 官网
about-source = 源码
about-community = 社区
about-build = 构建信息
about-platform = 平台
about-profile = 构建配置
about-ui-toolkit = UI 工具包
about-gpui-kit-0-6-1 = GPUI Kit 0.6.1 · WGPU
about-config-engine = 配置引擎
about-crow-config-core-schema-ir = crow-config-core · schema IR
about-vault = 保险库
about-argon2id-chacha20-poly1305-totp = Argon2id · ChaCha20-Poly1305 · TOTP
about-credits = 致谢
about-icons = 图标
about-tabler-icons-mit = Tabler Icons · MIT
about-flags = 国旗图标
about-flag-icons-mit = flag-icons · MIT
about-distro-logos = 发行版图标
about-dashboard-icons-by-homarr-labs = Dashboard Icons by homarr-labs · Apache-2.0
about-geoip-data = GeoIP 数据
about-font = 字体
about-jetbrains-mono-ofl-1-1 = JetBrains Mono · OFL-1.1
about-license = 许可证
about-license-summary = MIT 许可证。个人和商业用途均可免费开源使用。详见代码仓库中的 LICENSE 文件。
about-copied-system-info = ✓ 已复制系统信息
about-copy-system-info = 复制系统信息
about-ok = 确定
about-pre-release = {" "}（预发布版）
about-release-notes = 发行说明
about-skip-this-version = 跳过此版本
about-verify-install = 校验并安装
about-restart-now = 立即重启
about-crow-doesnt-download-anything-unless = 除非你在“设置 → 常规”中启用自动安装，否则 Crow 不会下载任何文件。
about-crow-is-available = Crow { $version }{ $r } 现已可用

## danger-zone
danger-zone-simulated-signal-sent-to-crow = 已向 { $name } 发送模拟 { $action } 信号 — Crow 暂未执行真实的电源操作
danger-zone-this-host-isnt-running-ufw = 此主机未运行 ufw — 无需清空。
danger-zone-ufw-rules-flushed-on = 已在 { $label } 上清空 ufw 规则
danger-zone-power = 电源
danger-zone-through-works-even-when-ssh = 通过 { $name }：即使 SSH 不可用也能生效。
danger-zone-power-off = 关机
danger-zone-simulated-crow-doesnt-send-real = 模拟模式：Crow 暂不向主机发送真实电源信号。请关联云服务商以启用真实电源控制。
danger-zone-reboot-45s-downtime = 重启 · 预计停机 45 秒
danger-zone-snapshots = 快照…
danger-zone-snapshots-2 = 快照
danger-zone-taken-and-listed-at = 在 { $name } 上创建和查看。
danger-zone-flush-firewall = 清空防火墙
danger-zone-resets-ufw-every-rule-is = 重置 ufw：删除所有规则并禁用防火墙。
danger-zone-flush-firewall-ufw = 清空防火墙 (ufw)
danger-zone-rotate-host-keys = 轮换主机密钥
danger-zone-not-built-yet = 尚未实现。
danger-zone-not-yet-built = 尚未实现
danger-zone-lab-containers = 实验容器
danger-zone-stops-every-lab-node-crow = 停止 Crow 在本机创建的所有实验节点，不影响其他容器。
danger-zone-kill-all-lab-containers = 终止所有实验容器
danger-zone-archive-server = 归档服务器
danger-zone-removes-it-from-the-fleet = 从服务器群中移除；其数据将在彻底清除日期前保留，且可随时恢复。
danger-zone-archive-server-2 = 归档服务器
danger-zone-danger-zone = 危险操作区
danger-zone-type-the-actions-keyword-to = 需输入操作关键词以确认 · 禁止一键触发破坏性操作
danger-zone-type-to-confirm = 输入 { $keyword } 以确认：
danger-zone-execute = 执行 ⏎
danger-zone-cancel = 取消

## distro-icon
distro-icon-alma-linux = alma linux
distro-icon-red-hat = red hat
distro-icon-arch-linux = arch linux
distro-icon-azure-linux = azure linux
distro-icon-mac-os = mac os
distro-icon-rhel = RHEL

## identity-bar
identity-bar-local = 本地
identity-bar-lab-container = 实验容器
identity-bar-connecting = 连接中…
identity-bar-connected = 已连接
identity-bar-via-unreachable = 经由 { $name }（不可达）
identity-bar-via = 经由 { $name }
identity-bar-unverified = 未验证
identity-bar-group = 分组
identity-bar-none = 无 ▾
identity-bar-bastion = 跳板机 ✓
identity-bar-bastion-no = 跳板机：否
identity-bar-search = 搜索
identity-bar-reconnect = 重新连接
identity-bar-start-vm = 启动虚拟机
identity-bar-stop-vm = 停止虚拟机
identity-bar-restart-vm = 重启虚拟机
identity-bar-crow-reaches-through-which-is = Crow 经由 { $name2 } 访问 { $name }，但 { $name2 } 本身不可达：请先修复 { $name2 }。{ $detail }
identity-bar-crow-cant-read-right-now = Crow 当前无法读取 { $name } — 连接恢复前下方页面将保持为空。{ $detail }
identity-bar-what-happened = 查看原因 →
identity-bar-set-up-key-login = 配置密钥登录 →
identity-bar-region-unknown = 区域：未知 ▾
identity-bar-region-unknown-2 = { $region_provider } · 区域未知 ▾
identity-bar-set-by-hand = { $place }（手动设置） ▾
identity-bar-by-ip = { $place }（按 IP 识别） ▾

## palette
palette-recent-first = { $scope_label } · 最近优先
palette-text = { $scope_label } · { $count } { $count ->
        [one] 条结果
       *[other] 条结果
    }
palette-nothing-matches-try-a-server = 没有匹配项。请尝试输入服务器名称、页面（日志、防火墙）、配置文件或操作。
palette-navigate = ↑↓ 切换
palette-open = ⏎ 打开
palette-into-a-server = ⇥ 进入服务器
palette-back-out = ⌫ 返回上级
palette-esc-close = esc 关闭

## password-login
password-login-reading-sshds-settings = 正在读取 sshd 配置…
password-login-working-checking-a-fresh-key = 正在处理：检测全新密钥登录、写入附加配置文件、校验配置、重载服务并再次检测…
password-login-done-keep-a-key-for = 已完成。请妥善保管此服务器的密钥：之后将无法再使用密码登录。
password-login-password-login-is-still-on = 密码登录仍处于开启状态。
password-login-password-login-is-on-anyone = 密码登录已开启。任何猜中或窃取密码的人都能登录，且自动化扫描脚本会持续尝试暴力破解。关闭后将仅允许 SSH 密钥登录。
password-login-what-crow-will-do-stopping = Crow 将按以下步骤执行，遇到任何问题会立即中止并回滚：
password-login-1-check-that-a-fresh = 1. 验证全新的密钥登录可用（建立新连接，而非复用 Crow 当前连接）。
password-login-2-write-passwordauthentication-no-kbdinteractiveauthentication = 2. 写入 { $dropin }（PasswordAuthentication no、KbdInteractiveAuthentication no）；该文件优先于其他附加配置读取，避免被云镜像默认设置覆盖。
password-login-3-validate-with-sshd-t = 3. 使用 sshd -t 校验语法，并通过 sshd -T 确认密码登录确已关闭。
password-login-4-reload-sshd-open-sessions = 4. 重载 sshd（已打开的会话保持不断开），然后再次测试全新的密钥登录；若失败则删除该文件并重载。
password-login-these-accounts-have-a-password = 以下账户设置了密码，关闭后将无法用密码通过 SSH 登录：{ $pre }。请先确保每个账户都已配置密钥。
password-login-i-understand = 我已了解
password-login-turn-off-ssh-password-login = 关闭 SSH 密码登录 · { $server_name }
password-login-turn-off-password-login = 关闭密码登录
password-login-cancel = 取消
password-login-close = 关闭

## recovery-panel
recovery-panel-checking = 检查中
recovery-panel-what-to-do = 处理方式
recovery-panel-trust-new-key = 信任新密钥
recovery-panel-install-key-with-password = 使用密码安装密钥
recovery-panel-try-again = 重试
recovery-panel-close = 关闭

## sidebar
sidebar-overview = 概览
sidebar-history = 历史记录
sidebar-services = 服务
sidebar-processes = 进程
sidebar-sockets = 套接字
sidebar-containers = 容器
sidebar-config = 配置
sidebar-logs = 日志
sidebar-files = 文件
sidebar-cron = Cron
sidebar-users = 用户
sidebar-firewall = 防火墙
sidebar-terminal = 终端
sidebar-collapse = 收起
sidebar-danger-zone = 危险操作区
sidebar-plugins = 插件

## snapshot-offer
snapshot-offer-snapshot-the-whole-server-at = 是否先在 { $provider } 为整台服务器创建快照？
snapshot-offer-youre-about-to-apply-a = 你即将应用 { $file }（{ $description }）。此处的配置失误可能导致 SSH 被锁死，届时 Crow 的文件备份也无法连接服务器进行回滚。使用 { $provider } 快照可从外部还原整台机器。更改会等待 { $provider } 接受快照请求后再执行；若快照失败，则不会应用任何更改。
snapshot-offer-remember-my-choice-for-these = 记住我对此类更改的选择
snapshot-offer-taking-snapshot = 正在创建快照…
snapshot-offer-snapshot-first-then-apply = 先创建快照再应用
snapshot-offer-apply-without = 直接应用
snapshot-offer-cancel = 取消

## snapshots-panel
snapshots-panel-asking = 正在向 { $provider } 查询…
snapshots-panel-has-no-snapshots-of-yet = { $provider } 尚无 { $server } 的快照。
snapshots-panel-automatic = （自动）
snapshots-panel-snapshots = 快照 · { $server }
snapshots-panel-at = 位于 { $provider }
snapshots-panel-restore-a-snapshot-from-the = 请在云服务商控制台恢复快照：恢复快照会替换服务器磁盘，Crow 不会代你执行此操作。

## stance
stance-2fa = 2FA
stance-text = · { $weak } { $weak ->
        [one] 项风险
       *[other] 项风险
    }
stance-security-stance = 防护状态
stance-no-vault-password-key-held = 无保险库密码 · 密钥由系统密钥环保管
stance-vault-password-2fa-key-locked = 保险库密码 + 2FA · 密钥由你的密码锁定
stance-weakening-it-right-now = 当前削弱防护的因素
stance-what-it-protects = 防护范围
stance-what-youre-exposed-to = 面临的风险
stance-what-it-costs = 使用代价
stance-nothing-is-usable-without-your = 未输入密码和 2FA 验证码时无法打开 Crow，且没有密码无法读取其中的机密信息。代价是：每次都需要解锁，丢失任意一项都将导致无法进入。
stance-no-unlocking-at-the-price = 无需解锁，代价是以你身份运行的任何程序都能读取所有机密信息。
stance-switch-to-locked = 切换为锁定状态 →
stance-lock-now = 立即锁定
stance-vault-security-settings = 保险库与安全设置
stance-no-password = 无密码
stance-password-2fa = 密码 + 2FA
stance-protects = 防护范围
stance-exposed-to = 面临风险
stance-costs = 使用代价
stance-stay-open-and-save = 保持开放状态并保存
stance-i-understand-while-im-logged = 我已了解：在我登录期间，以我身份运行的任何程序都可以读取这些机密信息。
stance-go-locked-set-a-password = 启用锁定状态：设置密码 →
stance-where-should-this-secret-stand = 如何保护此机密信息？
stance-crow-is-about-to-store = Crow 即将存储第一条机密信息。两种防护状态都会对其进行加密，区别在于谁能访问以及你需要付出什么代价。请审慎选择。之后你也可以通过防护状态徽章切换为锁定状态。
stance-cancel-dont-save = 取消（不保存）
stance-the-other-stance = 另一种防护状态（{ $label }）：{ $other }

## stat-strip
stat-strip-vcpu-peak = { $vcpu_count } vCPU · 峰值 { $m }%
stat-strip-inodes-iowait = inodes { $pct_or_dash } · iowait { $pct_or_dash2 }
stat-strip-mb-s = ↓ { $rx_mbps } · ↑ { $tx_mbps } Mb/s
stat-strip-turbo-buffer = 加速缓冲
stat-strip-s-lag-local-memory-cache = · -{ $lag_secs }s 延迟 · 本地内存缓存
stat-strip-ahead-in-s = 预警 · { $description } · { $lead_seconds }s 后
stat-strip-next-s-nothing-unusual = 未来 { $lag_secs }s：无异常
stat-strip-cpu-load = CPU 负载
stat-strip-memory = 内存
stat-strip-disk-nvme = 磁盘 { $disk_mount } (NVME)
stat-strip-disk-partitions = 文件系统分区
stat-strip-disk-refresh = 刷新
stat-strip-disk-loading = 正在读取 df…
stat-strip-disk-col-mount = 挂载点
stat-strip-disk-col-filesystem = 文件系统
stat-strip-disk-col-size = 容量
stat-strip-disk-col-used = 已用
stat-strip-disk-col-avail = 可用
stat-strip-disk-col-use = 使用率
stat-strip-disk-empty = 未发现非 tmpfs 分区。
stat-strip-disk-querying = 正在通过无代理 SSH 查询文件系统遥测数据…
stat-strip-load-avg = 平均负载
stat-strip-uptime = 运行时间
stat-strip-sampled = 采样于 { $last_sample_ts }
stat-strip-network = 网络
stat-strip-mb-s-2 = Mb/s

## status-bar
status-bar-no-open-alerts = 无未处理告警
run-toast-view-details = 查看详情
status-bar-1-open-alert = 1 条未处理告警
status-bar-open-alerts = { $n } 条未处理告警
status-bar-agentless-ssh = 无代理 · ssh
status-bar-v-available = v{ $v } 可用 ↗

## titlebar
titlebar-crow = CROW
titlebar-fleet = 服务器群
titlebar-agentless-ssh = { $server_count } { $server_count ->
        [one] 台主机
       *[other] 台主机
    } · 无代理 ssh
titlebar-srv = 服务器
titlebar-utc = UTC
titlebar-you = 本地
titlebar-clock-this-computer = 本机
titlebar-clock-your-time-in = 你的时区时间
titlebar-clock-add-zones = 添加时区…
titlebar-clock-manage-zones = 管理时区…
titlebar-overview = { $name } · 概览
titlebar-server-overview = 服务器概览
titlebar-fleet-overview = 服务器群概览
titlebar-enroll-new-server = 纳管新服务器…
titlebar-this-server = 当前服务器
titlebar-managed-configs = 托管配置
titlebar-systemd-journal-logs = Systemd 日志
titlebar-application = 应用
titlebar-command-palette = 命令面板…
titlebar-settings = 设置
titlebar-about-crow = 关于 Crow…
titlebar-session = 会话
titlebar-lock-vault-disconnect = 锁定保险库并断开连接
titlebar-quit-crow = 退出 Crow

## audit-model
audit-model-by = { $text } · 操作者：{ $a }
audit-model-enrolled = 已纳管 { $login_user }@{ $host }:{ $port }
audit-model-saved = 已保存 { $target }
audit-model-restored-an-earlier-version-of = 已恢复 { $target } 的历史版本
audit-model-baseline-for = { $target } 的基线：{ $before_state }
audit-model-killed-process = 已终止进程 { $target }
audit-model-purged-stored-data-for = 已彻底清除 { $target } 的存储数据
audit-model-turned-off-ssh-password-login = 已关闭 SSH 密码登录
audit-model-trusted-a-new-host-key = 已信任 { $target } 的新主机密钥
audit-model-opened-a-terminal = 打开了终端
audit-model-at-the-provider = 在云服务商执行 { $k }
audit-model-rolling-reboot = 滚动重启：{ $before_state }
audit-model-ufw = ufw { $target }
audit-model-user = 用户 { $target }

## audit
audit-audit-log = 审计日志
audit-failed-every-server = { $count } { $count ->
        [one] 条变更
       *[other] 条变更
    } · { $failed } 条失败 · 所有服务器
audit-server = 服务器
audit-kind = 类型
audit-nothing-recorded-yet = 暂无记录。

## config-cron-editor
config-cron-editor-every-minute = 每分钟 (* * * * *)
config-cron-editor-every-minutes = 每 { $step } 分钟
config-cron-editor-every-hour-on-the-hour = 每小时整点 (0 * * * *)
config-cron-editor-every-hour-at-minute = 每小时第 { $m } 分钟
config-cron-editor-every-day-at = 每天 { $h }:{ $m }
config-cron-editor-sunday = 周日
config-cron-editor-monday = 周一
config-cron-editor-tuesday = 周二
config-cron-editor-wednesday = 周三
config-cron-editor-thursday = 周四
config-cron-editor-friday = 周五
config-cron-editor-saturday = 周六
config-cron-editor-weekday-mon-fri = 工作日（周一至周五）
config-cron-editor-weekend-sat-sun = 周末（周六、周日）
config-cron-editor-weekly-on-at = 每周 { $day_name } { $h }:{ $m }
config-cron-editor-monthly-on-day-at = 每月 { $dom } 日 { $h }:{ $m }
config-cron-editor-schedule = 计划：{ $m } { $h } { $dom } { $mon } { $dow }
config-cron-editor-active-schedules = { $active_count } 个活动计划
config-cron-editor-unsaved-edits = 有未保存修改
config-cron-editor-in-sync = 已同步
config-cron-editor-new-cron-job = + 新建 Cron 任务
config-cron-editor-revert = 还原
config-cron-editor-stage-apply = 暂存并应用
config-cron-editor-history = 历史 · { $rev_count }
config-cron-editor-each-job-runs-as-its = 每个任务以其指定的用户身份运行 · 保存后 cron 会自动重新读取 /etc/crontab
config-cron-editor-no-jobs-in-etc-crontab = /etc/crontab 中暂无任务。点击“+ 新建 Cron 任务”以添加。
config-cron-editor-on = 启用
config-cron-editor-schedule-2 = 计划
config-cron-editor-user = 用户
config-cron-editor-command = 命令
config-cron-editor-every-15m = 每 15 分钟
config-cron-editor-hourly = 每小时
config-cron-editor-daily-3-am = 每天（凌晨 3 点）
config-cron-editor-daily-midnight = 每天（午夜）
config-cron-editor-weekly-sun = 每周（周日）
config-cron-editor-monthly-1st = 每月（1 日）
config-cron-editor-workdays-9-am = 工作日（上午 9 点）
config-cron-editor-quick-schedule-presets = 快捷计划预设
config-cron-editor-5-field-schedule-expression = 5 字段计划表达式
config-cron-editor-minute-0-59 = 分钟 (0-59)
config-cron-editor-hour-0-23 = 小时 (0-23)
config-cron-editor-day-of-month-1-31 = 日期 (1-31)
config-cron-editor-month-1-12 = 月份 (1-12)
config-cron-editor-day-of-week-0-7 = 星期 (0-7)
config-cron-editor-execution-user = 执行用户
config-cron-editor-shell-command = Shell 命令
config-cron-editor-any = {"*"}（任意）

## config-journald-editor
config-journald-editor-crash-safe = 崩溃安全
config-journald-editor-volatile-risk = 易失风险
config-journald-editor-unsaved-edits = 有未保存修改
config-journald-editor-in-sync = 已同步
config-journald-editor-usage = 用量：{ $disk_usage_display } / { $max_use_display }
config-journald-editor-revert = 还原
config-journald-editor-stage-apply-config = 暂存并应用配置
config-journald-editor-history = 历史 · { $rev_count }
config-journald-editor-why-default-linux-journal-configs = 为何默认的 Linux 日志配置在生产环境中不可靠
config-journald-editor-by-default-systemd-journal-uses = 默认情况下，systemd journal 使用隐式编译期限制和 Storage=auto。在繁忙服务器或故障重启后，日志可能在 30 分钟内被轮转清除或完全消失。Crow-Config 强制设定明确边界，确保崩溃现场证据永不丢失。
config-journald-editor-storage = Storage
config-journald-editor-controls-where-journal-files-are = 控制日志文件的存储位置。Volatile 将日志保存在内存 (/run) 中，重启后会永久清除。Persistent 确保日志写入 /var/log/journal/。
config-journald-editor-persistent-rec = 持久化（推荐）
config-journald-editor-survives-reboots = 重启后保留
config-journald-editor-volatile = 易失性
config-journald-editor-ram-only-wiped-on-reboot = 仅存内存 · 重启清除
config-journald-editor-auto = 自动
config-journald-editor-default-fallback = 默认回退
config-journald-editor-systemmaxuse = SystemMaxUse
config-journald-editor-the-maximum-disk-space-journals = 日志在持久化存储中可占用的最大磁盘空间。超出后，systemd 将删除最早的归档文件。
config-journald-editor-4g-rec = 4G（推荐）
config-journald-editor-custom = 自定义
config-journald-editor-maxretentionsec = MaxRetentionSec
config-journald-editor-the-maximum-time-to-store = 日志条目的最长保留时间。防止日志量较低时旧日志归档无限期残留。
config-journald-editor-30day-rec = 30day（推荐）
config-journald-editor-0-unlimited = 0（不限制）
config-journald-editor-systemkeepfree = SystemKeepFree
config-journald-editor-guarantees-that-at-least-this = 确保根文件系统至少保留这么多可用磁盘空间，防止日志洪峰耗尽磁盘导致崩溃。
config-journald-editor-1-0-gb = 1.0 GB
config-journald-editor-2-0-gb-rec = 2.0 GB（推荐）
config-journald-editor-5-0-gb = 5.0 GB
config-journald-editor-ratelimitburst-ratelimitintervalsec = RateLimitBurst / RateLimitIntervalSec
config-journald-editor-suppresses-runaway-spam-loops-from = 抑制失控的日志刷屏循环，避免淹没日志并拖垮系统（默认每 30 秒 10,000 条）。
config-journald-editor-entries-s = { $rate_limit_burst } 条 / { $rate_limit_interval_sec }s
config-journald-editor-anti-flood-enabled = ✓ 已启用防洪峰限流

## config-managed-files
config-managed-files-config-files = 配置文件
config-managed-files-unverified-distro-generic-scan-only = ⚠ 未验证的发行版 — 仅执行通用扫描，部分配置可能缺失。
config-managed-files-crow-ui-mapped = ● Crow UI 映射
config-managed-files-edited = 已修改
config-managed-files-crow-ui = Crow UI
config-managed-files-system-configs-raw = ○ 系统配置（纯文本）
config-managed-files-ro = 只读
config-managed-files-raw = 纯文本
config-managed-files-schema-packs-active = 已启用的 Schema 包
config-managed-files-systemd-postgres-openssh-ufw = systemd · postgres · openssh · ufw

## config-pending-diff-rail
config-pending-diff-rail-save-failed = 保存失败 · { $err }
config-pending-diff-rail-read-only = 只读 · { $reason }
config-pending-diff-rail-history = 历史 · { $err }
config-pending-diff-rail-restore-v = 恢复 v{ $v }？
config-pending-diff-rail-same-as-host = 与主机一致
config-pending-diff-rail-pending-diff = 待应用差异
config-pending-diff-rail-unified = unified · { $sel_file }
config-pending-diff-rail-author = 作者：
config-pending-diff-rail-on-host = --- 主机/{ $sel_file }
config-pending-diff-rail-back-to-pending-diff = ← 返回待应用差异
config-pending-diff-rail-baseline = --- 基线/{ $sel_file }
config-pending-diff-rail-staged-unsaved = +++ 暂存/{ $sel_file }（未保存）
config-pending-diff-rail-no-unsaved-edits = 无未保存修改
config-pending-diff-rail-on-save = 保存时行为
config-pending-diff-rail-version-history-revisions = 版本历史（{ $count } 个修订版）
config-pending-diff-rail-on-host-not-recorded = 主机当前版本：未记录
config-pending-diff-rail-on-host-v = 主机当前版本：v{ $active_rev }
config-pending-diff-rail-hash-only = 仅哈希
config-pending-diff-rail-restore = 恢复
config-pending-diff-rail-current = 当前
config-pending-diff-rail-by = 操作者：
config-pending-diff-rail-baseline-2 = 基线
config-pending-diff-rail-pin-as-baseline = 固定为基线
config-pending-diff-rail-revert = 还原
config-pending-diff-rail-stage-apply = 暂存并应用
config-pending-diff-rail-written-atomically-temp-file-then = 原子写入：先写临时文件再重命名
config-pending-diff-rail-structured-edits-keep-comments-and = 结构化编辑会保留注释与排版
config-pending-diff-rail-no-host-validator-for-this = 此格式无主机端校验器
config-pending-diff-rail-checked-on-the-host-first = 先在主机端校验：{ $cmds }
config-pending-diff-rail-plain-text-nothing-checks-it = 纯文本：写入前不执行校验
config-pending-diff-rail-not-kept-in-history-crow = 不记录历史：Crow 未从主机读取此文件
config-pending-diff-rail-every-version-kept-in-history = 每个版本均加密保存在历史记录中
config-pending-diff-rail-history-keeps-hashes-only-no = 历史记录仅保存哈希：无可用加密密钥
config-pending-diff-rail-history-not-loaded-yet = 历史记录尚未加载
config-pending-diff-rail-none-pinned-pin-as-baseline = 尚未固定基线。对任意修订版点击“固定为基线”，即可将其设为 { $scope_label } 的标准 { $filename }；存在差异的服务器将显示为配置漂移。
config-pending-diff-rail-matches-the-baseline = 与基线一致
config-pending-diff-rail-same-settings-as-the-baseline = 配置项与基线一致；仅注释或排版不同
config-pending-diff-rail-drifted-from-the-baseline = 已相对基线发生配置漂移
config-pending-diff-rail-more = … 还有 { $more } 项
config-pending-diff-rail-pinned-from-for-by = 由 { $set_by } 从 { $from_server } 固定为 { $scope_label } 的基线
config-pending-diff-rail-load-baseline-into-editor = 将基线加载到编辑器
config-pending-diff-rail-unpin = 取消固定

## config-raw-editor
config-raw-editor-traditional-editor = 传统编辑器
config-raw-editor-edited = 已编辑 (+{ $add_count } -{ $del_count })
config-raw-editor-v-baseline = v{ $active_revision }（基线）
config-raw-editor-author = 作者：
config-raw-editor-history = 历史 · { $count }
config-raw-editor-structured-view = 结构化视图
config-raw-editor-revert-baseline = 恢复基线
config-raw-editor-stage-version = 暂存版本
config-raw-editor-lines = { $line_count } 行
config-raw-editor-bytes = { $count } 字节
config-raw-editor-utf-8 = UTF-8
config-raw-editor-unix-lf = UNIX (LF)
config-raw-editor-revisions = 修订版：{ $count }
config-raw-editor-read-only = 只读
config-raw-editor-unsaved-staged-changes = ● 有未保存的暂存更改
config-raw-editor-clean-baseline = ✓ 干净基线

## config-sshd-sheet
config-sshd-sheet-some-files-this-config-includes = 此配置包含的部分文件无法读取，因此以下值可能与 sshd 实际使用的值不同：
config-sshd-sheet-other-directives = 其他指令
config-sshd-sheet-match-in = MATCH { $scope } · 位于 { $path }
config-sshd-sheet-match-applies-only-when-this = MATCH { $scope } · 仅在此条件匹配时生效
config-sshd-sheet-nothing-to-fix = 无需修复
config-sshd-sheet-1-to-fix = 1 项待修复
config-sshd-sheet-to-fix = { $n } 项待修复
config-sshd-sheet-security-posture = 安全态势
config-sshd-sheet-fine = { $count } 项正常
config-sshd-sheet-set-in = 设置于 { $src }
config-sshd-sheet-sshds-default = sshd 默认值
config-sshd-sheet-set = 设为 { $v }
config-sshd-sheet-turn-off-safely = 安全关闭…
config-sshd-sheet-not-set = 未设置
config-sshd-sheet-line = 第 { $l } 行
config-sshd-sheet-ignored-sets-it-first = { $at } · 已忽略：{ $by } 优先设置了该项
config-sshd-sheet-ignored-set-earlier = { $at } · 已忽略，前文已设置
config-sshd-sheet-back-to-sshds-default-removes = 恢复为 sshd 默认值（将删除该行）
config-sshd-sheet-remove-the-line = 删除该行
config-sshd-sheet-default = 默认

## config-state
config-state-differs-from-the-baseline-only = 与基线不同（仅保留了哈希值）
config-state-was-not-found-on-this = 此服务器上未找到 { $file }
config-state-new-job = 新任务

## config-structured-editor
config-structured-editor-recommended = 推荐
config-structured-editor-caution = 谨慎
config-structured-editor-weak = 较弱
config-structured-editor-never-on-prod = 严禁用于生产
config-structured-editor-deny = 拒绝
config-structured-editor-lets-run = 允许 { $field } 运行 { $risk }
config-structured-editor-crow-ui = Crow 界面 · { $plugin_name } · { $kind }
config-structured-editor-edited = 已编辑 (+{ $add_count } -{ $del_count })
config-structured-editor-v-baseline = v{ $active_revision }（基线）
config-structured-editor-text-view = 文本视图
config-structured-editor-history = 历史
config-structured-editor-revert = 撤销更改
config-structured-editor-stage-version = 暂存版本
config-structured-editor-rows-are-evaluated-top-to = 各行按从上到下的顺序评估
config-structured-editor-1-value-here-isnt = 此处有 1 个值并非
config-structured-editor-values-here-arent = 此处有 { $not_running } 个值并非
config-structured-editor-not-running-yet-what-the = 尚未生效 · { $what }内核当前运行的值；重启或执行 sysctl --system 后生效
config-structured-editor-managed-by-it-rewrites-this = 由 { $m } 管理 · 该工具会重写此文件，在此处的编辑将被覆盖；请改在 { $m2 } 中修改 DNS 设置
config-structured-editor-read-only = 只读 · { $r }
config-structured-editor-edit-rejected = 编辑被拒绝 · { $e }
config-structured-editor-line = 行号
config-structured-editor-add-directive = + 添加指令
config-structured-editor-no-entries-only-comments-or = 无条目——仅包含注释或空行。
config-structured-editor-move-up-rules-are-read = 上移：规则按从上到下的顺序读取
config-structured-editor-scoped-to-match-read-only = 作用域限定于 Match { $s }——在 crow-config 支持 Match 块建模前为只读（ERR-12）
config-structured-editor-add-row = + 添加行
config-structured-editor-add = 添加
config-structured-editor-added-at-the-end-of = 将添加到此块末尾。新块请在文本视图中输入。
config-structured-editor-added-at-the-end-of-2 = 将添加到文件末尾。
config-structured-editor-added-at-the-end-of-3 = 将添加到此节末尾。新节请在文本视图中输入。
config-structured-editor-this-change-introduces-values-rated = 此变更引入了评级为“严禁用于生产”的值：
config-structured-editor-type-to-stage-it = 输入 { $risk_confirm_keyword } 以暂存：
config-structured-editor-stage-anyway = 仍要暂存
config-structured-editor-cancel = 取消
config-structured-editor-order-matters = 顺序重要 · { $ir }

## containers
containers-running = 正在运行：{ $b }…
containers-reading-the-servers-containers = 正在读取服务器上的容器…
containers-couldnt-read-the-server = 无法读取服务器：{ $e }
containers-containers = 容器 · { $server_name }
containers-running-2 = { $running }/{ $count } 运行中
containers-reading = 读取中…
containers-refresh = 刷新
containers-fix-it-on-the-server = 在服务器上修复
containers-neither-docker-nor-podman-is = 此服务器上未安装 Docker 或 Podman。
containers-no-container-runtime-crow-can = 此处没有 Crow 可用的容器运行时。
containers-no-containers-on-this-server = 此服务器上没有容器。
containers-standalone = 独立容器
containers-not-in-a-compose-stack = { $count } 个不属于 Compose 堆栈
containers-up = 启动
containers-restart = 重启
containers-down = 停止并移除
containers-running-3 = { $running }/{ $count } 运行中
containers-create-and-start-every-service = 要创建并启动此堆栈中的所有服务吗（可能会拉取镜像）？
containers-restart-every-container-in-this = 要重启此堆栈中的所有容器吗？每个容器都将短暂中断。
containers-stop-and-remove-this-stacks = 要停止并移除此堆栈的容器和网络吗？命名卷将会保留。
containers-cancel = 取消
containers-name = 名称
containers-image = 镜像
containers-state = 状态
containers-published-ports = 映射端口
containers-restarts = 重启次数
containers-cpu = CPU
containers-memory = 内存
containers-net-io = 网络 ↓ ↑
containers-network-in-out = 网络入站 / 出站
containers-disk-read-write = 磁盘读取 / 写入
containers-processes = 进程数
containers-stack-uses = 占用 { $cpu } CPU · { $mem }
containers-alert-unhealthy = 容器 { $name } 不健康：其健康检查失败
containers-alert-exited = 容器 { $name } 已停止，退出码为 { $code }
containers-alert-restarted = 容器 { $name } 崩溃并已重启（目前已重启 { $n } 次）
containers-usage = 资源用量
containers-usage-at = { $when } 时。移出图表以查看最新数据。
containers-usage-hint = Crow 打开期间，每分钟从每台可达服务器采样一次。悬停图表可查看某一时刻的数据。
containers-usage-none-yet = 此容器暂无采样数据。首次采样将在一分钟内到达；已停止的容器无数据。
containers-network-rate = 网络入站 + 出站
containers-usage-restarted = 已重启 / 恢复运行
containers-runtime = 运行时
containers-all-nets = 全部网络
containers-root = {" "}· root
containers-no-output-yet = 暂无输出。
containers-reading-logs = 正在读取日志…
containers-reading-2 = 读取中…
containers-start = 启动
containers-stop = 停止
containers-start-this-container = 要启动此容器吗？
containers-stop-this-container-what-it = 要停止此容器吗？它提供的服务将中断，直到再次启动。
containers-restart-this-container-its-down = 要重启此容器吗？服务将短暂中断。
containers-logs = 日志
containers-inspect = 检查详情
containers-newest-first = 最新优先
containers-following = 跟踪中
containers-follow = 跟踪日志
containers-environment-values-hidden = 环境变量值已隐藏

## files-collector
files-collector-binary-file-nothing-to-show = 二进制文件：无法以文本显示
files-collector-invalid-folder-name = 无效的文件夹名称

## files-models
files-models-kb = { $size_bytes } KB
files-models-mb = { $size_bytes } MB
files-models-gb = { $size_bytes } GB

## files
files-files = 文件
files-up = 上一级
files-folder = + 文件夹
files-name = 名称
files-size = 大小
files-perms = 权限
files-owner = 所有者
files-group = 所属组
files-modified = 修改时间
files-empty-directory = 空目录
files-create = 创建 ⏎
files-cancel = 取消
files-edit-in-a-terminal-nano = 在终端中编辑 (nano)
files-delete-empty-directory-this-cannot = 确定要删除空目录 { $del_name } 吗？此操作无法撤销。
files-delete-this-cannot-be-undone = 确定要删除 { $del_name } 吗？此操作无法撤销。
files-cancel-2 = 取消
files-delete = 删除 ⏎
files-others = 其他用户
files-everyone-else = 所有其他用户
files-setuid = SETUID
files-runs-as-its-owner = 以所有者身份运行
files-setgid = SETGID
files-new-files-get-this-group = 新文件继承此所属组
files-runs-as-its-group = 以所属组身份运行
files-sticky = STICKY
files-only-owners-delete-inside = 仅所有者可删除目录内文件
files-anyone-on-the-server-can = 服务器上的任何用户均可修改此文件
files-applying = 应用中…
files-chmod = chmod { $mode }
files-reading = 读取中…
files-first-kb-lines = 前 { $collector } KB · { $lines } 行
files-text = { $lines } { $lines ->
       *[other] 行
    }
files-edit-in-terminal = 在终端中编辑
files-editing-closes-when-the-editor-does = 正在编辑 { $path } · 编辑器关闭时随之关闭
files-reading-the-file = 正在读取文件…

## firewall-detector
firewall-detector-ufw-is-active-but-its = ufw 已启用，但无法解析其状态输出。
firewall-detector-ufw-is-installed-but-inactive = 已安装 UFW，但未启用。系统 netfilter 数据包过滤已禁用。
firewall-detector-ufw-is-installed-but-crow = 已安装 ufw，但 Crow 无法以 root 身份读取其规则：{ $e }
firewall-detector-firewalld-is-installed-but-not = 已安装 firewalld，但未运行，因此不会过滤任何流量。
firewall-detector-firewalld-is-running-but-crow = firewalld 正在运行，但 Crow 无法以 root 身份读取其区域配置：{ $e }
firewall-detector-nftables-iptables-are-here-but = 已检测到 nftables/iptables，但 Crow 无法以 root 身份读取规则集：{ $e }
firewall-detector-no-firewall-tooling-ufw-firewalld = 此主机上未找到防火墙工具（ufw、firewalld、nftables、iptables）。

## firewalld
firewalld-from = 来自 { $z }
firewalld-on = 位于 { $z }
firewalld-every-interface-not-in-another = 未划归其他区域的所有接口
firewalld-zone-accepts-all-traffic = 区域 { $name } 接受所有流量（{ $binding }）
firewalld-service-ports-not-known-zone = 服务 { $svc }（端口未知）· 区域 { $name }
firewalld-service-zone = 服务 { $svc } · 区域 { $name }
firewalld-port-zone = 端口 · 区域 { $name }
firewalld-rich-rule-zone = 富规则 · 区域 { $name }
firewalld-rich-rule-service-zone = 富规则，服务 { $svc } · 区域 { $name }
firewalld-rich-rule-not-interpreted = 富规则（未解析）：{ $raw_rule }
firewalld-the-running-firewall-differs-from = 运行中的防火墙配置与已保存（永久）配置不同：重载或重启将丢失仅限运行时的更改。

## firewall-lockout
firewall-lockout-crow-cant-see-which-rules = Crow 无法预知此操作后将生效的规则，因此无法确认当前 SSH 连接所使用的端口 { $port }/tcp 是否仍然放行。
firewall-lockout-after-this-port-tcp-crows = 此操作后，端口 { $port }/tcp（Crow 的 SSH 连接端口）将仅允许来自 { $value } 的连接。若 Crow 并非从该地址连接，下次登录将被拒绝。
firewall-lockout-this-stops-port-tcp-the = 此操作将阻止端口 { $port }/tcp（Crow 当前使用的 SSH 端口）的放行。下次 SSH 登录（包括 Crow）将被拒绝。

## firewall-models
firewall-models-ufw-uncomplicated-firewall = UFW (Uncomplicated Firewall)
firewall-models-unmanaged-none-detected = 未托管 / 未检测到
firewall-models-in = 入站
firewall-models-out = 出站
firewall-models-fwd = 转发
firewall-models-allow = 允许
firewall-models-deny = 拒绝
firewall-models-reject = 驳回
firewall-models-limit = 限速
firewall-models-tcp = TCP
firewall-models-udp = UDP
firewall-models-tcp-udp = TCP+UDP
firewall-models-any = 任意
firewall-models-tcp-udp-2 = { $port }/tcp,udp
firewall-models-firewall-allowed = 防火墙：已放行
firewall-models-firewall-blocked = 防火墙：已拦截
firewall-models-firewall-allow-default = 防火墙：默认放行
firewall-models-firewall-no-inbound-rule = 防火墙：无入站规则
firewall-models-firewall-inactive = 防火墙：未启用
firewall-models-firewall-not-read = 防火墙：未读取

## firewall
firewall-firewall-is-currently-disabled-by = 管理员当前已禁用防火墙。
firewall-all = 全部
firewall-allow = 允许
firewall-deny = 拒绝
firewall-limit = 限速
firewall-firewall = 防火墙
firewall-on = { $short_name } · 已启用 · { $total_rules } { $total_rules ->
       *[other] 条规则
    }
firewall-stage = 暂存 +{ $add_count } −{ $del_count }
firewall-staged-firewall-rule-changes = 已暂存的防火墙规则更改
firewall-audit = 审计
firewall-rule-table = 规则表
firewall-raw-ruleset = 原始规则集
firewall-reload = 重载
firewall-disable = 禁用
firewall-add-rule = + 添加规则
firewall-defaults = 默认策略
firewall-quick-open = 快速放行
firewall-action = 动作
firewall-dir = 方向
firewall-port = 端口
firewall-from = 来源
firewall-to = 目标
firewall-comment = 备注
firewall-no-rules-yet-everything-follows = 暂无规则：所有流量均遵循上述默认策略
firewall-no-rules-match-try-all = 无匹配规则：请尝试切换为“全部”或清空搜索条件
firewall-running = 正在运行：{ $p } …
firewall-read-only-crow-reads-the = 只读：Crow 可读取 { $label } 规则集（input 链及其跳转目标），但不会写入原始规则集。
firewall-read-only-crow-reads-the-2 = 只读：Crow 可读取 { $label }（运行中配置），但暂不支持修改；请使用其原生工具进行编辑。
firewall-changes-go-to-firewallds-running = 更改将同时写入 firewalld 的运行时配置和已保存（永久）配置，因此立即生效并在重载后保留。
firewall-this-could-lock-you-out = 此操作可能导致您被锁定在外
firewall-type-confirm-to-apply-it = 输入 CONFIRM 以强制应用：
firewall-apply-anyway = 强制应用
firewall-cancel = 取消

## firewall-new-rule-modal
firewall-new-rule-modal-anywhere = 任意地址
firewall-new-rule-modal-will-run-running-saved-config = 将执行（运行时 + 已保存配置）
firewall-new-rule-modal-not-valid-for-firewalld = 对 firewalld 无效
firewall-new-rule-modal-will-run = 将执行
firewall-new-rule-modal-add-rule = 添加规则
firewall-new-rule-modal-action = 动作
firewall-new-rule-modal-allow = 允许
firewall-new-rule-modal-deny = 拒绝
firewall-new-rule-modal-reject = 驳回
firewall-new-rule-modal-limit = 限速
firewall-new-rule-modal-protocol = 协议
firewall-new-rule-modal-tcp = TCP
firewall-new-rule-modal-udp = UDP
firewall-new-rule-modal-tcp-udp = TCP+UDP
firewall-new-rule-modal-any = 任意
firewall-new-rule-modal-port = 端口
firewall-new-rule-modal-from-2 = 来源
firewall-new-rule-modal-comment-2 = 备注
firewall-new-rule-modal-enter-adds-it-esc-or = 按 Enter 添加 · 按 Esc 或点击外部取消
firewall-new-rule-modal-cancel = 取消

## firewall-non-operational
firewall-non-operational-no-firewall-running = 未运行防火墙
firewall-non-operational-why = 原因
firewall-non-operational-firewall-tools-on-the-host = 主机上的防火墙工具
firewall-non-operational-no-standard-packet-filter-binaries = 未找到标准数据包过滤程序（ufw、firewalld、iptables）
firewall-non-operational-to-turn-it-on = 启用方式：
firewall-non-operational-to-set-one-up-ufw = 配置防火墙（ufw）：
firewall-non-operational-turn-the-firewall-on = 启用防火墙

## fleet-archived
fleet-archived-active-fleet = 活跃服务器群 ({ $active_n })
fleet-archived-archived = 已归档 ({ $archived_n })
fleet-archived-danger-zone = 危险操作区
fleet-archived-host = 主机
fleet-archived-address = 地址
fleet-archived-env = 环境
fleet-archived-role = 角色
fleet-archived-archived-2 = 归档时间
fleet-archived-stored-data = 已存数据
fleet-archived-restore = 恢复
fleet-archived-no-archived-servers = 无已归档服务器
fleet-archived-archiving-takes-a-server-out = 归档会将服务器移出服务器群而不会删除它。任何记录都不会被直接删除。
fleet-archived-purge-log = 清除日志
fleet-archived-record-s-crows-own-audit = { $count } 条记录 · Crow 自带的审计追踪
fleet-archived-nothing-has-been-purged-yet = 尚未彻底清除任何数据。
fleet-archived-archive = 归档 { $name }
fleet-archived-leaves-the-active-fleet-crow = { $name } 将移出活跃服务器群。Crow 将停止轮询并关闭其 SSH 连接。
fleet-archived-its-stored-data-change-history = 其存储的数据（变更历史和密钥关联记录）将于 { $purge_due } 删除。
fleet-archived-the-server-record-itself-is = 服务器记录本身绝不会被删除：地址、端口、用户、密钥、跳板机、环境、角色、分组、标签、主机密钥指纹以及操作系统信息都将保留。在彻底清除执行前，可随时从“已归档”标签页恢复；彻底清除后仍可恢复，但不再包含历史记录。
fleet-archived-cancel = 取消
fleet-archived-archive-server = 归档服务器

## fleet-certificates
fleet-certificates-certificates = 证书
fleet-certificates-served-expiring-within-days-not = 共托管 { $total } 张 · { $soon } 张将在 { $cert_warn_days } 天内到期 · { $broken } { $broken ->
       *[other] 台服务器
    }未自动续签
fleet-certificates-read-again = 重新读取
fleet-certificates-reading = 正在读取 { $count }…
fleet-certificates-renew-runs-certbots-dry-run = “续签”会先执行 certbot 试运行，再执行正式续签，接着检查并重载 nginx 或 Apache（绝不加载错误配置），最后重新读取证书以确认新的有效期。certbot 仅在到期前 30 天内续签；Let's Encrypt 对证书签发频率有限制。
fleet-certificates-no-renewal-tool = 无续签工具
fleet-certificates-couldnt-read = 无法读取：{ $e }
fleet-certificates-reading-2 = 读取中…
fleet-certificates-renews-on-its-own = 自动续签
fleet-certificates-no-certificates-found-lets-encrypts = 未找到证书（已检查 Let's Encrypt live 目录、nginx 与 Apache 配置）。
fleet-certificates-no-name = （无名称）
fleet-certificates-expired-days-ago = 已过期 { $days } 天
fleet-certificates-days-left = 剩余 { $days } 天
fleet-certificates-renew = 续签
fleet-certificates-not-certbot-acme-sh = 非 certbot/acme.sh
fleet-certificates-nothing-read-yet-read-again = 尚未读取：点击“重新读取”以扫描每台可达服务器。

## fleet-checks
fleet-checks-checks-from-outside = 外部检查
fleet-checks-checks-failing = { $count } 项检查 · { $failing } 项失败
fleet-checks-run-from-this-machine-only = 仅在 Crow 打开时从本机运行
fleet-checks-http-s = HTTP(S)
fleet-checks-tcp-port = TCP 端口
fleet-checks-dns-name = DNS 域名
fleet-checks-every = 间隔
fleet-checks-1-min = 1 分钟
fleet-checks-5-min = 5 分钟
fleet-checks-attach-to = 关联到
fleet-checks-no-server = 不关联服务器
fleet-checks-add-check = 添加检查
fleet-checks-an-attached-checks-alerts-land = 已关联检查的告警会归属到对应服务器（其详情页、拓扑图、邮件）。连续两次失败后触发告警，首次成功即解除告警。
fleet-checks-on = {" "}· 位于 { $s }
fleet-checks-cert-days = {" "}· 证书剩余 { $d } 天
fleet-checks-checking = 检查中…
fleet-checks-not-checked-yet = 尚未检查
fleet-checks-alerts-on = 告警已开
fleet-checks-alerts-off = 告警已关
fleet-checks-no-checks-yet-add-a = 暂无检查：请在上方添加网站、端口或 DNS 域名。
fleet-checks-every-s = { $target } · 每 { $every_secs } 秒{ $server }

## fleet-drift
fleet-drift-not-yet = 尚未检查
fleet-drift-just-now = 刚刚
fleet-drift-min-ago = { $s } 分钟前
fleet-drift-h-ago = { $s } 小时前
fleet-drift-search-every-servers-configs = 搜索所有服务器的配置
fleet-drift-from-what-crow-has-read = 仅搜索 Crow 已读取的内容；不会连接任何服务器
fleet-drift-nothing-found-crow-searches-the = 未找到匹配项。Crow 仅搜索其已读取的文件：请打开服务器的“配置”界面以读取其文件。
fleet-drift-first-matches = 前 { $n } 处匹配
fleet-drift-text = { $n } { $n ->
       *[other] 处匹配
    }
fleet-drift-the-file = 该文件
fleet-drift-drift-from-baselines = 基线配置漂移
fleet-drift-drifted-files-re-read-every = { $drifted } 项配置漂移 · Crow 运行期间每 15 分钟重新读取文件 · 上次检查：{ $ago }
fleet-drift-check-now = 立即检查
fleet-drift-reading = 正在读取 { $count }…
fleet-drift-no-baselines-pinned-yet-pin = 尚未固定任何基线。请在服务器的“配置”界面固定一个基线（文件历史 → 固定为基线）；随后该分组或整个服务器群中的每台服务器都会与之比对。
fleet-drift-drifted = { $n_drift } 项配置漂移
fleet-drift-all-match = 全部匹配
fleet-drift-bring-all-back = 全部恢复 ({ $n_drift })
fleet-drift-matches-comments-spacing-differ = 匹配（仅注释或空白符不同）
fleet-drift-text-2 = { $count } { $count ->
       *[other] 处差异
    }：{ $cloned }
fleet-drift-vs-baseline = 对比 { $scope } 基线
fleet-drift-what-changed = 变更内容
fleet-drift-baseline-vs-server = { $name } · { $path } · 基线 (−) 对比服务器 (+)
fleet-drift-crow-kept-only-hashes-of = Crow 仅保留了其中一份文件的哈希值：文件内容由保险库密钥加密封存，读取时尚未配置密钥（或当前保险库已锁定）。Crow 能判断两者存在差异，但无法展示具体差异，也无法推送基线或固定此副本。请先配置保险库（设置 → 保险库与安全），再点击“立即检查”。
fleet-drift-bring-back-writes-the-baseline = “恢复”会将基线覆盖写入此服务器的副本（经校验器检查并保留历史记录）。“接受”会将此副本设为新的基线：其作用域内的其他所有服务器随后都会与之比对。

## fleet-dr
fleet-dr-plans = 灾备计划
fleet-dr-new = + 新建
fleet-dr-no-plans-yet-a-plan = 暂无灾备计划。计划用于定义服务器上的关键资产、备份位置、恢复时限以及重建步骤。
fleet-dr-drill-min = {" "}· 演练 { $minutes } 分钟{ $d }
fleet-dr-name = 名称
fleet-dr-rto-min = RTO（分钟）
fleet-dr-rpo-min = RPO（分钟）
fleet-dr-for = 适用范围
fleet-dr-group = 分组 { $g }
fleet-dr-what-matters = 关键资产
fleet-dr-backups-path-or-glob-timer = 备份（路径或通配符 | 定时器）
fleet-dr-runbook-markdown-with-commands = 操作手册（Markdown，含命令）
fleet-dr-save = 保存
fleet-dr-checking = 检查中…
fleet-dr-check-against-the-servers = 核对服务器状态
fleet-dr-export-md = 导出 (.md)
fleet-dr-delete-plan = 删除计划
fleet-dr-drills = 演练
fleet-dr-rebuild-it-for-real-somewhere = 按照操作手册在无害环境（如 Multipass 虚拟机或临时测试服务器）中进行真实重建；Crow 会记录耗时并与 RTO 对比。
fleet-dr-running-for-min = 已进行 { $chrono } 分钟
fleet-dr-finish-drill = 结束演练
fleet-dr-start-a-drill = 开始演练
fleet-dr-met-the-rto = 达成 RTO
fleet-dr-missed-the-rto = 未达成 RTO
fleet-dr-min = { $when } · { $minutes } 分钟 · { $d }{ $d2 }

## fleet-group-modal
fleet-group-modal-server = 服务器
fleet-group-modal-group = 分组 · { $server_name }
fleet-group-modal-move-this-server-to-a = 将此服务器移至分组：
fleet-group-modal-no-group = 无分组

## fleet-hardening
fleet-hardening-not-yet = 尚未检查
fleet-hardening-min-ago = { $chrono } 分钟前
fleet-hardening-posture = 安全态势
fleet-hardening-open-critical-accepted = { $open } 项未处理（{ $crit } 项严重）· { $accepted } 项已接受
fleet-hardening-read-as-root-where-crow = 读取于 { $checked }，Crow 在可用时以 root 身份读取（sshd -T、防火墙状态、ss）
fleet-hardening-reading = 读取中…
fleet-hardening-check-now = 立即检查
fleet-hardening-export-report-md = 导出报告 (.md)
fleet-hardening-reason-to-accept = 接受原因
fleet-hardening-fix-everywhere = 全局修复：
fleet-hardening-every-fix-first-proves-a = 每次修复都会先验证新的密钥登录可用，然后仅修改一项配置、确认其生效（sshd -t、sshd -T、防火墙状态），并再次验证新的登录依然可用。任何失败操作都会自动撤销。在以 root 身份登录的服务器上，Crow 绝不会设置 PermitRootLogin no，且防火墙始终会放行 SSH 端口。
fleet-hardening-crow-logs-in-as = Crow 以 { $user } 登录
fleet-hardening-not-read-unreachable-or-not = 未读取（不可达或尚未检查）
fleet-hardening-nothing-found = 未发现问题
fleet-hardening-text = { $count } { $count ->
       *[other] 项发现
    }
fleet-hardening-accepted-by = 已由 { $by } 接受：{ $reason }
fleet-hardening-fix = 修复：{ $f }

## fleet-import
fleet-import-import-from-providers = 从云服务商导入
fleet-import-asking-account-s = 正在查询 { $loading } 个账号…
fleet-import-instance-s-not-in-the = { $count } 个实例 · { $importable } 个不在服务器群中
fleet-import-instances-already-in-the-fleet = 已在服务器群中的实例会按 IP 匹配并关联，从而从云服务商同步区域信息。点击“导入”将打开预填好的“添加服务器”窗口，并照常检查主机密钥与登录状态。
fleet-import-linked-enrolled-server-s-to = 已将 { $linked } 台已纳管服务器关联到对应实例。
fleet-import-no-address = 无地址
fleet-import-in-fleet-as = 已在服务器群中：{ $server }
fleet-import-import = 导入 →

## fleet-provision
fleet-provision-modal-title = 创建云实例
fleet-provision-loading-catalog = 正在加载云服务商目录…
fleet-provision-region = 区域
fleet-provision-plan = 套餐 / 规格
fleet-provision-image = 操作系统镜像
fleet-provision-launching = 正在启动实例…
fleet-provision-launch-instance = 启动实例 →
fleet-provision-provider-account = 云服务商账号
fleet-provision-instance-label = 实例标签
fleet-provision-tags = 标签（逗号分隔）
fleet-provision-vault-ssh-key = Crow 保险库 SSH 密钥
fleet-provision-vault-ssh-key-help = 此公钥将导入云服务商，并在实例创建时自动授权。
fleet-provision-no-providers-configured = 尚未配置支持实例创建的云服务商账号。请先设置 AWS、Linode 或 UpCloud 账号。
fleet-provision-label-placeholder = 例如 web-prod-01
fleet-provision-tags-placeholder = 例如 prod, web, primary
fleet-provision-label-required = 实例标签不能为空。
fleet-provision-ssh-key-required = 请选择一个 Crow 保险库 SSH 密钥以授权给新实例。
fleet-provision-select-provider-account = 请选择一个用于启动实例的云服务商账号。
fleet-provision-ssh-vault-seeded = 已注入 SSH 保险库密钥

## fleet-incidents
fleet-incidents-from-an-alert-last-7 = 从告警开始（近 7 天）
fleet-incidents-no-alerts-in-the-last = 近 7 天无告警。
fleet-incidents-resolved = {" "}· 已解决
fleet-incidents-or-a-window-on-a = 或选择服务器的时间窗口
fleet-incidents-pick-an-alert-or-a = 选择一条告警或一个时间窗口：时间线会将该时间段前后的告警、Crow 自身的变更、失败的检查以及错误日志（err 及以上级别）合并展示。
fleet-incidents-reading-logs = {" "}· 正在读取日志…
fleet-incidents-summarizing = 正在生成摘要…
fleet-incidents-summarize-clanker = 生成摘要（Clanker）
fleet-incidents-export-md = 导出 (.md)
fleet-incidents-via-a-likely-sequence-an = 来源：{ $via } · 推测的事件序列，由 AI 解读生成：请结合时间线核实
fleet-incidents-nothing-in-this-window = 此时间窗口内无记录。
fleet-incidents-events = { $when } → { $when2 } · { $count } 条事件{ $st }

## fleet-lab-modal
fleet-lab-modal-local-vms-containers = 本地虚拟机与容器
fleet-lab-modal-multipass-vms-and-lab-containers = 本机上的 Multipass 虚拟机和实验容器，已纳管至 Crow
fleet-lab-modal-multipass-vms = Multipass 虚拟机
fleet-lab-modal-ubuntu-vms-on-this-machine = 本机上的 Ubuntu 虚拟机：启动、导入并控制电源
fleet-lab-modal-local-lab-containers = 本地实验容器
fleet-lab-modal-lab-containers-on-this-machine = 本机上的实验容器，作为测试节点纳管至 Crow
fleet-lab-modal-checking = 检查中…
fleet-lab-modal-not-installed = 未安装
fleet-lab-modal-discovered-local-test-nodes = 已发现的本地测试节点
fleet-lab-modal-detected = 已检测到 { $count } 个
fleet-lab-modal-refresh = 刷新 🔄
fleet-lab-modal-no-local-test-nodes-found = 未找到本地测试节点
fleet-lab-modal-use-the-form-below-to = 使用下方表单快速启动全新的 Ubuntu 或 Debian 测试节点
fleet-lab-modal-close = 关闭
fleet-lab-modal-endpoint = { $distro_display } · 端点：{ $endpoint_display }
fleet-lab-modal-stop = ■ 停止
fleet-lab-modal-start = ▶ 启动
fleet-lab-modal-enrolled = ✓ 已纳管
fleet-lab-modal-enroll-in-crow = + 纳管到 Crow
fleet-lab-modal-checking-2 = 检查中…
fleet-lab-modal-not-installed-2 = 未安装
fleet-lab-modal-daemon-not-running = 守护进程未运行
fleet-lab-modal-needs-a-fix = { $daemon } · 需要修复
fleet-lab-modal-ready = 就绪 · { $daemon }
fleet-lab-modal-ubuntu-vms-on-this-machine-2 = 本机上的 Ubuntu 虚拟机。Crow 使用自有密钥启动它们，通过 Multipass 固定其主机密钥，并将其作为 SSH 服务器添加到服务器群中。
fleet-lab-modal-no-vms-yet-launch-one = 暂无虚拟机：请在下方启动一台。
fleet-lab-modal-copy = 复制
fleet-lab-modal-command-copied = 命令已复制
fleet-lab-modal-in-fleet = 已在服务器群中
fleet-lab-modal-import-to-crow = 导入到 Crow
fleet-lab-modal-no-address = 无地址
fleet-lab-modal-its-fleet-entry-goes-to = {" "}其在服务器群中的条目将移至归档。
fleet-lab-modal-delete-for-good = 永久删除
fleet-lab-modal-cancel = 取消
fleet-lab-modal-launch-a-vm = 启动虚拟机
fleet-lab-modal-cpu = CPU
fleet-lab-modal-memory = 内存
fleet-lab-modal-gb = { $m } GB
fleet-lab-modal-disk = 磁盘
fleet-lab-modal-gb-2 = { $d } GB
fleet-lab-modal-newest-lts = 最新 LTS
fleet-lab-modal-launch-add-to-fleet = 启动并添加到服务器群
fleet-lab-modal-delete-and-its-disk-for = 确定要永久删除 { $name } 及其磁盘吗？{ $in_fleet }

## fleet-lab-state
fleet-lab-state-starting = 正在启动 { $name }…
fleet-lab-state-stopping = 正在停止 { $name }…
fleet-lab-state-restarting = 正在重启 { $name }…
fleet-lab-state-suspending = 正在挂起 { $name }…
fleet-lab-state-deleting-and-its-disk = 正在删除 { $name } 及其磁盘…

## fleet-logsearch
fleet-logsearch-search = 搜索
fleet-logsearch-priority = 优先级
fleet-logsearch-when = 时间范围
fleet-logsearch-at-most = 最多返回
fleet-logsearch-where = 搜索范围
fleet-logsearch-every-server = 所有服务器
fleet-logsearch-group = 分组 { $g }
fleet-logsearch-search-2 = 搜索 ⏎
fleet-logsearch-searching = 正在搜索 { $count }…
fleet-logsearch-save-as = 保存为
fleet-logsearch-save = 保存
fleet-logsearch-saved = 已保存
fleet-logsearch-alert = 告警 { $level }
fleet-logsearch-alert-off = 关闭告警
fleet-logsearch-in = {" "}位于 { $unit }
fleet-logsearch-prio = {" "}· 优先级 ≤{ $p }
fleet-logsearch-group-2 = 分组 { $group }
fleet-logsearch-an-alerting-search-runs-every = Crow 运行期间，告警搜索每 10 分钟在其目标服务器上检索最近 15 分钟的日志；不再匹配时告警自动解除（启用 Email 插件后将发送邮件通知）。
fleet-logsearch-lines = { $count } 行
fleet-logsearch-limit = {" "}(已达上限)
fleet-logsearch-summarizing = 正在总结…
fleet-logsearch-summarize-clanker = 总结 (Clanker)
fleet-logsearch-via-only-the-matching-lines = 经由 { $via } · 仅发送了匹配行 · AI 解读仅供参考，请自行核实

## fleet-overview
fleet-overview-none-enrolled = 尚未纳管
fleet-overview-1-group = 1 个分组
fleet-overview-groups = { $n } 个分组
fleet-overview-1-region = 1 个区域 · { $group_note }
fleet-overview-regions = { $n } 个区域 · { $group_note }
fleet-overview-avg-1m-load-vcpu = 1 分钟平均负载 · { $total_vcpu } vCPU
fleet-overview-no-metrics-yet = 暂无指标数据
fleet-overview-not-read-yet = 尚未读取
fleet-overview-past-the-rotation-policy = { $overdue } 已超出轮换策略周期 · { $note }
fleet-overview-not-read-yet-2 = { $note } · { $unknown } 尚未读取
fleet-overview-not-computed-yet = 尚未计算
fleet-overview-no-baselines-pinned = 未固定基线
fleet-overview-match-baselines-as-last-read = { $count } { $count ->
       *[other] 个文件
    }符合基线 · 以上次读取为准
fleet-overview-on-as-last-read = 位于 { $count } { $count ->
       *[other] 台服务器
    } · 以上次读取为准
fleet-overview-servers = 服务器
fleet-overview-open-alerts = 活动告警
fleet-overview-crit-warn = { $crit } 严重 · { $warn } 警告
fleet-overview-config-drift = 配置漂移
fleet-overview-fleet-load = 服务器群负载
fleet-overview-oldest-host-key = 最旧主机密钥
fleet-overview-connected = 已连接
fleet-overview-reachable-over-their-transport = 通过其传输通道可达
fleet-overview-launch-vm = + 启动虚拟机
fleet-overview-local-lab = 本地实验环境
fleet-overview-ok = 正常
fleet-overview-checking = 检查中
fleet-overview-via = { $host } 经由 { $name }
fleet-overview-no-servers-enrolled = 尚未纳管任何服务器
fleet-overview-all-reachable = 全部 { $connected_count } 台可达
fleet-overview-checking-2 = 正在检查 { $n } { $n ->
       *[other] 台服务器
    }
fleet-overview-acknowledged = { $message } · 已确认
fleet-overview-crow-wasnt-running-from-to = Crow 在 { $fmt } 至 { $fmt2 } 期间未运行：该时段无监控数据。
fleet-overview-all = 全部
fleet-overview-production = 生产
fleet-overview-staging = 预发布
fleet-overview-dev-lab = 开发 / 实验
fleet-overview-by-region = 按区域 ({ $regions })
fleet-overview-by-region-2 = 按区域
fleet-overview-by-group = 按分组 ({ $groups_count })
fleet-overview-by-group-2 = 按分组
fleet-overview-hosts-sort-health-click-to = { $server_count } 台主机 · 按健康度排序 ↓ · 点击打开
fleet-overview-of-hosts-click-to-open = 显示 { $visible_count } / { $server_count } 台主机 · 点击打开
fleet-overview-unknown = 未知
fleet-overview-detecting = 检测中…
fleet-overview-detect-regions = 检测区域 ↻
fleet-overview-group = 分组：
fleet-overview-all-2 = 全部 ({ $total_count })
fleet-overview-no-group = 未分组
fleet-overview-create = 创建
fleet-overview-cancel = 取消
fleet-overview-new-group = + 新建分组
fleet-overview-host = 主机
fleet-overview-col-status = 状态
fleet-overview-col-group = 分组
fleet-overview-address = 地址
fleet-overview-os = 系统
fleet-overview-role = 角色
fleet-overview-env = 环境
fleet-overview-cpu = CPU
fleet-overview-mem = 内存
fleet-overview-disk = 磁盘
fleet-overview-uptime = 运行时长
fleet-overview-alerts = 告警
fleet-overview-no-servers-enrolled-2 = 尚未纳管任何服务器
fleet-overview-connect-remote-linux-servers-via = 通过 SSH 连接远程 Linux 服务器，或启动本地隔离实验节点。
fleet-overview-add-remote-server-ssh = + 添加远程服务器 (SSH)
fleet-overview-fleet-alerts = 服务器群告警
fleet-overview-open = { $count } 条活动
fleet-overview-expand-panel = 展开 ↑
fleet-overview-ack-all = 全部确认
fleet-overview-activity = 动态
fleet-overview-audit-log-all-hosts = 审计日志 · 全部主机 →
fleet-overview-no-recent-fleet-activity-recorded = 暂无近期服务器群动态记录
fleet-overview-dismiss = 忽略
fleet-overview-rolling-reboot = 滚动重启
fleet-overview-push-baseline-to-all = 向全部推送基线
fleet-overview-revoke-sessions = 吊销会话
fleet-overview-rotate-host-keys = 轮换主机密钥
fleet-overview-fleet-wide = 全群操作
fleet-overview-one-host-at-a-time = 逐台主机执行 · 首次失败即停止
fleet-overview-rolling-reboot-2 = 滚动重启
fleet-overview-reboots-every-reachable-server-in = 依次重启每台可达服务器，待上一台重启恢复后再重启下一台。
fleet-overview-push-baseline = 推送基线
fleet-overview-pushes-each-config-baseline-to = 将各项配置基线推送至每台出现配置漂移的服务器。
fleet-overview-rotate-all-host-keys = 轮换所有主机密钥
fleet-overview-new-ssh-host-keys-on = 在每台服务器上生成新的 SSH 主机密钥，重新固定到 known_hosts 并通过重新登录验证；任一步骤失败即撤销。其他机器将检测到主机密钥变更。
fleet-overview-revoke-all-sessions = 吊销所有会话
fleet-overview-ends-every-ssh-login-on = 终止每台服务器上除 Crow 自身以外的所有 SSH 登录会话。控制台登录和密钥不受影响：持有有效密钥的用户仍可重新登录。

## fleet-patching
fleet-patching-just-now = 刚刚
fleet-patching-min-ago = { $s } 分钟前
fleet-patching-h-ago = { $s } 小时前
fleet-patching-d-ago = { $s } 天前
fleet-patching-of-behind-on-security-updates = { $behind } / { $count } 台落后于安全更新 · { $reboots } 台待重启
fleet-patching-every-server = 所有服务器
fleet-patching-group = 分组 { $g }
fleet-patching-then-reboot-servers-that-need = 然后重启需要重启的服务器（先重启跳板机后的服务器，再重启跳板机），并等待服务恢复
fleet-patching-each-run-lists-the-exact = 每次运行都会列出每台服务器对应的确切软件包，并在执行前要求输入确认词。逐台服务器执行，首次失败即停止。仅升级列出的软件包（apt --only-upgrade、dnf upgrade、apk add --upgrade）。处于所属分组维护窗口之外的服务器、无法访问的服务器以及 Crow 运行所在主机将被跳过，并说明原因。
fleet-patching-whos-behind = 待更新列表
fleet-patching-read-every-6-h-while = 读取于 { $ago } · Crow 运行期间每 6 小时检查一次
fleet-patching-reading = 正在读取 { $count }…
fleet-patching-refresh = 刷新
fleet-patching-server = 服务器
fleet-patching-group-2 = 分组
fleet-patching-via = 经由
fleet-patching-security = 安全更新
fleet-patching-all = 全部
fleet-patching-kernel = 内核
fleet-patching-read = 读取时间
fleet-patching-reading-2 = 读取中…
fleet-patching-not-read-yet = 尚未读取
fleet-patching-couldnt-read = 无法读取：{ $error }
fleet-patching-needed = 需要重启
fleet-patching-maintenance-windows = 维护窗口
fleet-patching-per-group-local-time-a = 按分组设置，使用本地时间 · 批量操作会跳过窗口外的服务器 · 留空表示任意时间
fleet-patching-no-groups-yet-windows-are = 暂无分组：维护窗口按分组设置（服务器群 → 按分组）。
fleet-patching-open-now = 当前开放
fleet-patching-closed-now = 当前关闭
fleet-patching-any-time = 任意时间
fleet-patching-examples-sun-02-05-mon = 示例：Sun 02-05 · Mon-Fri 22-06（跨午夜时段归属起始日）· Sat,Sun 01-04 · daily 03-05。按 Enter 保存。

## fleet-people
fleet-people-people = 人员
fleet-people-accounts-keys-servers-read = { $count } 个账号 · { $key_rows_count } 个密钥 · 已读取 { $scans_count } 台服务器
fleet-people-read-again = 重新读取
fleet-people-reading = 正在读取 { $count }…
fleet-people-couldnt-read = 无法读取：{ $failed }
fleet-people-who-can-log-in-where = 账号登录权限分布
fleet-people-text = { $count } { $count ->
       *[other] 台服务器
    }
fleet-people-offboard-everywhere-their-keys-are = 全网离职处理：先吊销其密钥，再锁定并过期该账号（可恢复）或删除该账号（保留主目录）。Crow 使用此账号登录的服务器将被跳过。
fleet-people-find-a-key-everywhere = 全局查找密钥
fleet-people-every-key-in-any-authorized = 所有 authorized_keys 中的密钥；若属于 Crow 管理的密钥则会标出名称
fleet-people-crow = {" "}(Crow)
fleet-people-skips-crows-own-logins = （跳过 Crow 自身的登录账号）
fleet-people-an-account-with-their-key = 在指定分组的服务器上配置含该密钥的账号（不存在时自动创建）
fleet-people-every-server = 所有服务器
fleet-people-group = 分组 { $g }
fleet-people-with-sudo = 授予 sudo 权限

## fleet-rollouts
fleet-rollouts-one-change-across-many-servers = 在多台服务器上执行同一变更：先在金丝雀节点执行（运行将暂停以便检查），再按批次并行推送至其余服务器。首次失败即停止全部任务，并展示该服务器的输出。
fleet-rollouts-what = 变更内容
fleet-rollouts-a-command = 执行命令
fleet-rollouts-a-config-file = 配置文件
fleet-rollouts-path-enter-reads-every-servers = 路径（按 Enter 读取每台服务器上的副本）
fleet-rollouts-read = 读取
fleet-rollouts-from-a-baseline = 从基线载入：
fleet-rollouts-new-content = 新内容
fleet-rollouts-each-server-checks-it-with = 每台服务器会先用对应格式的校验器进行检查（sshd -t、nginx -t、visudo、fstab…）；未通过校验的内容不会被写入。每次写入都会保留在该服务器的配置历史中。
fleet-rollouts-where = 目标范围
fleet-rollouts-every-server = 所有服务器
fleet-rollouts-group = 分组 { $g }
fleet-rollouts-left-out-unreachable-or-the = {" "}· 已跳过 { $count } 台（无法访问，或为 Crow 运行所在主机）
fleet-rollouts-canary-runs-first-alone = 金丝雀节点 · 率先单独运行
fleet-rollouts-no-canary = 无金丝雀节点
fleet-rollouts-then-at-a-time = 随后每批并发数
fleet-rollouts-preview-the-run = 预览运行计划 →
fleet-rollouts-a-command-has-no-preview = 命令模式不支持预览：请先在金丝雀节点上验证。
fleet-rollouts-what-changes-per-server = 各服务器变更明细
fleet-rollouts-type-the-path-and-press = 输入路径并按 Enter 以读取每台服务器上的文件副本。
fleet-rollouts-new-file = 新文件
fleet-rollouts-reading = 读取中…
fleet-rollouts-identical-this-server-is-left = 内容一致：将跳过此服务器。
fleet-rollouts-no-such-file-there-yet = 目标服务器上尚无此文件：将会新建。
fleet-rollouts-couldnt-read-it = 无法读取：{ $e }
fleet-rollouts-reading-2 = 读取中…
fleet-rollouts-start-from-this-servers-copy = 以此服务器的副本为起点
fleet-rollouts-text = { $count } { $count ->
       *[other] 台服务器
    }{ $left_out }

## fleet-run-panel
fleet-run-panel-nothing-to-run = 无需执行任何操作。
fleet-run-panel-pausing-after-the-canary = ，并在金丝雀节点完成后暂停
fleet-run-panel-one-host-at-a-time = { $count } { $count ->
       *[other] 个步骤
    }，逐台主机执行；首次失败即停止运行。
fleet-run-panel-the-canary-is-done-check = 金丝雀节点已完成。请检查结果，然后选择“继续执行其余节点”或“在此停止”。
fleet-run-panel-stopping-after-the-current-host = 将在当前主机完成后停止…
fleet-run-panel-running = 运行中…
fleet-run-panel-run-in-background = 后台运行
fleet-run-panel-not-run = 未运行
fleet-run-panel-left-out = 已跳过 · { $why }
fleet-run-panel-type-to-start = 输入 { $keyword } 以开始
fleet-run-panel-continue-with-the-rest = 继续执行其余节点
fleet-run-panel-stop-here = 在此停止
fleet-run-panel-stop-after-this-host = 完成此主机后停止
fleet-run-panel-close = 关闭
fleet-run-panel-cancel = 取消
fleet-run-panel-in-the-first-failure-stops = { $count } { $count ->
       *[other] 个步骤
    }，分 { $groups_count } { $groups_count ->
       *[other] 个阶段
    }{ $run }；首次失败即停止运行。

## fleet-run
fleet-run-done = 已完成 { $count } 项
fleet-run-already-fine = { $skipped } 项已就绪
fleet-run-stopped-at = 已停止于 { $failed }
fleet-run-stopped-on-request = 已按请求停止
fleet-run-not-run = { $not_run } 项未运行

## fleet-setup
fleet-setup-default-unassigned = 默认 / 未分配
fleet-setup-enrolled-servers = 已纳管服务器：
fleet-setup-fleet-groups = 服务器群分组：
fleet-setup-unique-tags = 唯一标签：
fleet-setup-host-keys-pinned = 已固定主机密钥：
fleet-setup-none-enrolled = 尚未纳管
fleet-setup-fleet-topology-group-assignments = 分组分配
fleet-setup-manage-new-group = + 管理 / 新建分组
fleet-setup-no-servers-currently-enrolled-in = 服务器群中当前未纳管任何服务器。
fleet-setup-text = { $member_count } { $member_count ->
       *[other] 台服务器
    }
fleet-setup-change-group = 更改分组 ▾
fleet-setup-host-keys = 主机密钥
fleet-setup-crow-pins-each-servers-host = Crow 会在纳管时固定每台服务器的主机密钥指纹，并在指纹变更时拒绝连接。密钥时长读取自各服务器上的密钥文件日期；目前尚未配置轮换策略。
fleet-setup-fingerprint-pinned = 已固定指纹
fleet-setup-not-pinned = 未固定
fleet-setup-keys-under-a-year-old = 密钥使用不足 1 年
fleet-setup-keys-1-2-years-old = 密钥使用 1–2 年
fleet-setup-keys-over-2-years-old = 密钥使用超过 2 年
fleet-setup-key-age-not-read-yet = 尚未读取密钥时长
fleet-setup-fleet-tag-taxonomy = 服务器群标签分类
fleet-setup-no-custom-tags-defined-assign = 尚未定义自定义标签。请在纳管节点时或在服务器配置中分配标签，以便分类管理基础设施。
fleet-setup-agentless-execution-guarantee = 无代理执行保障
fleet-setup-crow-talks-plain-ssh-and = Crow 仅通过标准 SSH 通信，不会在您的服务器上安装任何程序。全群批量操作尚未构建完成；就绪后将逐台主机执行并在首次失败时停止。
fleet-setup-text-2 = { $count } { $count ->
       *[other] 台服务器
    }
fleet-setup-groups-policies = 分组与策略
fleet-setup-patching = 补丁更新
fleet-setup-rollouts = 批量发布
fleet-setup-drift-search = 配置漂移与搜索
fleet-setup-hardening = 安全加固
fleet-setup-certificates = 证书
fleet-setup-people = 人员与密钥
fleet-setup-log-search = 日志搜索
fleet-setup-checks = 健康检查
fleet-setup-incidents = 故障事件
fleet-setup-dr-plans = 灾备计划
fleet-setup-team = 团队
fleet-setup-audit-log = 审计日志
fleet-setup-fleet-map = 服务器群拓扑图
fleet-setup-nav-change = 变更
fleet-setup-nav-security = 安全
fleet-setup-nav-watch = 监控
fleet-setup-nav-organisation = 组织
fleet-setup-nav-plugins = 插件
fleet-setup-fleet-configuration = 服务器群配置
fleet-setup-fleet-configuration-about = 调整服务器群的运行方式以及对服务器执行的操作
fleet-setup-topology-dr = 拓扑与灾备
fleet-setup-topology-dr-about = 服务器群当前架构，以及灾难发生后的恢复方案
titlebar-topology-dr = 拓扑与灾备
titlebar-fleet-configuration = 服务器群配置
app-palette-dr-plans = 灾备计划

## fleet-state
fleet-state-no-data = 无数据
fleet-state-connected-but-the-metrics-probe = 已连接，但指标探测失败
fleet-state-stopped = 已停止
fleet-state-lab-container-isnt-answering = 实验容器无响应
fleet-state-the-metrics-probe-failed-on = 此主机上的指标探测失败

## fleet-team
fleet-team-team = 团队
fleet-team-team-mode-on = { $count } { $count ->
       *[other] 名成员
    } · 团队模式已开启
fleet-team-off-crow-is-single-user = 已关闭：Crow 当前为单用户模式
fleet-team-sign-out-switch = 退出登录 / 切换账号
fleet-team-who-uses-this-crow-with = 配置谁使用此 Crow、拥有何种角色以及可管理哪些服务器。每位成员使用各自的密码短语登录；所有变更服务器的操作（服务控制、配置写入、用户与防火墙、全群运行）均强制校验角色权限，且每条变更记录均会附带操作人姓名。成员数据保存在本机保险库中：跨机器共享成员需要 Crow 账号（后续支持）。
fleet-team-you = {" "}(你)
fleet-team-fleet-runs-need-a-second = 全群运行需第二名成员审批（执行时输入其密码短语）
fleet-team-add-a-member = 添加成员
fleet-team-start-a-team-the-first = 创建团队：首位成员为管理员（你）
fleet-team-role = 角色
fleet-team-custom = 自定义
fleet-team-can = 权限
fleet-team-on = 作用范围
fleet-team-group = 分组 { $g }
fleet-team-env = 环境 { $e }
fleet-team-none-picked-the-whole-fleet = （未选择表示整个服务器群；环境优先级高于分组）
fleet-team-add-member = 添加成员
fleet-team-start-the-team = 创建团队
fleet-team-whos-at-the-keyboard = 当前操作人是谁？
fleet-team-this-crow-has-a-team = 此 Crow 已启用团队模式：请登录以应用您的角色权限，并在变更记录中署名。
fleet-team-sign-in = 登录

## history
history-at = 于 { $fmt }
history-cpu = CPU
history-memory = 内存
history-load-1m = 负载 (1m)
history-history = 历史记录
history-one-sample-a-minute-while = Crow 打开期间每分钟采样一次 · { $readout }
history-now = { $chrono } → 现在
history-crow-wasnt-running-nothing-watched = Crow 未运行：无监控数据
history-server-unreachable = 服务器不可达
history-alert-open-warn = 活动告警（警告）
history-alert-open-crit = 活动告警（严重）

## lock
lock-crow-vault-locked = Crow 保险库已锁定
lock-password-2fa = 密码 + 2FA
lock-store-config-crow-crow-db = 存储位置：~/.config/crow/crow.db
lock-2fa-mandatory = 2FA：强制启用
lock-master-password = 主密码
lock-hide = 隐藏
lock-show = 显示
lock-2fa-totp-code = 2FA TOTP 验证码
lock-6-digits = 6 位数字
lock-tab-to-switch-to-unlock = 按 Tab 切换 · 按 ↵ 解锁
lock-unlock-vault = 解锁保险库

## lock-setup
lock-setup-security-notice-enabling-password-logon = 安全提示 · 启用密码登录
lock-setup-mandatory-2fa = 强制 2FA
lock-setup-you-are-about-to-activate = 您即将为 Crow 启用本地加密保险库保护。继续前请仔细阅读以下重要安全规则：
lock-setup-1-password-means-password-and = 1. 密码登录即密码加 2FA
lock-setup-there-is-no-password-only = 不支持仅密码登录。Crow 每次解锁都需要双重认证（RFC 6238 TOTP）。您将在下一步绑定身份验证器应用（1Password、Google Authenticator、YubiKey）。
lock-setup-2-what-the-password-protects = 2. 密码保护的范围
lock-setup-crow-encrypts-its-secrets-provider = Crow 使用 ChaCha20-Poly1305 加密其机密信息（云服务商令牌、AI API 密钥）。启用密码后，加密密钥由主密码锁定（Argon2id、64MB、3 次迭代）而非操作系统密钥环，永不以明文写入磁盘，并在锁定时从 RAM 中清除。~/.config/crow/crow.db 的其余部分（服务器列表、设置、变更历史）不加密。您的 SSH 密钥仍保留在 ~/.ssh 中。
lock-setup-3-no-cloud-backup-or = 3. 无云备份或密码重置
lock-setup-this-is-a-local-only = 这是纯本地、零遥测的单机系统。如果丢失主密码或 2FA 身份验证器，Crow 中保存的机密信息（云服务商令牌、AI 密钥）将无法恢复，必须重新录入。您的服务器列表和设置仍可正常读取。
lock-setup-cancel = 取消
lock-setup-i-understand-setup-password-2fa = 我已了解 · 设置密码与 2FA →
lock-setup-configure-password-mandatory-2fa = 配置密码与强制 2FA
lock-setup-step-2-of-2 = 第 2 步，共 2 步
lock-setup-master-password = 主密码
lock-setup-hide-password = 隐藏密码
lock-setup-show-password = 显示密码
lock-setup-confirm-master-password = 确认主密码
lock-setup-mandatory-two-factor-authentication-totp = 强制双重认证 (TOTP)
lock-setup-required = 必填
lock-setup-scan-the-code-with-your = 使用身份验证器应用（1Password、Google Authenticator、Aegis…）扫描二维码，或手动输入此密钥：
lock-setup-copied = ✓ 已复制
lock-setup-copy-key = 复制密钥
lock-setup-enter-6-digit-code-to = 输入 6 位验证码以确认绑定：
lock-setup-back = ← 返回
lock-setup-activate-password-2fa = 启用密码与 2FA

## logs
logs-systemd-journal-logs = SYSTEMD JOURNAL 日志
logs-entries = { $filtered_count }/{ $total_count } 条记录
logs-volatile-lost-on-reboot = ⚠ 易失存储 — 重启后丢失
logs-no-age-limit = 无时长限制
logs-no-size-cap = 无容量上限
logs-persistent = { $days } · { $size } 持久存储
logs-boundaries = ⚙ 边界设置：{ $bound_text }
logs-live-tail-on = 实时跟踪已开启
logs-paused = 已暂停
logs-export = 导出 ⧉
logs-show-all = 显示全部
logs-clear = 清空
logs-range = 范围
logs-boot = 启动批次
logs-dedupe-repeats = 合并重复项
logs-quick = 快捷筛选
logs-load-older = ↑ 加载更早的 { $limit } 条
logs-all = 全部
logs-err = 错误+
logs-warn = 警告+
logs-info = 信息+
logs-kernel = 内核
logs-crow-actions = ✓ Crow 操作
logs-crow-actions-2 = Crow 操作
logs-pid = PID { $fpid }
logs-terminate-pid = 终止 PID { $fpid }？
logs-kill-sigterm = 终止 (SIGTERM) ⏎
logs-cancel = 取消
logs-kill-pid = ⏻ 终止 PID
logs-timestamp = 时间戳
logs-level = 级别
logs-unit-identifier = 单元 / 标识
logs-pid-2 = PID
logs-message = 日志内容
logs-no-journal-log-entries-matched = 没有匹配当前筛选条件的 journal 日志记录
logs-try-clearing-the-search-query = 请尝试清空搜索关键词或选择“全部”级别
logs-structured-systemd-journal-fields = 结构化 SYSTEMD JOURNAL 字段
logs-copy-message = 复制日志内容
logs-copy-json = 复制 JSON
logs-asking-about-lines = 正在向 { $provider } 询问 { $lines_sent } 行日志…
logs-lines-sent = { $provider } · 已发送 { $lines_sent } 行
logs-wand-title = 解释此行日志
logs-wand-tooltip = 结合上下文日志行解释此行
logs-wand-scope-process = 附带同一进程（{ $pid }，{ $unit }）前后各 10 分钟的日志。
logs-wand-scope-unit = 附带同一单元（{ $unit }）前后各 5 分钟的日志。
logs-wand-scope-moment = 附带全系统前后各 1 分钟的日志。
logs-wand-reading = 正在读取上下文日志行…
logs-wand-hint = 将鼠标悬停在日志行上并点击魔法棒图标，即可结合上下文解释该行。
logs-wand-sends = 将您选中的日志行及其相关行（不含主机名）发送至 { $p }。点击魔法棒前不会发送任何内容。
logs-add-an-api-key-for = 在“设置 → Clankers”中为服务商添加 API 密钥以启用此功能。

## logs-retention-modal
logs-retention-modal-systemd-journal-retention-boundaries = SYSTEMD JOURNAL 保留策略与边界
logs-retention-modal-eliminate-30-minute-silent-log = 消除 30 分钟静默日志轮转，防止崩溃导致日志丢失
logs-retention-modal-critical-storage-is-volatile-auto = ⚠ 严重：当前为易失 / 自动存储
logs-retention-modal-if-this-host-crashes-or = 如果此主机崩溃或断电，RAM 中的日志将被永久清除。
logs-retention-modal-lock-to-disk = 锁定至磁盘 🔒
logs-retention-modal-crash-safe-persistent-storage-active = 崩溃安全持久存储已启用
logs-retention-modal-active-journals-persist-in-var = 活动日志持久保存在 /var/log/journal/，服务器崩溃或重启后仍会保留。
logs-retention-modal-current-disk-usage = 当前磁盘占用
logs-retention-modal-active-files = { $active_files_count } 个活动文件
logs-retention-modal-retention-horizon = 保留跨度
logs-retention-modal-hours = { $retention_horizon_hours } 小时
logs-retention-modal-oldest = 最早记录：{ $oldest_timestamp }
logs-retention-modal-daily-write-rate = 日均写入速率
logs-retention-modal-mb-day = { $daily_burn_rate_mb } MB/天
logs-retention-modal-days-at-current-rate = 按当前速率约可保留 { $estimated_retained_days } 天
logs-retention-modal-allocation = 已分配空间：{ $disk_usage_display } / { $max_use_display } ({ $usage_pct }%)
logs-retention-modal-systemmaxuse-boundary = SystemMaxUse 上限
logs-retention-modal-storage-persistence-storage = 存储持久化 (Storage)
logs-retention-modal-controls-whether-logs-survive-host = 控制日志在主机重启和断电后是否保留
logs-retention-modal-persistent-rec = 持久化 (推荐)
logs-retention-modal-volatile-ram-only = 易失 (仅 RAM)
logs-retention-modal-auto-fragile = 自动 (易丢失)
logs-retention-modal-max-disk-quota-systemmaxuse = 最大磁盘配额 (SystemMaxUse)
logs-retention-modal-hard-ceiling-before-older-journals = 旧日志轮转清理前的硬容量上限
logs-retention-modal-500-mb = 500 MB
logs-retention-modal-2-0-gb = 2.0 GB
logs-retention-modal-4-0-gb-rec = 4.0 GB (推荐)
logs-retention-modal-8-0-gb = 8.0 GB
logs-retention-modal-16-gb = 16 GB
logs-retention-modal-custom = 自定义
logs-retention-modal-time-horizon-maxretentionsec = 保留时长 (MaxRetentionSec)
logs-retention-modal-maximum-age-before-logs-are = 日志被彻底清除前的最长保留时间
logs-retention-modal-7-days = 7 天
logs-retention-modal-14-days = 14 天
logs-retention-modal-30-days-rec = 30 天 (推荐)
logs-retention-modal-90-days = 90 天
logs-retention-modal-180-days = 180 天
logs-retention-modal-unlimited = 不限制
logs-retention-modal-safety-disk-reserve-systemkeepfree = 安全预留磁盘空间 (SystemKeepFree)
logs-retention-modal-guarantees-disk-space-stays-free = 确保保留可用磁盘空间，避免根分区写满导致崩溃
logs-retention-modal-1-0-gb = 1.0 GB
logs-retention-modal-2-0-gb-rec = 2.0 GB (推荐)
logs-retention-modal-5-0-gb = 5.0 GB
logs-retention-modal-edit-in-crow-config = 在 crow-config 中编辑 ↗
logs-retention-modal-apply-to-etc-systemd-journald = 应用至 /etc/systemd/journald.conf

## logs-state
logs-state-oom-kills = OOM 终止
logs-state-segfaults = 段错误
logs-state-firewall-blocks = 防火墙拦截
logs-state-disk-errors = 磁盘错误
logs-state-ssh-login-failures = SSH 登录失败

## onboard
onboard-connect = 连接
onboard-verify = 验证
onboard-name = 命名
onboard-check-connection = 检查连接 →
onboard-next-name-it = 下一步：命名 →
onboard-add-server = 添加服务器 ⏎
onboard-add-server-2 = 添加服务器
onboard-cancel-esc = 取消 esc
onboard-back = ← 返回
onboard-where-is-it-and-how = 服务器位于何处，Crow 如何登录？
onboard-crow-connects-over-ssh-and = Crow 通过 SSH 连接，不会安装任何程序。下一步将在发送任何数据前先验证服务器的主机密钥。
onboard-or-a-lab-container-on = 或选择本机上的实验容器
onboard-address = 地址
onboard-port = 端口
onboard-user = 用户名
onboard-reach-it = 访问方式
onboard-directly = 直连
onboard-via = 经由 { $route }
onboard-only-reachable-through-another-server = 只能通过另一台服务器访问？请先将该服务器标记为跳板机：点击其顶栏中的“跳板机”开关。
onboard-every-connection-goes-through-the = 每次连接都会经由跳板机，并使用跳板机自身的密钥登录。跳板机如何连通目标服务器取决于其网络配置；Crow 只需填写跳板机视角的地址。
onboard-pick-a-bastion-when-this = 当此服务器仅能经由跳板机访问时，请选择一台跳板机。
onboard-log-in-with = 登录方式
onboard-a-key-in-crow = Crow 中的密钥
onboard-a-key-from-settings-keys = 来自“设置 → 密钥”、且已部署到该服务器的密钥。
onboard-a-password-once = 一次性密码
onboard-crow-logs-in-once-installs = Crow 仅用密码登录一次，安装专属密钥后立即丢弃密码。
onboard-my-ssh-agent = 我的 SSH 代理
onboard-whatever-your-agent-and-ssh = 使用您的 SSH 代理和 ~/.ssh/config 中配置的凭据。
onboard-no-keys-in-crow-yet = Crow 中暂无密钥：请使用“一次性密码”，或在“设置 → 密钥与轮换”中添加密钥。
onboard-used-for-one-login-only = 仅在主机密钥验证通过后用于单次登录，绝不保存。
onboard-crow-wont-know-which-key = Crow 无法得知具体使用了哪把密钥，因此无法对其进行轮换或审计。
onboard-checking = 检查中…
onboard-not-checked-yet = 尚未检查。
onboard-no-answer = 无响应
onboard-logging-in-and-reading-the = 正在登录并读取服务器信息…
onboard-reached-host-key-trusted-logged = 已连通，主机密钥受信任，登录成功。
onboard-the-host-key-is-trusted = 主机密钥受信任，但登录失败：请查看下方日志。
onboard-the-host-key-changed-since = 主机密钥自上次信任后已发生变更。
onboard-reached-check-the-host-key = 已连通。请核对下方主机密钥，确认无误后点击信任。
onboard-through = 经由 { $v }
onboard-checking-2 = 检查中…
onboard-check-again = 重新检查
onboard-host-key-trusted = 主机密钥 · 已信任
onboard-host-key-changed-not-trusted = 主机密钥 · 已变更，未信任
onboard-host-key-new-to-this = 主机密钥 · 本机首次见到
onboard-compare-it-with-the-servers = 请与服务器自身指纹比对，例如在其控制台运行：ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
onboard-it-matches-trust-it = ✓ 指纹一致：信任该密钥
onboard-possibly-a-reinstalled-server-possibly = 可能是服务器重装了系统，也可能是中间人攻击。若变更符合预期，请先自行从 ~/.ssh/known_hosts 中移除旧条目，然后重新检查。
onboard-log = 日志
onboard-distro = 发行版
onboard-kernel = 内核
onboard-arch = 架构
onboard-memory = 内存
onboard-disk = 磁盘
onboard-init = 初始化系统
onboard-firewall = 防火墙
onboard-open-ports = 开放端口
onboard-time-sync = 时间同步
onboard-what-crow-read = Crow 读取到的信息
onboard-config-tools = 配置工具
onboard-crow-knows-debian-and-red = Crow 熟悉 Debian 和 Red Hat 家族的配置布局；在此发行版上，配置发现可能会遗漏部分文件。
onboard-your-ssh-agent = 您的 SSH 代理
onboard-password-once = 一次性密码
onboard-how-should-it-show-in = 在服务器群中如何显示？
onboard-all-of-this-can-be = 这些信息稍后均可修改。
onboard-name-2 = 名称
onboard-environment = 环境
onboard-group = 分组
onboard-tags = 标签
onboard-bastion = 跳板机
onboard-other-servers-can-be-added = 其他服务器可经由此服务器添加。
onboard-through-2 = 经由 { $v } ·{" "}
onboard-group-2 = {" "}· 分组 { $group }
onboard-crow-couldnt-log-in-yet = Crow 暂未能登录：服务器仍会被添加，但在可登录前将显示为不可达。
onboard-couldnt-reach-it = 无法访问：{ $r }
onboard-logs-in-with = { $via }使用 { $login } 登录{ $state }{ $state2 }

## onboard-probe
onboard-probe-is-not-a-valid-host = { $host } 不是有效的主机
onboard-probe-could-not-resolve = 无法解析 { $host }
onboard-probe-tcp = TCP { $host }:{ $port }：{ $e }
onboard-probe-tcp-connect-failed = TCP 连接 { $host }:{ $port } 失败：{ $e }
onboard-probe-tcp-connect = TCP 连接 { $host }:{ $port }
onboard-probe-ssh-banner = SSH 横幅 { $banner }
onboard-probe-no-ssh-banner-is-this = 未收到 SSH 横幅 — 这是 SSH 端口吗？
onboard-probe-host-key = 主机密钥 { $host_key_fingerprint }
onboard-probe-could-not-fetch-the-servers = 无法获取服务器的主机密钥（ssh-keyscan）
onboard-probe-couldnt-make-a-scratch-known = 无法创建临时 known_hosts：{ $e }
onboard-probe-no-answer = 无响应
onboard-probe-let-crow-in-but-couldnt = { $via } 允许 Crow 连入，但无法到达 { $host }:{ $port }，或 { $via } 拒绝了 Crow
onboard-probe-through = 经由 { $via }：{ $why }
onboard-probe-reached-through = 已通过 { $via } 连通 { $host }:{ $port }
onboard-probe-ssh-banner-2 = SSH 横幅 { $b }
onboard-probe-through-2 = 经由 { $via }
onboard-probe-host-key-matches-ssh-known = 主机密钥与 ~/.ssh/known_hosts 匹配
onboard-probe-host-key-changed-known-hosts = 主机密钥已变更：known_hosts 中该主机对应不同的密钥 — 可能存在中间人攻击；不予信任
onboard-probe-host-key-not-in-known = 主机密钥不在 known_hosts 中 — 请核对指纹后再接受
onboard-probe-no-home-directory = 无主目录
onboard-probe-could-not-read-facts-over = 无法通过 SSH 读取主机信息：{ $e }
onboard-probe-privileges = 权限：{ $v }
onboard-probe-unknown-location = 未知位置
onboard-probe-region = 区域 { $place } · { $provider } { $code }
onboard-probe-cloud-metadata = 云元数据
onboard-probe-ufw-installed = 已安装 ufw
onboard-probe-read-os-release-uname-meminfo = 已读取 os-release、uname、meminfo、df、监听端口

## overview-collector
overview-collector-unit-on = 已在 { $label } 上对单元 { $unit } 执行 { $action }
overview-collector-sent-signal-to-pid-on = 已向 { $label } 上的 PID { $pid } 发送信号 { $signal }

## overview-dashboard
overview-dashboard-open = 打开 →
overview-dashboard-services = 服务
overview-dashboard-active = 运行中
overview-dashboard-failed = 已失败
overview-dashboard-degraded = 已降级
overview-dashboard-inactive = 未运行
overview-dashboard-needs-attention = 需要关注
overview-dashboard-no-failed-or-degraded-units = 无失败或降级的单元。
overview-dashboard-cpu = { $cpu }% CPU
overview-dashboard-processes = 进程
overview-dashboard-total = 总计
overview-dashboard-zombie = 僵尸
overview-dashboard-blocked-d = 阻塞 (D)
overview-dashboard-top-cpu = CPU 占用最高
overview-dashboard-no-processes-sampled-yet = 尚未采样到进程。
overview-dashboard-top-memory = 内存占用最高
overview-dashboard-sockets = 套接字
overview-dashboard-listening = 监听中
overview-dashboard-all-interfaces = 所有接口
overview-dashboard-interface = 指定接口
overview-dashboard-local-only = 仅本地
overview-dashboard-listening-ports-widest-exposure-first = 监听端口 · 按暴露范围从宽到窄排序
overview-dashboard-no-listening-sockets-sampled-yet = 尚未采样到监听套接字。
overview-dashboard-updates-security = 更新与安全
overview-dashboard-checked = 上次检查：{ $checked_label }
overview-dashboard-checking = 检查中…
overview-dashboard-refresh = 刷新 ↻
overview-dashboard-reading-the-package-manager-and = 正在读取包管理器并查询 CVE…
overview-dashboard-not-checked-yet = 尚未检查。
overview-dashboard-pending = 待更新
overview-dashboard-security = 安全更新
overview-dashboard-cves-fixed-by-updating = 更新后修复的 CVE
overview-dashboard-apply-security = 应用 { $security } 项安全更新
overview-dashboard-apply-all = 应用全部 { $count } 项
overview-dashboard-kernel = 内核
overview-dashboard-running = 当前运行 { $u }
overview-dashboard-update-pending = 待处理的{ $kind ->
        [security] 安全
       *[kernel] 内核
    }更新：{ $change }
overview-dashboard-reboot-required-to-finish-installed = 需要重启以完成已安装的更新
overview-dashboard-package-lists-refreshed-h-ago = 软件包列表于 { $age_h } 小时前刷新
overview-dashboard-package-lists-are-days-old = 软件包列表已过期 { $h } 天 — 请运行 `apt update` 获取最新结果
overview-dashboard-cves-fixed-by-pending-updates = 待处理更新可修复的 CVE
overview-dashboard-none-found-for-the-pending = 待处理更新中未发现相关 CVE。
overview-dashboard-more = 另有 { $fixed } 项
overview-dashboard-known-cves-in-running-software = 运行中的软件存在 { $no_fix_yet } 个尚无修复方案的已知 CVE
overview-dashboard-cves = CVE
overview-dashboard-pending-updates-security-first = 待处理更新 · 安全优先
overview-dashboard-everything-is-up-to-date = 所有软件包均为最新。
overview-dashboard-more-2 = 另有 { $pending } 项
overview-dashboard-cve-data-osv-dev-crow = CVE 数据源：OSV.dev · Crow 仅发送软件包名称和版本号，绝不发送主机名

## overview-log-tail
overview-log-tail-log-tail = 实时日志
overview-log-tail-expand = 展开 ↗
overview-log-tail-error = 错误 { $err_count }
overview-log-tail-warn = 警告 { $warn_count }
overview-log-tail-info = 信息 { $info_count }
overview-log-tail-stream-active = 日志流活跃
overview-log-tail-this-server = 当前服务器
overview-log-tail-socket-log-tail = 套接字实时日志
overview-log-tail-pid = PID { $p }
overview-log-tail-all-host-network-sockets-click = 主机全部网络套接字 · 点击任意行进行追踪
overview-log-tail-filter-socket = 筛选：套接字 ✓
overview-log-tail-filter-all = 筛选：全部
overview-log-tail-time = 时间
overview-log-tail-level = 级别
overview-log-tail-unit = 单元
overview-log-tail-pid-2 = PID
overview-log-tail-message = 消息
overview-log-tail-lines-live-stream = { $count } 行 · 实时流

## overview-models
overview-models-sleep = 休眠
overview-models-disk = 磁盘等待
overview-models-zombie = 僵尸
overview-models-idle = 空闲
overview-models-loopback = 本地回环
overview-models-private-net = 内网
overview-models-public-internet = 公网

## overview-service-inspector
overview-service-inspector-service-manager = 服务管理器
overview-service-inspector-select-a-service-on-the = 在左侧选择一项服务以进行管理
overview-service-inspector-pid = PID
overview-service-inspector-cpu = CPU
overview-service-inspector-mem = 内存
overview-service-inspector-rss = RSS
overview-service-inspector-uptime = 运行时长
overview-service-inspector-did-not-reach-the-expected = { $unit } 在上次操作后未达到预期状态。
overview-service-inspector-retry = 重试
overview-service-inspector-lifecycle = 生命周期
overview-service-inspector-unit-definition = 单元定义
overview-service-inspector-view-edit-unit = 查看与编辑单元
overview-service-inspector-inspect-unit-file-dropins = 查看完整定义、编辑 override.conf、试运行与回滚
overview-service-inspector-rollback = 回滚
overview-service-inspector-view-logs-for-this-unit = 查看此单元日志
overview-service-inspector-configuration = 配置
overview-service-inspector-edit = 编辑 { $file }
overview-service-inspector-open-in-crow-config-structured = 在 crow-config 中打开 — 结构化校验编辑
overview-service-inspector-recent-actions = 最近操作
overview-service-inspector-ok = 成功
overview-service-inspector-failed = 失败
overview-service-inspector-pending = 进行中
overview-service-inspector-start = ▶ 启动
overview-service-inspector-reload = ⟳ 重载
overview-service-inspector-restart = ↻ 重启
overview-service-inspector-stop = ■ 停止
overview-service-inspector-no-active-connections-will-be = 不会断开任何活跃连接。
overview-service-inspector-established-and-listening-will-be = 将断开 { $established } 个已建立的连接和 { $listening } 个监听套接字。
overview-service-inspector-checking-active-connections = 正在检查活跃连接…
overview-service-inspector-cancel = 取消
overview-service-inspector-asking-the-clanker-what-this = 正在询问 AI 此服务的用途…
overview-service-inspector-low-risk = 低风险
overview-service-inspector-medium-risk = 中风险
overview-service-inspector-high-risk = 高风险
overview-service-inspector-critical = 极高风险
overview-service-inspector-to-stop-or-restart = 停止或重启影响：{ $reason }
overview-service-inspector-via-the-backup-the-primary = 经由备用服务商 { $via } · 主服务商失败：{ $why }
overview-service-inspector-via-an-ais-reading-check = 经由 { $via } · AI 解读仅供参考：操作前请先核实

## overview-services-table
overview-services-table-table = 表格
overview-services-table-map = 拓扑图
overview-services-table-log-drawer-active = 日志抽屉（已开启）
overview-services-table-log-drawer = 日志抽屉
overview-services-table-sort-port = 按端口排序 ↑
overview-services-table-sort-status-name = 按状态 · 名称排序
overview-services-table-sort-cpu = 按 CPU 排序 ↓
overview-services-table-no-processes-match-try-all = 无匹配进程 — 请尝试“全部”或清除搜索条件
overview-services-table-no-services-match-try-all = 无匹配服务 — 请尝试“全部”或清除搜索条件
overview-services-table-of = 第 { $first }–{ $last } 项，共 { $total } 项
overview-services-table-prev = ‹ 上一页
overview-services-table-next = 下一页 ›
overview-services-table-group-by-status = 按状态分组
overview-services-table-group-by-name = 按名称分组
overview-services-table-processes = { $total } 个进程
overview-services-table-running = { $running } 个运行中
overview-services-table-high-cpu = { $high_cpu } 个高 CPU
overview-services-table-sockets = { $total } 个套接字
overview-services-table-listening = { $listen } 个监听中
overview-services-table-established = { $estab } 个已建立
overview-services-table-units = { $total } 个单元
overview-services-table-active = { $active } 个运行中
overview-services-table-degraded = { $degraded } 个已降级
overview-services-table-failed = { $failed } 个已失败
overview-services-table-pid = PID
overview-services-table-user = 用户
overview-services-table-cpu = CPU %
overview-services-table-mem = 内存 %
overview-services-table-rss = RSS
overview-services-table-stat = 状态
overview-services-table-time = 耗时
overview-services-table-command = 命令
overview-services-table-actions = 操作
overview-services-table-proto = 协议
overview-services-table-local-endpoint-firewall = 本地端点 / 防火墙
overview-services-table-peer-endpoint = 对端端点
overview-services-table-state = 状态
overview-services-table-process-service = 进程 / 服务
overview-services-table-unit = 单元
overview-services-table-uptime = 运行时长
overview-services-table-no-systemd-service-units-detected = 当前主机未检测到 systemd 服务单元
overview-services-table-no-active-connections-will-be = 不会断开任何活跃连接。
overview-services-table-established-and-listening-will-be = 将断开 { $established } 个已建立的连接和 { $listening } 个监听套接字。
overview-services-table-checking-active-connections = 正在检查活跃连接…
overview-services-table-restart = 确认重启 { $name }？{ $blast_radius_text }
overview-services-table-cancel = 取消{" "}
overview-services-table-esc = esc
overview-services-table-restart-2 = 重启 ⏎
overview-services-table-no-processes-detected-on-active = 当前主机未检测到进程
overview-services-table-terminate-pid-send-sigterm = 确认终止 { $comm }（PID { $pid }）？将发送 SIGTERM。
overview-services-table-kill-sigterm = 终止 (SIGTERM) ⏎
overview-services-table-no-open-network-sockets-detected = 当前主机未检测到打开的网络套接字
overview-services-table-allow = 允许 #{ $rule_number }
overview-services-table-deny = 拒绝 #{ $rule_number }
overview-services-table-default-allow = 默认允许
overview-services-table-no-rule = 无规则
overview-services-table-fw-off = 防火墙已关
overview-services-table-fw = 防火墙未知

## overview-sockets-map
overview-sockets-map-gb = { $bytes } GB
overview-sockets-map-mb = { $bytes } MB
overview-sockets-map-kb = { $bytes } KB
overview-sockets-map-incoming-peers = 入站对端
overview-sockets-map-remote-clients-initiating-traffic-into = 向监听服务发起流量的远程客户端
overview-sockets-map-local-processes-daemons = 本地进程与守护进程
overview-sockets-map-host-processes-maintaining-open-sockets = 持有打开套接字的主机进程
overview-sockets-map-outgoing-peers = 出站对端
overview-sockets-map-external-endpoints-reached-by-host = 主机进程访问的外部端点
overview-sockets-map-hide-127-0-0-1 = 隐藏 127.0.0.1
overview-sockets-map-focus = 聚焦：{ $p_name }
overview-sockets-map-showing-of-established-connections = 显示 { $shown_conns } / { $total_conns } 个已建立连接
overview-sockets-map-no-connections-in-this-category = 此分类下无连接。
overview-sockets-map-ports = { $count } 个连接 · 端口：{ $ports_summary }
overview-sockets-map-no-active-process-connections = 无活跃的进程连接。
overview-sockets-map-pid = PID { $p }
overview-sockets-map-proc-unprivileged = 无权读取 proc
overview-sockets-map-in = ← { $in_count } 入站
overview-sockets-map-out = → { $out_count } 出站
overview-sockets-map-protocol-state-direction = 协议：{ $protocol } · 状态：{ $state } · 方向：{ $direction }
overview-sockets-map-process-pid = 进程：{ $process }（PID { $pid }）
overview-sockets-map-view-in-processes = 在进程中查看 →
overview-sockets-map-view-in-firewall = 在防火墙中查看 →

## overview-state
overview-state-all-traffic = 全部流量
overview-state-incoming = 入站
overview-state-outgoing = 出站
overview-state-live = 实时
overview-state-failed = 已失败
overview-state-inactive = 未运行
overview-state-all = 全部
overview-state-apps = 应用
overview-state-root = root
overview-state-cpu-1 = CPU > 1%
overview-state-kernel = 内核

## overview-summary
overview-summary-all-interfaces = 所有接口
overview-summary-interface = 指定接口
overview-summary-local = 本地
overview-summary-failed = 已失败
overview-summary-degraded = 已降级

## settings-clankers
settings-clankers-clankers-llm-providers-keys = Clankers · LLM 服务商与密钥
settings-clankers-configured = 已配置 { $configured_count }/{ $count }
settings-clankers-30d-cumulative-calls = 30 天累计调用：
settings-clankers-calls = { $total_calls_30d } 次调用
settings-clankers-primary-backup = 主服务商 · 备用：
settings-clankers-no-backup = 无备用
settings-clankers-ai-usability-engine-log-clarification = AI 易用性引擎（日志解读与通俗说明）
settings-clankers-configure-api-keys-for-llm = 配置 LLM 服务商的 API 密钥。Crow 仅在您主动请求时调用它们，以通俗易懂的语言解读 journal 日志。密钥会加密存储在 Crow 的保险库中（其主密钥由操作系统密钥环保管，或在启用时由保险库密码锁定），并通过 curl 的标准输入传递，绝不出现在命令行中。您发送的日志行将提交给对应服务商。
settings-clankers-keys-cant-be-saved-right = 当前无法保存密钥：{ $why }。
settings-clankers-supported-clanker-providers-30-day = 支持的 Clanker 服务商与 30 天用量统计
settings-clankers-set-ends = 已设置 · 尾号 …{ $tail }
settings-clankers-no-key-configured = 未配置密钥
settings-clankers-primary = ★ 主服务商
settings-clankers-backup = ↺ 备用
settings-clankers-ready = 就绪
settings-clankers-not-setup = 未配置
settings-clankers-api-key = API 密钥：
settings-clankers-model = 模型：
settings-clankers-endpoint = 端点：
settings-clankers-30-day-activity = 30 天活动：
settings-clankers-calls-2 = { $calls_30d } 次调用
settings-clankers-last-used = 上次使用：{ $ts }
settings-clankers-never-used = 从未使用
settings-clankers-edit-key = ⚙ 编辑密钥
settings-clankers-testing = 测试中…
settings-clankers-test-key = ⚡ 测试密钥
settings-clankers-reset = 重置
settings-clankers-remove-backup = 移除备用
settings-clankers-make-backup = 设为备用
settings-clankers-make-primary = 设为主服务商
settings-clankers-ai-usability-sandbox-wtf-is = AI 易用性沙箱：“这条日志到底想说什么？”
settings-clankers-eli5-assistant-preview = 通俗解读助手预览
settings-clankers-load-presets = 加载预设：
settings-clankers-oom-killer = OOM Killer
settings-clankers-segfault-in-libc = Libc 段错误
settings-clankers-systemd-failure = Systemd 故障
settings-clankers-sample-raw-journal-kernel-panic = 示例原始 Journal / 内核崩溃日志行：
settings-clankers-asking = 询问中…
settings-clankers-translate-log-eli5 = 通俗解读日志 ↵
settings-clankers-asking-the-provider = 正在请求服务商…
settings-clankers-models-offered-for-this-key = 此密钥可用 { $count } 个模型
settings-clankers-load-models = 加载模型
settings-clankers-configure-clanker-api-key = 配置 { $p_name } Clanker API 密钥
settings-clankers-api-key-stored-encrypted-in = API 密钥（加密存储在 Crow 保险库中；保存后不再明文显示）：
settings-clankers-custom-api-endpoint-proxy-optional = 自定义 API 端点 / 代理（可选）：
settings-clankers-save-config = 保存配置 ↵

## settings-config-table
settings-config-table-yes = 是
settings-config-table-no = 否
settings-config-table-ms = { $n } ms
settings-config-table-empty = （空）
settings-config-table-none = （无）
settings-config-table-enable-setting = 启用设置
settings-config-table-disable-setting = 禁用设置
settings-config-table-aggressive-timeout = 激进超时
settings-config-table-standard-recommended = 标准推荐
settings-config-table-tolerant-of-high-latency-links = 容忍高延迟链路
settings-config-table-slow-satellite-dialup = 慢速卫星 / 拨号链路
settings-config-table-aggressive-ping = 高频心跳
settings-config-table-relaxed-heartbeat = 宽松心跳
settings-config-table-off = 关闭
settings-config-table-disable-keepalive-ping = 禁用保活心跳
settings-config-table-2-attempts = 2 次尝试
settings-config-table-fast-dead-peer-detection = 快速对端失联检测
settings-config-table-3-attempts = 3 次尝试
settings-config-table-5-attempts = 5 次尝试
settings-config-table-tolerate-transient-packet-drop = 容忍短暂丢包
settings-config-table-10-attempts = 10 次尝试
settings-config-table-very-tolerant = 极高容忍度
settings-config-table-1s-high-resolution = 1s（高分辨率）
settings-config-table-higher-local-remote-cpu-use = 本地与远程 CPU 占用较高
settings-config-table-2s-default = 2s（默认）
settings-config-table-smooth-streaming-low-load = 流畅数据流与低负载
settings-config-table-5s-battery-eco = 5s（省电/节能）
settings-config-table-low-background-overhead = 低后台开销
settings-config-table-10s-minimal = 10s（极简）
settings-config-table-minimal-polling-footprint = 极低轮询开销
settings-config-table-chacha20-poly1305-fast-modern = chacha20-poly1305（快速现代）
settings-config-table-hardware-agnostic-aead = 不依赖硬件加速的 AEAD
settings-config-table-aes128-gcm-aes-ni-accelerated = aes128-gcm（AES-NI 加速）
settings-config-table-fast-on-modern-intel-amd = 在现代 Intel/AMD 处理器上速度极快
settings-config-table-aes256-gcm-maximum-depth = aes256-gcm（最高强度）
settings-config-table-high-security-environments = 高安全性环境
settings-config-table-aes256-gcm-only = 仅使用 AES256-GCM
settings-config-table-default-ed25519-key = 默认 Ed25519 密钥
settings-config-table-dedicated-bastion-key = 专用跳板机密钥
settings-config-table-legacy-rsa-identity = 传统 RSA 身份密钥
settings-config-table-risk = 风险：{ $risk }
settings-config-table-preparing = 准备中…
settings-config-table-fleet-page-background = 服务器群页面背景
settings-config-table-a-picture-behind-the-server = 显示在服务器列表后方的背景图，经淡化和柔化处理以保证表格清晰可读。支持 PNG、JPEG 或 WebP；Crow 会保留独立副本。
settings-config-table-change-picture = 更换图片…
settings-config-table-choose-picture = 选择图片…
settings-config-table-remove = 移除
settings-config-table-general = 常规
settings-config-table-general-application-behavior = {"["}general] · 应用程序行为
settings-config-table-connection-ssh = 连接与 SSH
settings-config-table-connection-applies-to-every-host = {"["}connection] · 除非单独覆盖，否则适用于每台主机
settings-config-table-keys-rotation = 密钥与轮换
settings-config-table-keys-key-distribution-policies = {"["}keys] · 密钥分发与策略
settings-config-table-vault-security = 保险库与安全
settings-config-table-vault-encrypted-secrets-who-can = {"["}vault] · 加密机密与 Crow 访问控制
settings-config-table-servers-archives = 服务器与归档
settings-config-table-servers-archiving-and-how-long = {"["}servers] · 归档及已存储数据的保留时长
settings-config-table-ui-components-lab = UI 组件实验室
settings-config-table-lab-gpui-component-testbed-sandbox = {"["}lab] · gpui-component 测试台与沙箱
settings-config-table-clankers-ai-usability = Clankers（AI 辅助）
settings-config-table-clankers-api-keys-log-eli5 = {"["}clankers] · API 密钥与日志通俗解读助手
settings-config-table-providers = 云服务商
settings-config-table-providers-cloud-accounts-your-servers = {"["}providers] · 运行您服务器的云账户
settings-config-table-plugins = 插件
settings-config-table-plugins-integrations-off-until-you = {"["}plugins] · 扩展集成，默认关闭直至您手动启用
settings-config-table-personalisation = 个性化
settings-config-table-appearance-make-crow-yours-saved = {"["}appearance] · 打造专属 Crow · 修改即自动保存
settings-config-table-password-logon-is-not-configured = 未配置密码登录
settings-config-table-disabled-default = 已禁用（默认）
settings-config-table-without-a-password-anyone-using = 未设置密码时，任何使用您计算机账户的人都可以打开 Crow。机密信息（云服务商令牌、AI 密钥）仍会加密存储，其密钥由操作系统密钥环保管。配置主密码和双因素认证（RFC 6238 TOTP）后，打开 Crow 前需要进行验证，并改用该密码锁定机密信息的密钥。
settings-config-table-set-password-2fa = 设置密码与 2FA →
settings-config-table-password-2fa-vault-configured = 已配置密码 + 2FA 保险库
settings-config-table-locked-stance = 锁定防护状态
settings-config-table-database-and-keys-are-secured = 机密信息已使用您的密码加密。打开 Crow 需要输入密码和 6 位验证码，并会在设定的超时时间后自动锁定。服务器列表和历史记录未加密，仅您的账户可读取。
settings-config-table-lock-vault-now-l = 立即锁定保险库 (⇧⌘L)
settings-config-table-its = 该项已
settings-config-table-theyre = 这些项已
settings-config-table-changed = 已修改
settings-config-table-or-enter-custom-value = 或输入自定义值：
settings-config-table-apply = 应用
settings-config-table-reset-section = 重置此节
settings-config-table-edit-config-toml = 编辑 config.toml ⌘/
settings-config-table-save-s-pending = 保存 ⌘S（{ $total_changed } 项待保存）
settings-config-table-save-s = 保存 ⌘S
settings-config-table-more-in-this-section-not = 本节中还有 { $hidden_settings } 项设置尚未接入实际功能，因此{ $hidden_settings2 }被隐藏，而非假装生效。

## settings-diff-rail
settings-diff-rail-in-sync = 已同步
settings-diff-rail-pending-diff = 待生效变更
settings-diff-rail-configuration-in-sync = 配置已同步
settings-diff-rail-working-copy-matches-config-crow = 工作副本与 ~/.config/crow/config.toml 一致
settings-diff-rail-affects-live-sessions = 影响活跃会话
settings-diff-rail-pending-ssh-connection-changes-take = 待生效的 SSH 连接更改将在重新连接后生效。现有的活跃会话将继续使用当前参数。
settings-diff-rail-keychain = 密钥链
settings-diff-rail-no-keys-enrolled-yet = 尚未纳管任何密钥。

## settings-email-form
settings-email-form-just-now = 刚刚
settings-email-form-min-ago = { $secs } 分钟前
settings-email-form-h-ago = { $secs } 小时前
settings-email-form-d-ago = { $secs } 天前
settings-email-form-waiting-retried-every-5-min = {" "}· { $count } 封待发送，每 5 分钟重试
settings-email-form-in-the-next-digest = {" "}· { $count } 条将在下次摘要中发送
settings-email-form-in-the-next-digest-2 = { $count } 条将在下次摘要中发送
settings-email-form-security = 加密方式
settings-email-form-smtp-server = SMTP 服务器
settings-email-form-port = 端口
settings-email-form-no-encryption-the-password-and = 无加密：密码和邮件将以明文在网络中传输。仅限用于本机或您自有网络内的邮件中继。
settings-email-form-username = 用户名
settings-email-form-password = 密码
settings-email-form-from = 发件人
settings-email-form-to-comma-separated = 收件人（以逗号分隔）
settings-email-form-critical-alerts = 严重告警
settings-email-form-warnings = 警告
settings-email-form-digest-every-minutes = 摘要发送间隔（分钟）
settings-email-form-quiet-hours-digests-wait = 免打扰时段（摘要延后发送）
settings-email-form-resolved-alerts-send-nothing-alerts = 已恢复的告警不会发送邮件。开启此功能前已存在的告警也不会补发。Crow 不含常驻代理：仅在 Crow 运行期间发送邮件。
settings-email-form-save = 保存
settings-email-form-sending = 发送中…
settings-email-form-send-test = 发送测试邮件
settings-email-form-test-failed = 测试失败：{ $m }
settings-email-form-last-send-failed = 上次发送失败：{ $e }{ $d }
settings-email-form-last-mail-sent = 上次发送邮件：{ $ago }{ $d }

## settings-keys
settings-keys-scan-idle = 扫描空闲
settings-keys-all = 全部 ({ $count })
settings-keys-group = + 分组
settings-keys-scan = 扫描 ⟳
settings-keys-path = + 路径
settings-keys-generate-key = + 生成密钥
settings-keys-auto-monitored-paths = 自动监控路径
settings-keys-unenrolled-ssh-discovered-on-disk = 磁盘上发现 { $count } 个未纳管的 SSH 密钥
settings-keys-found-in-scan-paths-click = 在扫描路径中发现 · 点击导入以纳管
settings-keys-fp = 指纹：{ $fingerprint }
settings-keys-import-to = + 导入到 { $target_grp }
settings-keys-enrolled-keys-in-memory = 内存中的已纳管密钥 ({ $count })
settings-keys-filtered-by-group = 按分组筛选：{ $g }
settings-keys-all-groups = 全部分组
settings-keys-persisted-in-config-crow-crow = 持久化存储在 ~/.config/crow/crow.db
settings-keys-no-enrolled-keys-matching-this = 没有符合此筛选条件的已纳管密钥
settings-keys-scan-ssh-to-import-existing = 扫描 ~/.ssh 以导入现有密钥，或点击“+ 生成密钥”创建新密钥。
settings-keys-private-key-linked = ● 已关联私钥
settings-keys-public-key-only = ○ 仅公钥
settings-keys-reachable-servers = 可达服务器：
settings-keys-attach-host = + 关联主机
settings-keys-sha256-fingerprint = SHA256 指纹：
settings-keys-path-2 = 路径：{ $path }
settings-keys-comment = 备注：{ $c }
settings-keys-copied-fingerprint-to-clipboard = 已将指纹复制到剪贴板
settings-keys-copy-fingerprint = 复制指纹
settings-keys-copied-openssh-public-key-to = 已将 OpenSSH 公钥复制到剪贴板
settings-keys-copy-public-key = 复制公钥
settings-keys-enrolled = 已纳管：{ $key }
settings-keys-edit-attach-servers = 编辑 / 关联服务器 ✎
settings-keys-switch-attached-servers-to-it = 将已关联服务器切换至此密钥
settings-keys-rotate = 轮换
settings-keys-remove-from-memory = 从内存中移除 ✕
settings-keys-scan-paths = 扫描路径
settings-keys-add-path = + 添加路径
settings-keys-default = 默认
settings-keys-group-taxonomy = 分组分类
settings-keys-new-group = + 新建分组
settings-keys-text = { $count } 个密钥
settings-keys-key-rotation-audit = 密钥轮换与审计
settings-keys-private-keys-stay-on-this = 私钥仅保留在本机；只有公钥会分发到服务器。点击“轮换”会生成新密钥，将其安装到所有使用旧密钥的服务器上，验证登录成功后再逐台移除旧密钥。目前不支持自动轮换策略。
settings-keys-keypair-generated-and-enrolled = ✓ 密钥对已生成并纳管
settings-keys-generate-new-openssh-keypair = + 生成新的 OpenSSH 密钥对
settings-keys-esc = esc
settings-keys-private-key-written-to-disk =
    私钥已以 0600 权限写入磁盘：
    { $priv_path }
settings-keys-fingerprint = 指纹：{ $fp }
settings-keys-copied-public-key-to-clipboard = 已将公钥复制到剪贴板
settings-keys-key-name = 密钥名称：
settings-keys-algorithm = 算法：
settings-keys-ed25519-recommended = Ed25519（推荐）
settings-keys-rsa-4096-bit = RSA 4096 位
settings-keys-comment-optional = 备注（可选）：
settings-keys-save-directory = 保存目录：
settings-keys-tab-to-switch-fields-enter = Tab 切换字段 · Enter 生成
settings-keys-cancel = 取消
settings-keys-generate-keypair = 生成密钥对 ↵
settings-keys-add-ssh-key-scan-directory = 添加 SSH 密钥扫描目录
settings-keys-enter-directory-path-e-g = 输入目录路径（例如 ~/work-keys 或 /etc/ssh）：
settings-keys-add-scan = 添加并扫描 ↵
settings-keys-create-new-key-group = 创建新密钥分组
settings-keys-enter-group-name-e-g = 输入分组名称（例如 Staging Fleet、Edge Bastions）：
settings-keys-create-group = 创建分组 ↵
settings-keys-edit-key-attached-servers = 编辑密钥与关联服务器
settings-keys-name = 名称：
settings-keys-group-assignment = 所属分组：
settings-keys-attach-to-fleet-servers = 关联到服务器群中的服务器：
settings-keys-save-changes = 保存更改 ↵

## settings-keys-state
settings-keys-state-scanned-found-new = 已扫描 { $count } 个{ $count ->
       *[other] 路径
    } · 发现 { $discovered_count } 个{ $discovered_count ->
       *[other] 密钥
    }（{ $new_count } 个新增）

## settings-lab
settings-lab-type-something-here-to-test = 在此输入内容以测试 gpui-component…
settings-lab-type-to-reveal-clear-button = 输入内容以显示清除按钮…
settings-lab-search-fleet-by-tag-or = 按标签或区域搜索服务器群…
settings-lab-enter-sensitive-secret = 输入敏感密钥…
settings-lab-fleet-deployment-manifest-env-production =
    # 服务器群部署清单
    env: production
    replicas: 4
    region: us-east-1
    auto_drain: true
settings-lab-ui-components-lab = UI 组件实验室
settings-lab-gpui-component-transition-testbed = · gpui-component 迁移试验台
settings-lab-isolated-sandbox = 独立沙箱
settings-lab-evaluation-transition-sandbox = 评估与迁移沙箱
settings-lab-this-page-runs-gpui-component = 此页面直接在 Crow 内运行 gpui-component 控件，用于在迁移现有界面前测试平台原生文本选区、光标闪烁、剪贴板快捷键、撤销/重做以及 HarfBuzz 文本塑形。
settings-lab-1-primary-native-gpui-input = 1. 主原生 GPUI 输入框
settings-lab-native-gpui-component-input = 原生 GPUI-COMPONENT 输入框
settings-lab-rope-buffer-shaping = Rope 缓冲区 + 文本塑形
settings-lab-native-mouse-drag-selection-cmd =
    ✓ 原生鼠标拖拽选区
    ✓ Cmd+A、Cmd+C、Cmd+V、Cmd+Z（支持撤销！）
    ✓ 按词跳转（Alt+方向键）与行首/行尾跳转（Cmd+方向键）
settings-lab-2-input-variants-capabilities = 2. 输入框变体与能力
settings-lab-password-input-with-native-mask = 密码输入框（含原生掩码切换与清除按钮）：
settings-lab-search-filter-input-cleanable = 搜索 / 筛选输入框（可清除）：
settings-lab-prefix-suffix-adornments = 前缀与后缀装饰：
settings-lab-port-22 = 端口 22
settings-lab-3-6-digit-otp-authenticator = 3. 6 位 OTP 验证器输入框
settings-lab-grouped-otp-cells-split-3 = 分组 OTP 输入格（3-3 分隔，支持自动前进与退格）：
settings-lab-direct-replacement-candidate-for-vault = 保险库锁定与初始化界面的直接替代候选组件。
settings-lab-4-multi-line-textarea = 4. 多行文本域
settings-lab-multi-line-editor-with-word = 支持自动换行与多行选区的多行编辑器：
settings-lab-5-gpui-component-button-matrix = 5. GPUI-COMPONENT 按钮矩阵
settings-lab-primary-action = 主操作
settings-lab-secondary = 次要
settings-lab-ghost = 幽灵按钮
settings-lab-destructive = 危险操作

## settings
settings-general = 常规
settings-connection-ssh = 连接与 SSH
settings-keys-rotation = 密钥与轮换
settings-vault-security = 保险库与安全
settings-servers-archives = 服务器与归档
settings-ui-components-lab = UI 组件实验室
settings-clankers-ai = Clankers (AI)
settings-providers = 云服务商
settings-plugins = 插件
settings-personalisation = 个性化
settings-in-sync = { $path_str } · 已同步
settings-pending = { $path_str } · { $total_changed } 项待处理{ $total_changed ->
       *[other] 更改
    }
settings-no-servers = 无服务器
settings-1-server = 1 台服务器
settings-servers = { $n } 台服务器
settings-settings = 设置

## settings-plugins
settings-plugins-local-virtual-machines = 本地虚拟机
settings-plugins-containers = 容器
settings-plugins-cloud-providers = 云服务商
settings-plugins-notifications = 通知
settings-plugins-plugins-what-crow-connects-to = 插件 · Crow 的连接集成
settings-plugins-on = 已开启 { $on }/{ $count }
settings-plugins-re-check = 重新检查
settings-plugins-crow-does-nothing-with-these = 在您开启这些插件之前，Crow 不会对其进行任何操作。开启后的插件会在对应位置添加功能（例如 Multipass 会在服务器群中添加「+ 启动虚拟机」，云服务商则会添加导入、电源控制和快照功能）；关闭的插件不会被探测，也不会显示。
settings-plugins-checking = 检查中…
settings-plugins-not-installed-on-this-machine = 本机未安装
settings-plugins-not-in-this-build = 此构建版本未包含
settings-plugins-not-checked-yet = 尚未检查
settings-plugins-no-account-yet-set-one = 暂无账号 · 前往云服务商配置 →
settings-plugins-1-account-providers = 1 个账号 · 云服务商 →
settings-plugins-accounts-providers = { $n } 个账号 · 云服务商 →
settings-user-plugins-installed = 已安装的插件
settings-user-plugins-open-folder = 打开文件夹
settings-user-plugins-reading = 读取中…
settings-user-plugins-reload = 重新加载
settings-user-plugins-about = 由您或他人编写的插件，每个插件占一个文件夹。在您接受之前，Crow 会检查所有文件并展示该插件可执行的操作；未经您同意，其任何内容都不会运行。若文件发生变更，插件将被停用，直至您重新审核。
settings-user-plugins-reading-folder = 正在读取插件文件夹…
settings-user-plugins-none = 暂无插件。将插件文件夹放入插件目录后，点击「重新加载」。
settings-user-plugins-by = 作者：{ $author }
settings-user-plugins-close = 关闭
settings-user-plugins-why = 原因
settings-user-plugins-review = 审核
settings-user-plugins-secret-from-vault = 密钥，来自保险库
settings-user-plugins-effect-read = 读取
settings-user-plugins-effect-change = 变更
settings-user-plugins-effect-danger = 危险
settings-user-plugins-on-each-server-root = 在每台服务器上，以 root 身份
settings-user-plugins-on-each-server = 在每台服务器上
settings-user-plugins-on-this-machine = 在本机上
settings-user-plugins-dry-run-first = 先试运行：{ $action }
settings-user-plugins-typed-keyword = 需输入确认词：{ $keyword }
settings-user-plugins-login-check = Crow 会在执行前后验证登录状态
settings-user-plugins-input = 需要输入 { $key }
settings-user-plugins-needs-local = 本机依赖
settings-user-plugins-needs-server = 服务器依赖
settings-user-plugins-needs-os = 操作系统
settings-user-plugins-setup = 初始化 · 在本机执行一次
settings-user-plugins-actions = 操作
settings-user-plugins-settings = 设置
settings-user-plugins-setting-secret = { $label }（密钥）
settings-user-plugins-page-server = 每台服务器上的「{ $label }」页面
settings-user-plugins-page-fleet = 服务器群配置中的「{ $label }」页面
settings-user-plugins-badge = 徽章，每 { $every } 更新一次
settings-user-plugins-shows = 展示内容
settings-user-plugins-file-binary = { $path }（二进制文件）
settings-user-plugins-meta = 适用于 Crow { $crow } · { $files } 个文件 · { $license }
settings-user-plugins-changed-since = 自您接受此插件以来已有文件发生变更，因此已停用。请重新审核当前内容。
settings-user-plugins-warnings = 警告
settings-user-plugins-refused-heading = 已拒绝 · Crow 不会加载此插件
settings-user-plugins-files = 文件
settings-user-plugins-confirm-accept = 确认：接受
settings-user-plugins-accept = 接受
settings-user-plugins-refuse = 拒绝
settings-user-plugins-revoke = 撤销接受
settings-user-plugins-confirm-explain = 接受后，只要您手动触发或运行服务器群任务，此插件即可在您的服务器上执行上述命令（标注处将以 root 身份运行）。点击「确认：接受」以继续。
settings-user-plugins-install = 安装
settings-user-plugins-reinstall = 重新安装
settings-user-plugins-installing = 安装中…
settings-user-plugins-setup-heading = 本机初始化
settings-user-plugins-installed-for-these = 已针对当前文件完成安装。
settings-user-plugins-not-installed = 尚未安装：其本机操作需先点击「安装」。
settings-user-plugins-settings-form = 此插件设置
settings-user-plugins-save = 保存
plugin-page-just-now = 刚刚
plugin-page-minutes-ago = { $n } 分钟前
plugin-page-hours-ago = { $n } 小时前
plugin-page-not-read-yet = 尚未读取：请点击「刷新」。
plugin-page-reading = 读取中…
plugin-page-exit = 退出码 { $code }
plugin-page-unreadable = 无法解析输出：{ $why }
plugin-page-no-rows = 暂无可显示内容。
plugin-page-runs = 在此服务器上的运行记录
plugin-page-runs-fleet = 在服务器群上的运行记录
plugin-page-no-runs = 暂无运行记录。
plugin-page-running = { $label }…
plugin-page-truncated = 输出已在 1 MB 处截断。
plugin-page-from = { $name } { $version } · 插件
plugin-page-refresh = 刷新
plugin-page-not-accepted = 此插件尚未被接受，或其文件在之后发生了变更。请前往「设置 → 插件」进行审核。
plugin-page-dry-run-chip = 试运行
plugin-page-stopped-chip = 已停止
plugin-page-running-now = 运行中…
plugin-page-stopping = 停止中…
plugin-page-stop = 停止
plugin-page-danger-title = { $label }：此操作可能导致连接中断或数据丢失
plugin-page-change-title = { $label }：此操作将修改服务器
plugin-page-dry-run = 试运行 · { $label }
plugin-page-dry-run-needed = 请先试运行；正式运行将使用相同的参数值。
plugin-page-type-to-confirm = 输入 { $keyword } 以确认
plugin-page-run = 运行 · { $label }
plugin-page-cancel = 取消
plugin-page-needs-install = 此插件会在本机运行程序，需先完成初始化。
plugin-page-installed = 已安装：已针对当前文件执行初始化。
plugin-page-close = 关闭
plugin-fleet-where = 执行范围
plugin-fleet-count = { $count ->
   *[other] { $count } 台服务器
}
plugin-local-lab-container = { $name } 是一个实验容器：本机操作通过 SSH 访问服务器，而该容器没有 SSH。
plugin-run-login-before = 变更前 Crow 无法登录此服务器，因此未执行任何操作：{ $why }
plugin-run-login-after = 变更已执行，但执行后 Crow 无法登录：{ $why }。请通过云服务商控制台重新接入，或恢复快照。

## settings-providers
settings-providers-providers-where-your-servers-live = 云服务商 · 服务器托管平台
settings-providers-set-up = 已配置 { $configured }/{ $count }
settings-providers-import-instances = 导入实例
settings-providers-provision-instance = 创建实例
settings-providers-tokens-cant-be-saved-right = 当前无法保存令牌：{ $why }。
settings-providers-no-cloud-provider-plugin-is = 未开启任何云服务商插件。请在「设置 → 插件」中开启 AWS、Linode 或 UpCloud 以连接账号。
settings-providers-connect-the-cloud-accounts-your = 连接托管您服务器的云账号。Crow 可从中读取实例列表，并在云服务商支持时直接于 SSH 之外控制服务器电源及创建快照。令牌经加密后存储在 Crow 的保险库中：其加密密钥由系统密钥环（Keychain、Secret Service）保管，或在启用保险库密码时由该密码锁定。令牌通过 curl 的 stdin 传给云服务商，绝不出现在命令行中。
settings-providers-vault-security = 保险库与安全 →
settings-providers-not-set-up = 未配置
settings-providers-testing = 测试中…
settings-providers-connected = 已连接 · { $msg }
settings-providers-saved-not-tested-yet = 已保存 · 尚未测试
settings-providers-checked = 上次检查：{ $short_time }
settings-providers-edit = 编辑
settings-providers-set-up-2 = 配置
settings-providers-provision = 创建
settings-providers-test-connection = 测试连接
settings-providers-click-again-to-remove = 再次点击以移除
settings-providers-remove = 移除
settings-providers-crow-is-open-anyone-at = Crow 当前处于「开放」模式：此会话中的任何人都可使用此令牌关闭服务器电源或创建快照。详见防护状态徽章。
settings-providers-not-saved = 未保存：{ $e }
settings-providers-secret-vault = 密钥 · 保险库
settings-providers-clear = 清除
settings-providers-save-test = 保存并测试
settings-providers-cancel = 取消

## settings-vault-manage
settings-vault-manage-password = 密码
settings-vault-manage-change-password = 更改密码…
settings-vault-manage-go-back-to-open = 切回开放模式…
settings-vault-manage-going-back-to-open-means = 切回「开放」模式意味着：
settings-vault-manage-i-understand-without-the-password = 我已了解：没有密码保护时，以我的身份运行的任何程序都可读取 Crow 的密钥。
settings-vault-manage-change-password-2 = 更改密码
settings-vault-manage-go-open = 设为开放
settings-vault-manage-cancel = 取消

## terminal
terminal-ctrl-shift-t = Ctrl+Shift+T
terminal-ctrl-shift-d = Ctrl+Shift+D
terminal-ctrl-shift-s = Ctrl+Shift+S
terminal-ctrl-shift-w = Ctrl+Shift+W
terminal-enter-renames-esc-cancels-empty = Enter 重命名 · Esc 取消 · 留空则跟随 Shell
terminal-press-enter-to-start-a = { $why } · 按 Enter 启动新会话
terminal-starting = 启动中…
terminal-lines-back-type-to-return = ↑ 已向上滚动 { $scrolled } 行 · 输入即可返回底部
terminal-no-terminals-open-opens-one = 未打开终端。按 { $shortcut } 打开一个终端。

## topology
topology-crow = CROW
topology-server = 服务器
topology-multipass-vm = MULTIPASS 虚拟机
topology-lab-container = 实验容器
topology-container = 容器
topology-ssh-key = SSH 密钥
topology-checking-posture = 正在检查安全态势…
topology-posture-not-checked-yet = 尚未检查安全态势
topology-just-now = 刚刚
topology-min = { $mins } 分钟
topology-all = 全部
topology-at-risk-only-crit-warn = 仅显示风险 · { $crit } 严重 · { $warn } 警告
topology-check-posture = 检查安全态势
topology-reset-view = 重置视图
topology-no-servers-yet-enroll-one = 暂无服务器：请纳管一台服务器，或在「本地实验与虚拟机」中启动一台 Multipass 虚拟机。
topology-ssh = SSH
topology-via-jump-host = 经由跳板机
topology-key-unlocks = 密钥可登录
topology-critical-risk = 严重风险
topology-text = { $count } 项{ $count ->
       *[other] 风险
    }
topology-no-risks-found = 未发现风险
topology-risks = 风险
topology-env-group = 环境 · 分组
topology-host-key = 主机密钥
topology-not-pinned = 未固定
topology-cpu-mem-disk = CPU { $cpu_pct }% · 内存 { $mem_pct }% · 磁盘 { $disk_pct }%
topology-posture = 安全态势
topology-not-checked-yet-check-posture = 尚未检查（点击「检查安全态势」将读取所有可达服务器的状态）。
topology-couldnt-read-needs-root = 无法读取（需要 root 权限）
topology-root-login = root 登录
topology-open-to-all = 对所有网络开放
topology-key = 密钥
topology-private-key = 私钥
topology-not-on-this-machine = 不在本机上
topology-connected-to = 连接至
topology-via-jump = 经由跳板机
topology-open-server = 打开服务器
topology-terminal = 终端
topology-posture-checked-ago-servers = 安全态势检查于 { $mins } 前 · { $count } 台服务器

## users-host-data
users-host-data-cant-read-etc-passwd = 无法读取 /etc/passwd：{ $e }
users-host-data-unnamed-key = 未命名密钥
users-host-data-is-not-a-valid-name = { $name } 不是有效的 { $kind } 名称
users-host-data-the-password-is-empty = 密码不能为空
users-host-data-the-password-cant-contain-line = 密码不能包含换行符
users-host-data-the-password-is-longer-than = 密码长度超过 256 个字符
users-host-data-is-not-an-absolute-shell = { $shell } 不是有效的绝对 Shell 路径
users-host-data-the-full-name-cant-contain = 全名不能包含 ':' 或换行符
users-host-data-the-root-account-cant-be = 不能删除 root 账号
users-host-data-not-a-valid-openssh-public = 不是有效的 OpenSSH 公钥

## users-models
users-models-active = 活跃
users-models-locked = 已锁定
users-models-system = 系统
users-models-all = 全部
users-models-login = 可登录
users-models-sudo = SUDO

## users
users-users = 用户
users-new-user = + 新建用户
users-user = 用户
users-uid = UID
users-groups = 用户组
users-shell = SHELL
users-keys = 密钥
users-status = 状态
users-couldnt-read-accounts = 无法读取账号：{ $e }
users-reading-accounts = 正在读取账号…
users-no-accounts-match-try-all = 没有匹配的账号 — 请尝试切换为「全部」或清除搜索条件
users-select-an-account-to-see = 选择一个账号以查看详情。
users-running = 正在运行：{ $p }…
users-sudo = SUDO
users-root = ROOT
users-account = 账号
users-uid-gid = UID / GID
users-can-log-in = 允许登录
users-no-password-locked = 否 — 密码已锁定
users-no-no-login-shell = 否 — 无登录 Shell
users-primary = { $g }（主组）
users-remove-from-no-sudo = 从 { $group } 移除（取消 SUDO）
users-make-admin-add-to-sudo = 设为管理员：加入 { $group }（SUDO）
users-authorized-ssh-keys = 已授权的 SSH 密钥
users-no-keys-in-ssh-authorized = ~/.ssh/authorized_keys 中暂无密钥。
users-add-key-from-vault = + 从保险库添加密钥
users-login-shell = 登录 SHELL
users-password = 密码
users-locked-no-password-login-setting = 已锁定 — 禁止密码登录（设置新密码将解锁）
users-set-can-log-in-with = 已设置（可使用密码登录）
users-set-with-chpasswd-over-stdin = 通过 stdin 经由 chpasswd 设置；Crow 不会保存密码。
users-set-password = 设置密码
users-cancel = 取消
users-set-password-2 = 设置密码…
users-actions = 操作
users-unlock-password = 解锁密码
users-lock-password = 锁定密码
users-view-passwd-entry = 查看 PASSWD 条目
users-click-again-to-delete = 再次点击以删除 { $username }
users-delete-user = 删除用户

## users-new-user-modal
users-new-user-modal-provision-new-system-user = 创建新系统用户
users-new-user-modal-login-username-posix = 登录用户名（POSIX）
users-new-user-modal-full-name-gecos-metadata = 全名（GECOS 元数据）
users-new-user-modal-password-optional = 密码（可选）
users-new-user-modal-the-passwords-dont-match = 两次输入的密码不一致。
users-new-user-modal-leave-empty-for-key-only = 留空则仅允许密钥登录（之后可在详情面板中添加密钥）。
users-new-user-modal-set-with-chpasswd-over-stdin = 通过 stdin 经由 chpasswd 设置；Crow 不会保存密码。
users-new-user-modal-login-shell = 登录 SHELL
users-new-user-modal-initial-privileges = 初始权限
users-new-user-modal-admin-group = ✓ 管理员（{ $g } 组）
users-new-user-modal-standard-user-click-to-add = 标准用户 · 点击以加入 { $g } 组
users-new-user-modal-supplementary-groups-usermod-ag = 附加用户组（usermod -aG）
users-new-user-modal-create-user-home-directory-home = 创建用户主目录（/home/<username>）并复制默认配置文件
users-new-user-modal-enabled = 已启用
users-new-user-modal-disabled = 已禁用
users-new-user-modal-provision-account = 创建账号

## users-passwd-inspector
users-passwd-inspector-return-to-users = ← 返回用户列表
users-passwd-inspector-account = 账号：{ $uname }
users-passwd-inspector-open-in-config-editor = 在配置编辑器中打开
users-passwd-inspector-raw-7-field-posix-passwd = 原始 7 字段 POSIX PASSWD 记录
users-passwd-inspector-delimiter-colon = 分隔符：':'（冒号）
users-passwd-inspector-exploded-field-anatomy-system-semantics = 字段拆解与系统语义
users-passwd-inspector-switch-passwd-record-to-inspect = 切换要查看的 PASSWD 记录
users-passwd-inspector-login-username = 登录用户名
users-passwd-inspector-password-placeholder = 密码占位符
users-passwd-inspector-indicates-account-password-is-locked = '!' 表示账号密码已锁定，拒绝通过 PAM 或密码登录。
users-passwd-inspector-x-indicates-hashed-passwords-and = 'x' 表示哈希后的密码与盐值存放在 /etc/shadow 中，仅限 root 访问（0640）。
users-passwd-inspector-user-identifier-uid = 用户标识符（UID）
users-passwd-inspector-uid-0-superuser-root-with = UID 0：超级用户（root），拥有不受限制的 Linux 内核权限。
users-passwd-inspector-system-service-uid-reserved-for = 系统服务 UID：保留给隔离运行的后台守护进程与系统服务。
users-passwd-inspector-interactive-login-uid-standard-regular = 交互式登录 UID：普通用户账号通常从 UID 1000 开始分配。
users-passwd-inspector-primary-group-gid = 主用户组（GID）
users-passwd-inspector-primary-numeric-group-id-applied = 应用于此用户所创建的新文件与进程的主数字组 ID，定义在 /etc/group 中。
users-passwd-inspector-gecos-metadata = GECOS 元数据
users-passwd-inspector-empty = （空）
users-passwd-inspector-general-electric-comprehensive-operating-supervisor = General Electric Comprehensive Operating Supervisor 历史遗留字段，用于存放全名、办公室及电话号码等信息。
users-passwd-inspector-home-directory = 主目录
users-passwd-inspector-initial-working-directory-set-upon = 登录会话初始化时设定的初始工作目录，存放 ~/.ssh、~/.config 及各类配置文件。
users-passwd-inspector-login-shell = 登录 SHELL
users-passwd-inspector-prohibits-interactive-terminal-access-daemons = 禁止交互式终端访问。守护进程与服务账号使用 nologin 以实现纵深防御。
users-passwd-inspector-command-interpreter-spawned-upon-login = 登录会话启动时运行的命令解释器（例如 /bin/bash、/bin/zsh、/usr/bin/fish）。
users-passwd-inspector-portion = 第 { $num } 段

## users-ssh-attach-modal
users-ssh-attach-modal-ssh-keychain-attachment = SSH 密钥链关联 · { $uname }
users-ssh-attach-modal-attached = 已关联 { $count } 个
users-ssh-attach-modal-target-file = 目标文件：{ $target_auth_path }
users-ssh-attach-modal-permissions-0600-secure = 权限：0600（安全）
users-ssh-attach-modal-currently-authorized-keys-for-user = 此用户当前已授权的密钥
users-ssh-attach-modal-no-ssh-keys-currently-installed = 此用户当前尚未安装 SSH 密钥，请在下方关联密钥。
users-ssh-attach-modal-revoke = 吊销
users-ssh-attach-modal-select-from-crow-ssh-keychain = 从 Crow SSH 密钥链选择
users-ssh-attach-modal-enrolled-vault-keys = { $count } 个已纳管保险库密钥
users-ssh-attach-modal-no-enrolled-keys-found-in = Crow 保险库中未找到已纳管密钥。请前往「设置 > SSH 密钥」生成或扫描密钥。
users-ssh-attach-modal-attached-2 = ✓ 已关联
users-ssh-attach-modal-attach-key = + 关联密钥

## host-diagnose
host-diagnose-asks-to-approve-each-use = { $agent }（每次使用密钥都会要求批准）
host-diagnose-is-the-ssh-agent-here = 当前的 SSH 代理是 { $agent }，它要求您批准每一个新连接。由于 Crow 在后台建立连接，无人确认的批准请求会表现为超时或拒绝。请在 { $agent } 弹出提示时予以批准，或将 { $agent } 设置为记住对 Crow 的授权。
host-diagnose-for-no-prompts-at-all = 如希望完全免去提示，请将此服务器切换为使用 Crow 自己的密钥（密钥 → 切换服务器密钥）：此后 Crow 将绕开 { $agent }。
host-diagnose-ssh-said = ssh 返回信息
host-diagnose-jump-host = 跳板机 { $j }
host-diagnose-missing-on-this-machine = { $path }（本机不存在）
host-diagnose-your-ssh-agent-ssh-config = 您的 SSH 代理 / ~/.ssh/config
host-diagnose-connected = 已连接
host-diagnose-crow-reaches = Crow 已连通 { $addr }。
host-diagnose-key-tried = 尝试的密钥
host-diagnose-server-accepts = 服务器支持的认证方式
host-diagnose-the-key-file-isnt-on = 密钥文件 { $path } 已不在本机上：请恢复该文件，或将此服务器切换为其他密钥。
host-diagnose-the-server-doesnt-accept-that = 服务器不接受 { $login_user } 使用该密钥：该密钥未写入目标机器的 ~{ $login_user }/.ssh/authorized_keys，或者 sshd 忽略了该文件（权限或 AuthorizedKeysFile 配置问题）。
host-diagnose-the-server-doesnt-offer-key = 服务器完全不支持密钥登录（PubkeyAuthentication no）：Crow 仅支持密钥登录。
host-diagnose-it-accepts-a-password-log = 服务器支持密码登录：使用密码登录一次后，Crow 会自动安装其密钥，且不会保存您的密码。
host-diagnose-login-refused = 登录被拒绝
host-diagnose-answered-but-refused-crows-login = { $addr } 有响应，但拒绝了 Crow 的登录请求。
host-diagnose-presents-now = 当前提供
host-diagnose-cant-fetch-through-a-jump = 无法经由跳板机获取
host-diagnose-host-key-changed = 主机密钥已变更
host-diagnose-presents-a-different-host-key = { $addr } 提供的主机密钥与 Crow 之前信任的不一致。这可能是因为服务器重装或重新生成了密钥，也可能是中间存在冒充节点。
host-diagnose-dont-trust-the-new-key = 在确认变更原因之前，请勿信任新密钥。
host-diagnose-check-it-on-the-server = 请在服务器本机（控制台或云服务商的 Web Shell）运行 ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub，并与「当前提供」对比。
host-diagnose-host-key-not-trusted = 主机密钥未受信任
host-diagnose-ssh-known-hosts-has-no = ~/.ssh/known_hosts 中没有 { $addr } 的主机密钥，因此 ssh 拒绝连接（严格主机密钥检查）。
host-diagnose-compare-the-fingerprint-with-the = 信任前请先在服务器控制台核对密钥指纹。
host-diagnose-this-server-is-behind-a = 此服务器位于跳板机之后，Crow 无法直接获取其密钥：请在服务器上核验后，手动将其添加到 known_hosts。
host-diagnose-once-it-checks-out-trust = 核对无误后，请信任新密钥（需输入服务器名称确认）。
host-diagnose-jump-host-failed = 跳板机连接失败
host-diagnose-the-connection-through-failed-before = 经由 { $j } 的连接在抵达 { $addr } 之前即已失败。
host-diagnose-open-in-crow-if-its = 请在 Crow 中打开 { $j }：如果它同样不可达，请先修复跳板机连接。
host-diagnose-check-the-jump-host-can = 请检查跳板机能否连通此服务器的地址与端口。
host-diagnose-name-not-found = 无法解析主机名
host-diagnose-doesnt-resolve-to-an-address = 本机无法将 { $host } 解析为 IP 地址。
host-diagnose-check-the-spelling-or-use = 请检查拼写，或直接使用 IP 地址。
host-diagnose-a-vpn-or-private-dns = 内部域名可能需要连接 VPN 或配置私有 DNS。
host-diagnose-connection-refused = 连接被拒绝
host-diagnose-answered-but-nothing-accepts-connections = { $host } 有响应，但端口 { $server } 上没有任何服务接受连接。
host-diagnose-a-firewall-rejecting-the-port = 防火墙主动拒绝该端口时也会出现相同表现。
host-diagnose-timed-out = 连接超时
host-diagnose-didnt-answer-at-all = { $host } 完全没有响应。
host-diagnose-the-server-may-be-off = 服务器可能已关机或正在重启，请前往云服务商处查看状态。
host-diagnose-a-firewall-dropping-the-port = 防火墙丢弃该端口流量或地址填写错误也会导致同样现象。
host-diagnose-no-route = 无可用路由
host-diagnose-this-machine-has-no-route = 本机没有通往 { $host } 的路由。
host-diagnose-check-your-network-vpn-or = 请检查您的网络、VPN 或目标地址。
host-diagnose-unreachable = 无法连接
host-diagnose-crow-couldnt-open-a-connection = Crow 无法建立到 { $addr } 的连接。
host-diagnose-try-again-if-it-persists = 请重试；若问题持续，请在终端中直接 ssh 连接以查看完整错误信息。
host-diagnose-direct-probe = 直接探测
host-diagnose-no-ssh-banner = 无 SSH 欢迎标语
host-diagnose-no-answer = 无响应
host-diagnose-port-open-ms = 端口开放（{ $p }ms）· { $p2 }

## host-ssh
host-ssh-connected = 已连接
host-ssh-auth-failed = 认证失败
host-ssh-host-key = 主机密钥
host-ssh-unreachable = 无法连接
host-ssh-1password = 1Password
host-ssh-secretive = Secretive
host-ssh-login-failed = 登录失败
host-ssh-isnt-a-private-folder-of = { $dir } 不是当前用户的私有目录
host-ssh-the-bastions-loop-back-to = 跳板机配置形成环路并返回至 { $id }：请在设置中修正其中一台的跳板机配置
host-ssh-more-than-bastions-deep = 跳板机层级超过 { $max_hops } 层
host-ssh-its-bastion-is-no-longer = 其跳板机（{ $id }）已不在服务器群中
host-ssh-bastion-has-an-invalid-address = 跳板机 { $name } 的地址无效
host-ssh-bastion-logs-in-with-a = 跳板机 { $name } 使用密码登录；Crow 仅支持通过密钥经由跳板机连接
host-ssh-bastion-s-key-has-no = 跳板机 { $name } 的密钥缺少私钥文件
host-ssh-no-bastion = 无跳板机
host-ssh-holds-a-which-ssh-would = { $bad } 包含 '%'，ssh 会将其解析为占位符
host-ssh-the-server-directory-is-busy = 服务器目录正忙
host-ssh-the-bastion = 跳板机
host-ssh-bastion-cant-reach = 跳板机 { $via } 无法连通 { $target }：{ $why }
host-ssh-bastion-refused-crows-key = 跳板机 { $name } 拒绝了 Crow 的密钥：{ $line }
host-ssh-bastion = 跳板机 { $name }：{ $line }
host-ssh-this-server-is-set-to = 此服务器当前配置为密码登录；Crow 使用密钥连接，需先通过密码安装一次密钥。
host-ssh-the-enrolled-key-for-this = 此服务器已纳管的密钥缺少私钥文件
host-ssh-invalid-host-address = 无效的主机地址 { $host }
host-ssh-via = {" "}经由 { $name }
host-ssh-bastion-2 = 跳板机 { $name }：{" "}
host-ssh-bastion-refused-crows-key-2 = 跳板机 { $name } 拒绝了 Crow 的密钥：{ $d }
host-ssh-ssh-failed = ssh 执行失败

## security-hardening
security-hardening-root-can-log-in-over = root 可通过密码经 SSH 登录（PermitRootLogin yes）
security-hardening-root-can-log-in-over-2 = root 可通过密钥经 SSH 登录（PermitRootLogin { $v }）
security-hardening-no-firewall-filters-incoming-traffic = 无防火墙过滤入站流量
security-hardening-no-firewall-and-open-to = 无防火墙，且{ $count ->
       *[other] 端口
    } { $p } 对所有网络开放
security-hardening-permitrootlogin-prohibit-password-crow-logs = PermitRootLogin prohibit-password（Crow 以 root 身份通过密钥登录，因此不设为 "no"）
security-hardening-permitrootlogin-prohibit-password = PermitRootLogin prohibit-password
security-hardening-permitrootlogin-no = PermitRootLogin no
security-hardening-passwordauthentication-no-once-a-key = PasswordAuthentication no（在验证密钥登录可用后生效）
security-hardening-and-the-listening = {" "}以及正在监听的{ $count ->
       *[other] 端口
    } { $p }
security-hardening-crow-logs-in-to-this = ✕ Crow 以 root 身份登录此服务器：设为 PermitRootLogin no 会将 Crow 锁定在外。未做任何更改。
security-hardening-a-fresh-key-login-works = ✓ 新的密钥登录测试成功。
security-hardening-this-sshd-config-doesnt-include = ✕ 当前 sshd_config 未包含 sshd_config.d，因此独立配置片段不会生效。未做任何更改；请改为在 sshd_config 面板中设置 PermitRootLogin。
security-hardening-and-reloaded-sshd = {" "}并重新加载了 sshd
security-hardening-undo-didnt-finish-remove-by = ⚠ 撤销未完成：请手动删除 { $root_dropin } 并重新加载 sshd。
security-hardening-wrote = ✓ 已写入 { $root_dropin }。
security-hardening-sshd-rejected-the-change = ✕ sshd 拒绝了此更改：{ $e }
security-hardening-sshd-t-accepts-it = ✓ sshd -t 校验通过。
security-hardening-sshd-will-use-permitrootlogin = ✓ sshd 将使用 PermitRootLogin { $value }。
security-hardening-something-earlier-in-the-config = ✕ 配置中更靠前的位置仍设置了 PermitRootLogin（{ $other }）。
security-hardening-couldnt-check-the-result = ✕ 无法检查结果：{ $e }
security-hardening-couldnt-reload-sshd = ✕ 无法重新加载 sshd：{ $e }
security-hardening-reloaded-sshd = ✓ 已重新加载 sshd。
security-hardening-a-fresh-key-login-failed = ✕ 重新加载后新的密钥登录测试失败（{ $e }）。
security-hardening-a-fresh-key-login-still = ✓ 新的密钥登录仍然正常。当前 PermitRootLogin 为 { $value }。
security-hardening-a-fresh-key-login-doesnt-2 = ✕ 新的密钥登录测试未通过（{ $e }）。未做任何更改。
security-hardening-neither-ufw-nor-firewalld-is = ✕ 未安装 ufw 或 firewalld。请先安装其中一个（apt install ufw 或 dnf install firewalld），然后重试。未做任何更改。
security-hardening-undone = ↺ 已撤销：{ $off }。
security-hardening-undo-didnt-finish-run-by = ⚠ 撤销未完成：请手动运行 { $off }。
security-hardening-a-fresh-key-login-failed-2 = ✕ 开启防火墙后新的密钥登录测试失败（{ $e }）。
security-hardening-a-fresh-key-login-still-2 = ✓ 新的密钥登录仍然正常。{ $tool } 已开启，已放行 { $ports }。
security-hardening-turn-a-firewall-on-that = 开启防火墙并放行 SSH{ $p }
security-hardening-undone-removed = ↺ 已撤销：已移除 { $root_dropin }{ $reload }。

## security-stance
security-stance-open = 开放
security-stance-locked = 锁定
security-stance-secrets-provider-tokens-ai-keys = 密钥（云服务商令牌、AI 密钥）经加密后保存在 crow.db 中，因此直接复制文件或备份不会泄露其内容。
security-stance-tokens-never-appear-on-a = 令牌绝不会出现在命令行或日志中。
security-stance-everything-open-protects = 包含「开放」模式的全部保护。
security-stance-nobody-can-open-crow-or = 没有您的密码和 2FA 验证码就无法打开 Crow。所有密钥均使用您的密码加密，因此即使复制了保险库文件，没有密码也毫无用处。2FA 验证码用于保护打开 Crow 的操作，而非加密文件本身。
security-stance-the-key-is-wiped-from = Crow 锁定时会从内存中擦除加密密钥。
security-stance-anyone-at-your-unlocked-computer = 任何能接触您未锁定电脑的人都可以打开 Crow 并使用其中的全部功能。
security-stance-any-program-running-as-you = 在您登录期间，以您身份运行的任何程序都可向系统密钥环请求 Crow 的密钥（您的系统登录会自动解锁密钥环），进而读取所有密钥内容。
security-stance-provider-tokens-can-power-servers = 云服务商令牌可执行关闭服务器电源与创建快照等操作；拥有您当前会话的人即拥有这些权限。
security-stance-crows-ssh-keys-in-ssh = Crow 在 ~/.ssh 中保存的 SSH 密钥并未由 Crow 加密：除非设置了密码短语，否则以您身份运行的任何程序都可使用它们连接您的服务器。
security-stance-while-crow-is-unlocked-anyone = 在 Crow 处于解锁状态期间，任何使用您电脑的人都可操作它，直至自动锁定触发。
security-stance-crows-ssh-keys-in-ssh-2 = Crow 在 ~/.ssh 中保存的 SSH 密钥并未由 Crow 加密：除非设置了密码短语，否则无论 Crow 是否锁定，以您身份运行的任何程序都可使用它们。
security-stance-your-server-list-settings-and = 无论处于哪种防护状态，您的服务器列表、设置和变更历史均不加密。
security-stance-nothing-to-type-nothing-to = 无需输入密码，也无需担心遗忘；但上述风险便是这份便捷的代价。
security-stance-you-unlock-crow-with-your = 每次启动或自动锁定后，您都需要使用密码和 2FA 验证码解锁 Crow。
security-stance-lose-the-password-or-the = 一旦丢失密码或验证器，已存储的密钥将永久无法找回，不提供重置或恢复途径。
security-stance-ai-api-keys-are-still = AI API 密钥目前仍以明文保存（来自旧版 Crow）。只要加密密钥就绪，它们就会立即迁移至保险库。
security-stance-no-os-keyring-is-available = 无可用的系统密钥环（{ $why }），因此 Crow 完全无法存储密钥。请切换至「锁定」模式以进行存储。
security-stance-provider-can-power-servers-or = { $action_capable_accounts } 个云服务商{ $action_capable_accounts ->
       *[other] 账号
    }可执行服务器电源操作或创建快照，当前会话中的任何人都可使用。
security-stance-auto-lock-is-off-once = 自动锁定已关闭：一旦解锁，Crow 将保持解锁状态，直至您手动锁定或退出。
security-stance-auto-lock-is-minutes-an = 自动锁定时间为 { $auto_lock_minutes } 分钟：无人值守且处于解锁状态的 Crow 将在此时长内保持可用。

## security-sshd-passwords
security-sshd-passwords-a-fresh-key-login-works = ✓ 新的密钥登录测试通过。
security-sshd-passwords-password-login-is-already-off = ✓ 密码登录已关闭，无需操作。
security-sshd-passwords-this-sshd-config-doesnt-include = ✕ 此 sshd_config 未包含 sshd_config.d，因此独立配置片段不会生效。未做任何更改；请改为在 sshd_config 配置页中将 PasswordAuthentication 设为 no。
security-sshd-passwords-and-reloaded-sshd = ，并已重新加载 sshd
security-sshd-passwords-undo-didnt-finish-remove-by = ⚠ 撤销未完成：请手动移除 { $dropin } 并重新加载 sshd。
security-sshd-passwords-wrote = ✓ 已写入 { $dropin }。
security-sshd-passwords-sshd-rejected-the-change = ✕ sshd 拒绝了此更改：{ $e }
security-sshd-passwords-sshd-t-accepts-it = ✓ sshd -t 校验通过。
security-sshd-passwords-sshd-will-refuse-passwords = ✓ sshd 将拒绝密码登录。
security-sshd-passwords-set-in = （设置于：{ $who }）
security-sshd-passwords-couldnt-check-the-result = ✕ 无法检查结果：{ $e }
security-sshd-passwords-couldnt-reload-sshd = ✕ 无法重新加载 sshd：{ $e }
security-sshd-passwords-reloaded-sshd = ✓ 已重新加载 sshd。
security-sshd-passwords-a-fresh-key-login-failed = ✕ 重新加载后，新的密钥登录测试失败（{ $e }）。
security-sshd-passwords-a-fresh-key-login-still = ✓ 新的密钥登录仍然正常。密码登录已关闭。
security-sshd-passwords-undone-removed = ↺ 已撤销：已移除 { $dropin }{ $reload }。
security-sshd-passwords-something-else-still-turns-password = ✕ 仍有其他配置启用了密码登录{ $who }。

## security-host-keys
security-host-keys-this-server-uses-host-certificates = 此服务器使用主机证书；请通过签发它们的 CA 进行轮换
security-host-keys-couldnt-read-sshds-settings = 无法读取 sshd 设置：{ $e }
security-host-keys-couldnt-generate-new-keys = 无法生成新密钥：{ $e }
security-host-keys-none-of-sshds-host-keys = 磁盘上不存在任何 sshd 主机密钥
security-host-keys-the-server-returned-a-public = 服务器返回了 Crow 无法读取的公钥；未做任何更改
security-host-keys-the-new-keys-werent-put = 新密钥未能部署到位：{ $e }
security-host-keys-rolled-back-the-old-host = { $why }。已回滚：旧主机密钥已恢复，known_hosts 保持原样。
security-host-keys-server = 服务器：{ $e }
security-host-keys-known-hosts-couldnt-be-updated = 无法更新 known_hosts（{ $e }）
security-host-keys-a-fresh-login-with-the = 使用新密钥的登录测试失败（{ $e }）
security-host-keys-rollback-didnt-finish-the-old = { $why }。回滚未完成（{ $r }{ $l }）；旧密钥保留在服务器的 { $backup } 中。

## security-osv
security-osv-osv-answered-with-something-unexpected = OSV 返回了意外的响应：{ $e }
security-osv-an-unknown-os = 未知操作系统
security-osv-cve-lookup-covers-debian-and = CVE 查询仅支持 Debian 和 Ubuntu；此服务器运行的是 { $report }

## security-sessions
security-sessions-crow-couldnt-find-its-own = Crow 在 sshd 中找不到自身的连接，因此未终止任何会话
security-sessions-no-other-ssh-logins = 没有其他 SSH 登录会话
security-sessions-ended-other-ssh = 已终止 { $count } 个其他 SSH { $count ->
       *[other] 登录会话
    }：{ $who }

## lab-multipass
lab-multipass-install-multipass-with-homebrew = 通过 Homebrew 安装 Multipass
lab-multipass-install-multipass-from-canonical = 从 Canonical 安装 Multipass
lab-multipass-multipass-ships-as-a-snap = Multipass 以 snap 形式分发；请将 snapd 添加到系统镜像后重启
lab-multipass-multipass-ships-as-a-snap-2 = Multipass 以 snap 形式分发；请使用包管理器安装 snapd
lab-multipass-start-snapd = 启动 snapd
lab-multipass-install-multipass = 安装 Multipass
lab-multipass-let-multipasss-dns-server-find = 让 Multipass 的 DNS 服务器能够找到 nobody 用户（此系统的系统用户位于 /usr/lib）
lab-multipass-let-vms-get-an-address = 允许虚拟机获取 IP 地址：firewalld 拦截了 Multipass 私有网桥上的 DHCP 和 DNS
lab-multipass-restart-the-multipass-daemon = 重启 Multipass 守护进程
lab-multipass-the-daemon-didnt-answer = 守护进程无响应
lab-multipass-a-vm-name-is-a = { $name }：虚拟机名称必须以字母开头，后续可包含字母、数字和连字符（不能以连字符结尾）
lab-multipass-a-vm-needs-at-least = 虚拟机至少需要 1 个 CPU、1 GB 内存和 5 GB 磁盘空间
lab-multipass-isnt-an-image-name-multipass = { $image } 不是 Multipass 识别的镜像名称
lab-multipass-crows-public-key-isnt-a = Crow 的公钥不是有效的 OpenSSH 密钥
lab-multipass-couldnt-pass-the-cloud-init = 无法传递 cloud-init 配置：{ $e }
lab-multipass-unexpected-multipass-list-output = 意外的 `multipass list` 输出：{ $e }
lab-multipass-unexpected-multipass-info-output = 意外的 `multipass info` 输出：{ $e }
lab-multipass-has-no-ssh-host-keys = { $name } 尚无 SSH 主机密钥；是否仍在启动中？
lab-multipass-not-a-valid-openssh-public = 不是有效的 OpenSSH 公钥
lab-multipass-start = 启动
lab-multipass-stop = 停止
lab-multipass-restart = 重启
lab-multipass-suspend = 挂起
lab-multipass-delete-for-good = 永久删除
lab-multipass-not-running-yet = 尚未运行
lab-multipass-no-address-yet = 尚未获取地址
lab-multipass-state = 状态 { $state }
lab-multipass-didnt-come-up-in-s = { $name } 在 { $as_secs } 秒内未启动完成（{ $last }）
lab-multipass-no-host-keys-to-pin = 没有可固定的主机密钥
lab-multipass-couldnt-write-ssh-known-hosts = 无法写入 ~/.ssh/known_hosts：{ $e }
lab-multipass-waiting-for-an-address-and = 正在等待 IP 地址和主机密钥
lab-multipass-pinning-host-keys-for = 正在为 { $address } 固定主机密钥
lab-multipass-logging-in-as-ubuntu-with = 正在使用 Crow 的密钥以 ubuntu 身份登录
lab-multipass-reading-its-facts = 正在读取主机信息
lab-multipass-adding-crows-key-to = 正在将 Crow 的密钥添加到 { $name }

## lab
lab-distrobox = Distrobox
lab-podman = Podman
lab-multipass = Multipass
lab-docker = Docker

## journal
journal-emerg = 紧急
journal-alert = 警报
journal-notice = 通知
journal-debug = 调试
journal-live = 实时
journal-all-time = 全部时间
journal-this-boot = 本次启动
journal-previous-boot = 上次启动
journal-just-now = 刚刚
journal-s-ago = { $diff } 秒前
journal-m-ago = { $diff } 分钟前
journal-h-ago = { $diff } 小时前
journal-d-ago = { $diff } 天前

## dr
dr-min = { $s } 分钟
dr-days = { $s } 天
dr-no-backup-found-at = 在 { $path } 未找到备份
dr-last-ran = ，上次运行于 { $last }
dr-not-found = 未找到
dr-exists = { $p } 存在
dr-isnt-there-the-plan-may = { $p } 不存在：容灾计划可能已过期
dr-config-pinned-as-baselines-rebuildable = 已将 { $baselines } 个配置{ $baselines ->
       *[other] 文件
    }固定为基线（可从 Crow 重建）
dr-no-config-file-pinned-as = 尚未将任何配置文件固定为基线：请固定重建所需的配置文件
dr-can-snapshot-it-danger-zone = { $p } 可对其进行快照（危险操作区 → 快照）
dr-the-plan-names-no-backups = 计划中未指定任何备份
dr-is-active = { $t } 处于活动状态{ $last }
dr-isnt-running-backups-wont-be = { $t } 未在运行（{ $state }）：将不会执行备份

## patching
patching-security-updates = 安全更新
patching-all-updates = 全部更新
patching-s-package-index-was-never = 从未下载过 { $manager } 的软件包索引，因此无法得知待安装更新：请先在该主机运行 `{ $manager } update`
patching-nothing-to-upgrade = 无可升级的软件包
patching-isnt-a-package-name = { $bad } 不是有效的软件包名
patching-no-package-manager-crow-knows = 未检测到 Crow 支持的包管理器（apt、dnf、apk）
patching-isnt-a-package-manager-crow = { $other } 不是 Crow 可用于打补丁的包管理器
patching-upgraded = 已升级 { $count } 项
patching-still-pending = ，仍有 { $count } 项待处理（{ $still_pending }）
patching-reboot-required = {" "}· 需要重启
patching-failed-exit = { $manager } 执行失败（退出码 { $status }）：{ $last_lines }
patching-a-window-looks-like-sun = 维护窗口格式如 "Sun 02-05" 或 "Mon-Fri 22-06"
patching-isnt-a-day = { $a } 不是有效的星期名称
patching-isnt-a-day-2 = { $b } 不是有效的星期名称
patching-isnt-a-day-3 = { $part } 不是有效的星期名称
patching-no-days-in-the-window = 维护窗口中未包含任何日期
patching-hours-look-like-02-05 = 时间段格式应如 02-05
patching-hours-are-0-to-24 = 小时范围应为 0 到 24
patching-the-windows-start-and-end = 维护窗口的开始和结束小时相同
patching-outside-s-maintenance-window = 不在 { $group } 的维护窗口内（{ $describe }）
patching-no-systemd-to-wait-for = 没有可等待的 systemd
patching-services-up = 服务已就绪（{ $state }）
patching-came-back-but-systemd-was = 主机已恢复，但 { $as_secs } 秒后 systemd 仍在启动中
patching-came-back-but-failed = 主机已恢复，但有{ $count ->
        [one] 一个单元
       *[other] 多个单元
    }失败：{ $units }

## certs
certs-certbots-timer-isnt-running-certificates = certbot 定时器未运行（{ $t }）：证书不会自动续期
certs-certbots-last-renewal-failed = certbot 上次续期失败：{ $last }
certs-exit = 退出码 { $status }：{ $stderr }
certs-isnt-a-certificate-name = ✕ { $name } 不是有效的证书名称。
certs-dry-run-passed = ✓ 试运行通过：{ $tail }
certs-the-dry-run-failed-so = ✕ 试运行失败，因此未续期任何证书：{ $e }
certs-not-due-yet-certbot-renews = = 尚未到期：certbot 会在到期前 30 天内续期，且 Let's Encrypt 对证书签发频率有限制。
certs-renewed = ✓ 已续期：{ $tail }
certs-renewal-failed = ✕ 续期失败：{ $e }
certs-isnt-a-domain = ✕ { $domain } 不是有效的域名。
certs-acme-sh-has-no-dry = · acme.sh 不支持试运行：正在直接续期。
certs-not-due-yet-acme-sh = = 尚未到期（acme.sh 会在签发 60 天后续期）。
certs-nginx-config-checked-and-reloaded = ✓ nginx 配置已校验并重新加载。
certs-nginx-wasnt-reloaded-it-still = ✕ nginx 未重新加载（{ $e }）：在重新加载前仍会提供旧证书。
certs-apache-config-checked-and-reloaded = ✓ Apache 配置已校验并重新加载。
certs-apache-wasnt-reloaded-it-still = ✕ Apache 未重新加载（{ $e }）：在重新加载前仍会提供旧证书。
certs-the-certificate-now-expires = ✓ 证书当前到期时间为 { $expiry }。
certs-couldnt-re-read-the-certificate = · 无法重新读取证书以确认新的到期时间。

## containers
containers-docker = Docker
containers-podman = Podman

## keys
keys-ed25519-recommended = Ed25519（推荐）
keys-rsa-4096-bit = RSA 4096 位
keys-failed-to-create-destination-directory = 无法创建目标目录“{ $target_dir }”：{ $e }
keys-failed-to-generate-ed25519-key = 生成 Ed25519 密钥失败：{ $e }
keys-failed-to-generate-rsa-4096 = 生成 RSA 4096 密钥失败：{ $e }
keys-failed-to-format-public-key = 格式化公钥失败：{ $e }
keys-failed-to-format-private-key = 格式化私钥失败：{ $e }
keys-the-keys-file-name-cant = 密钥文件名不能包含 /，也不能为 . 或 ..
keys-public-key-file-already-exists = 公钥文件已存在于“{ $pub_path }”
keys-private-key-file-already-exists = 私钥文件已存在于“{ $priv_path }”
keys-failed-to-write-private-key = 无法将私钥写入“{ $priv_path }”：{ $e }
keys-failed-to-write-public-key = 无法将公钥写入“{ $pub_path }”：{ $e }

## keys-deploy
keys-deploy-the-new-key-isnt-an = 新密钥不是有效的 OpenSSH 公钥
keys-deploy-has-no-home-directory-on = { $user } 在服务器上没有主目录
keys-deploy-the-new-key-didnt-log = 新密钥未能登录（{ $e }）；已将其移除且未执行切换

## host-bootstrap
host-bootstrap-is-not-a-valid-host = { $host } 不是有效的主机
host-bootstrap-cant-locate-the-crow-binary = 无法找到用于 askpass 的 Crow 可执行文件：{ $e }
host-bootstrap-couldnt-run-ssh = 无法运行 ssh：{ $version }
host-bootstrap-askpass-socket = askpass 套接字：{ $e }
host-bootstrap-the-key-install-script-didnt = 密钥安装脚本未完成：{ $stderr }
host-bootstrap-installing-the-key-failed = 安装密钥失败：{ $stderr }
host-bootstrap-timed-out-logging-in-with = 密码登录超时

## topology
topology-its-health-check-fails = 健康检查失败
topology-stopped-with-an-error = 因错误而停止：{ $status }
topology-restarted-times = 已重启 { $n } 次
topology-port-published-to-every-network = 端口 { $host_port }（→ { $container }）已暴露到所有网络
topology-dsa-key-broken-and-refused = DSA 密钥：已不安全，且被当前 OpenSSH 拒绝
topology-rsa-bit-under-the-3072 = RSA { $bits } 位：低于当前建议的 3072 位标准
topology-crow-2 = Crow
topology-this-machine = 本机
topology-host-key-not-pinned-crow = 主机密钥未固定：Crow 从未记录过此服务器应使用的密钥
topology-crow-logs-in-with-a = Crow 使用密码而非密钥登录
topology-jump-host-for-servers-if = { $n } 台服务器的跳板机：若其离线，Crow 将无法访问这些服务器
topology-servers = 服务器
topology-days-old-past-the-day = 已使用 { $days } 天：超过 { $key_max_age_days } 天的建议轮换周期
topology-no-private-key-file-recorded = 本机未记录对应的私钥文件
topology-keys = 密钥

## team
team-restart-services = 重启服务
team-edit-configs = 编辑配置
team-fleet-runs = 服务器群批量执行
team-users-firewall = 用户与防火墙
team-ssh-keys = SSH 密钥
team-vault-settings = 保险库与设置
team-viewer = 查看者
team-operator = 操作员
team-admin = 管理员
team-the-whole-fleet = 整个服务器群
team-text = { $count ->
       *[other] 分组
    } { $g }
team-sign-in-first-this-crow = 请先登录：此 Crow 实例已启用团队管理
team-is-a-needs-a-role = { $name } 是{ $name2 }：“{ $label }”需要具有允许“{ $label }”权限的角色
team-isnt-in-s-scope = { $name } 不在 { $name2 } 的权限范围内（{ $describe }）
team-a-passphrase-needs-at-least = 口令至少需要 8 个字符

## update
update-this-crow-runs-from-rather = 当前 Crow 从 { $exe } 运行，而非已安装的 Crow.app，因此不会替换
update-no-home-directory = 无主目录
update-this-crow-runs-from-rather-2 = 当前 Crow 从 { $exe } 运行，而非已安装的 { $installed }，因此不会替换（请改为从源码更新构建）
update-theres-no-release-build-for = 当前平台没有可用的发行版构建
update-has-no = { $tag } 中不包含 { $name }
update-has-no-provenance-intoto-jsonl = { $tag } 缺少构建溯源证明（.intoto.jsonl），因此无法验证
update-installing-updates-needs-slsa-verifier = 安装更新需要 slsa-verifier（github.com/slsa-framework/slsa-verifier）来校验发行版的签名溯源证明，但 PATH 中未找到该工具。未安装任何内容
update-verification-failed = 验证失败
update-crow-is-installed-verified-restart = Crow { $version } 已安装（验证通过）。请重启 Crow 以使用新版本。
update-couldnt-move-the-old-crow = 无法移开旧版 Crow.app：{ $e }
update-the-release-didnt-verify-so = 发行版验证未通过，未安装任何内容：{ $from_utf8_lossy }

## providers
providers-isnt-compiled-into-this-build = 此构建未编译包含 { $plugin }
providers-required = { $names } { $count ->
       *[other] 为必填项
    }
providers-provider-secrets-are-only-stored = 云服务商密钥仅以加密形式存储，当前没有可用的加密密钥
providers-the-stored-isnt-text = 已存储的 { $field } 不是文本
providers-cant-power-instances = { $name } 不支持控制实例电源
providers-accepted-boot = { $name } 已接受请求：启动 { $id }
providers-accepted-reboot = { $name } 已接受请求：重启 { $id }
providers-accepted-shut-down = { $name } 已接受请求：关闭 { $id }
providers-cant-take-snapshots = { $name } 不支持创建快照
providers-snapshot-started-for = { $name } 已开始为 { $id2 } 创建快照 { $id }（{ $status }）

## incident
incident-alert = 告警
incident-resolved = 已解决
incident-change = 变更
incident-check = 检查
incident-log = 日志

## config-push
config-push-removed-it-didnt-exist-before = 已移除（此前不存在）
config-push-removed-with-none-of-it = 已连同 { $created_dirs } 一并移除（此前均不存在）
config-push-couldnt-read = 无法读取 { $path }：{ $e }
config-push-already-matches-the-baseline = 已与基线一致
config-push-not-written = 未写入：{ $e }
config-push-not-written-the-hosts-validator = 未写入：主机的校验器拒绝了该基线：{ $e }
config-push-the-vault-is-busy = 保险库正忙
config-push-written = 已写入（{ $differences } 处{ $differences ->
       *[other] 差异
    }）
config-push-history-not-recorded = { $what }；历史记录未保存：{ $e }

## config-drift
config-drift-missing = 缺失：{ $r }
config-drift-extra = 多余：{ $r }
config-drift-same-lines-in-a-different = 内容相同但行顺序不同（此文件对顺序敏感）
config-drift-differs-from-the-baseline-only = 与基线存在差异（仅保留了哈希值，Crow 无法指出具体差异）
config-drift-group = { $scope } 分组
config-drift-more = {" "}（另有 { $d } 处）
config-drift-drifted-from-the-baseline = { $path } 偏离了 { $scope } 基线：{ $first }{ $more }

## metrics-certs
metrics-certs-certificate-for = { $name } 的证书
metrics-certs-expired-day-ago = 已过期 { $d } { $d ->
       *[other] 天
    }
metrics-certs-expires-today = 今天到期
metrics-certs-expires-tomorrow = 明天到期
metrics-certs-expires-in-days = 将在 { $d } 天后到期

## host-reboot
host-reboot-not-rebooted-couldnt-read-the = 未重启：无法预先读取启动标记：{ $e }
host-reboot-back-after-s = { $as_secs } 秒后恢复在线
host-reboot-the-reboot-request-failed-and = 重启请求失败（{ $e }），服务器未重启
host-reboot-not-back-after-s = { $as_secs } 秒后仍未恢复在线

## rollout
rollout-couldnt-run-it-exit = 无法执行（退出码 { $status }）：{ $last_lines }
rollout-done-no-output = 已完成（无输出）
rollout-ended-without-an-exit-code = 结束时无退出码：{ $tail }
rollout-exit = 退出码 { $n }：{ $tail }

## people
people-no-comment = 无备注
people-crow-logs-in-to-as = Crow 正以 { $user } 身份登录 { $server }：移除该账号会导致 Crow 被锁在外面
people-root-isnt-offboarded-turn-off = 不能停用 root 账号：请改为在“安全加固”中关闭 root 的 SSH 登录
people-no-account-on = { $server } 上不存在 { $user } 账号
people-its-the-key-crow-logs = 这是 Crow 用于登录 { $server } 的密钥：请先为 Crow 切换其他密钥（密钥 → 切换）
people-not-on = 不在 { $server } 上
people-that-isnt-an-openssh-public = 这不是有效的 OpenSSH 公钥（格式应为 ssh-ed25519 AAAA… 备注）

## terminal-session
terminal-session-session-ended = 会话已结束
terminal-session-session-ended-exit-status = 会话已结束（退出码 { $code }）
terminal-session-session-ended-killed-by-a = 会话已结束（被信号终止）

## geoip
geoip-the-geoip-database-couldnt-be = 无法读取 GeoIP 数据库：{ $e }
geoip-the-geoip-database-has-no = GeoIP 数据库中不含国家/地区数据
geoip-no-data-directory = 无数据目录
geoip-bad-database-path = 数据库路径无效
geoip-the-geoip-database-couldnt-be-2 = 无法下载 GeoIP 数据库（{ $last }）

## appearance
appearance-isnt-a-picture-crow-can = { $source } 不是 Crow 可读取的图片：{ $e }
appearance-cant-create = 无法创建 { $dir }：{ $e }
appearance-cant-save = 无法保存 { $dest }：{ $e }
appearance-cant-read = 无法读取 { $stored }：{ $e }
appearance-cant-save-2 = 无法保存 { $cached }：{ $e }

## vault
vault-the-vault-is-locked = 保险库已锁定
vault-still-reading-the-os-keyring = 正在读取系统密钥环，请稍后重试
vault-no-os-keyring-is-available = 没有可用的系统密钥环来存放加密密钥（{ $why }）；请改为在“保险库与安全”中开启保险库密码
vault-db-lock-poisoned = 数据库锁已损坏

## security-hardening
security-hardening-isnt-a-setting-crow-applies = ✕ { $value } 不是 Crow 支持应用的设置。
security-hardening-couldnt-read-sshd-config-nothing = ✕ 无法读取 sshd_config：{ $e }。未做任何更改。
security-hardening-couldnt-write-nothing-was-changed = ✕ 无法写入 { $root_dropin }：{ $e }。未做任何更改。

## security-sshd-passwords
security-sshd-passwords-a-fresh-key-login-doesnt-2 = ✕ 新的密钥登录测试未通过（{ $e }）。未做任何更改：此时关闭密码登录可能会导致您被锁在外面。
security-sshd-passwords-couldnt-read-sshds-settings-nothing = ✕ 无法读取 sshd 设置：{ $e }。未做任何更改。
security-sshd-passwords-couldnt-create-etc-ssh-sshd-2 = ✕ 无法创建 /etc/ssh/sshd_config.d：{ $e }。未做任何更改。
security-sshd-passwords-couldnt-write-nothing-was-changed = ✕ 无法写入 { $dropin }：{ $e }。未做任何更改。

## host-diagnose
host-diagnose-sshd-may-be-stopped-or = sshd 可能已停止，或正在其他端口监听。

## security-hardening
security-hardening-sshd-accepts-passwords-passwordauthentication-yes = sshd 允许密码登录（PasswordAuthentication yes）

## lab-multipass
lab-multipass-multipass-launch-didnt-finish-in = multipass launch 未在 { $launch } 分钟内完成
lab-multipass-multipass-launch-failed = multipass launch 失败（{ $status }）
lab-multipass-multipass-failed = multipass 执行失败

## dr
dr-last-backup-is-old-more = 上次备份 { $name } 已距今 { $age }：超过 { $rpo_minutes } 分钟的 RPO 要求
dr-last-backup-is-old = 上次备份 { $name } 已距今 { $age }

## certs
certs-certbot-is-installed-but-nothing = 已安装 certbot 但没有任何任务运行它（无定时器、无 cron）：证书不会自动续期
certs-acme-sh-is-installed-but = 已安装 acme.sh 但缺少其 cron 任务：证书不会自动续期

## team
team-env = 环境变量 { $e }

## Settings → Personalisation → Language
app-clock-local = 本地
app-clock-search-placeholder = 搜索：Tokyo、New York、Europe/…
app-language-couldnt-load = 无法加载 { $code } 语言包，Crow 当前以英文显示：{ $e }
app-language-couldnt-create = 无法创建 { $path }：{ $e }
app-language-template-written = 已将英文模板写入 { $path }。请将其重命名为目标语言代码（如 es.ftl、ja.ftl），翻译每个 = 后的文本，然后点击“重新加载”。
app-language-template-not-written = 模板写入失败：{ $e }
settings-time-zones-title = 时区
settings-time-zones-about = 标题栏会先显示您的时间，再显示服务器时间：服务器时间超前时呈绿色，滞后时呈红色。可在标题栏时钟中选择时区，Crow 会记住您的选择。
settings-time-zones-this-computer = 本机时区
settings-time-zones-unknown = 未知时区
settings-time-zones-none-yet = 尚未添加自定义时区：在下方搜索即可添加。
settings-time-zones-add = 添加时区
settings-time-zones-no-match = 没有与“{ $query }”匹配的时区。
settings-language-title = 语言
settings-language-about = Crow 界面的显示语言。语言包是您创建或下载的 .ftl 文件，存放在 { $folder } 中。系统会与英文逐条校验：缺失或有误的条目将以英文显示。
settings-language-open-folder = 打开语言目录
settings-language-export-template = 导出英文模板
settings-language-reload = 重新加载
settings-language-complete = 完整
settings-language-coverage = { $percent }% · 缺失 { $missing } 条
settings-language-by = 作者：{ $author }
settings-language-refused = 已拒绝 { $count ->
       *[other] { $count } 条消息
    }（{ $errors } 处语法错误），{ $count ->
       *[other] 将以英文显示
    }：
settings-language-more = …以及另外 { $count } 项

## Converted by hand
fleet-rollouts-as-root-sudo = 以 root 身份（通过 sudo -n）
users-new-user-modal-executes-under-sudo = 在 sudo 下执行 useradd 与 usermod -aG
fleet-overview-host-count = · { $count ->
       *[other] { $count } 台主机
    }
settings-clankers-all-time = 累计 { $count } 次

app-configs-value-placeholder = 值
fleet-alert-lines-down-now = { $reason } · 若下次检查仍离线将触发告警
fleet-alert-lines-now = 当前
fleet-alert-lines-resolved = 已恢复 · { $detail }（持续 { $lasted }）
config-crawler-could-not-read-from = 无法从 { $host } 读取 { $name }：{ $e }
config-crawler-could-not-read = 无法从 { $host } 读取 { $name }
config-pending-diff-rail-clean = 无改动
app-overview-search-journal = 检索 journal 日志（支持正则；全小写忽略大小写）…  ( / )

## Danger Zone: what is about to happen (English shows beside a translation)
danger-zone-what-poweroff = 关闭服务器电源
danger-zone-what-reboot = 重启服务器
danger-zone-what-boot = 启动服务器
danger-zone-what-snapshot = 为服务器创建快照
danger-zone-what-flush = 移除所有防火墙规则并关闭防火墙
danger-zone-what-kill = 停止 Crow 创建的所有实验容器
danger-zone-what-other = 执行此操作

## Audit log: what a fleet run's records mean
audit-model-offboarded-on = 在 { $target } 上停用账号
audit-model-key-revoked-on = 在 { $target } 上吊销密钥
audit-model-account-set-up-on = 在 { $target } 上配置账号
audit-model-certificate-renewed-on = 在 { $target } 上续期证书
audit-model-hardening-fix-on = 在 { $target } 上应用安全加固修复
audit-model-risk-accepted-on = 在 { $target } 上接受风险
audit-model-command-run-on = 在 { $target } 上运行命令
audit-model-config-rolled-out-to = 向 { $target } 批量发布配置
audit-model-rollout-undone-on = 在 { $target } 上撤销批量发布
audit-model-updates-applied-on = 在 { $target } 上应用更新
audit-model-host-keys-rotated-on = 在 { $target } 上轮换主机密钥
audit-model-sessions-ended-on = 在 { $target } 上终止 SSH 会话
audit-model-brought-back-on = 在 { $target } 上恢复至基线
audit-model-permissions-changed = 权限已变更：{ $target }
audit-model-plugin-accepted = 已信任插件 { $target }
audit-model-plugin-refused = 已拒绝插件 { $target }
audit-model-plugin-revoked = 已撤销对插件 { $target } 的信任
audit-model-plugin-ran = { $target }：运行了 { $action }
identity-bar-kernel = 内核
identity-bar-role = 角色

## Audit log filters
audit-all = 全部
audit-kind-config = 配置
audit-kind-service = 服务
audit-kind-process = 进程
audit-kind-firewall = 防火墙
audit-kind-user = 用户
audit-kind-power = 电源
audit-kind-ssh = SSH
audit-kind-enroll = 纳管
audit-kind-crow = Crow

## Settings rows (from src/config/manifest.toml; Crow looks them up by their English text)
setting-general-theme-label = 主题
setting-general-theme-help = 窗口外观与强调色主题。需要重启应用才能生效。
setting-general-theme-option-obsidian-edge = Obsidian Edge（深色）
setting-general-theme-option-obsidian-light = Obsidian Light（浅色）
setting-general-theme-option-crow-cde = Crow CDE（DIGITAL UNIX 1996）
setting-general-refresh-interval-label = 刷新间隔
setting-general-refresh-interval-help = 后台轮询服务状态与遥测数据的间隔（秒）。
setting-connection-control-master-label = 连接复用（Control Master）
setting-connection-control-master-help = 每个主机在所有面板间复用单个 TCP 连接，可将握手次数从约 14 次降至 1 次。
setting-connection-keepalive-interval-label = 保活间隔
setting-connection-keepalive-interval-help = 保活探测的发送间隔（秒）。值越低越快发现失联主机，但网络开销也越高。
setting-connection-connect-timeout-label = 连接超时
setting-connection-connect-timeout-help = 超过此时长后放弃 TCP 握手。
setting-security-auto-lock-minutes-label = 自动锁定时间（分钟）
setting-security-auto-lock-minutes-help = 无操作达到此时长后锁定保险库并从 RAM 中清除已解密的密钥。
setting-appearance-fleet-background-label = 服务器群背景
setting-appearance-fleet-background-help = 服务器群列表后方的背景图片（副本保存在 ~/.config/crow/backgrounds）。留空表示不使用。
setting-appearance-fleet-background-opacity-label = 服务器群背景不透明度
setting-appearance-fleet-background-opacity-help = 背景图片的可见程度。较低的不透明度有助于保持表格易读。
setting-appearance-fleet-background-opacity-option-5 = 5% · 隐约
setting-appearance-fleet-background-opacity-option-10 = 10% · 柔和
setting-appearance-fleet-background-opacity-option-15 = 15% · 明显
setting-appearance-fleet-background-opacity-option-25 = 25% · 强烈
setting-appearance-fleet-background-opacity-option-35 = 35% · 浓郁
setting-appearance-fleet-background-blur-label = 服务器群背景模糊
setting-appearance-fleet-background-blur-help = 柔化背景图片，使前景列表行保持清晰可读。
setting-appearance-fleet-background-blur-option-0 = 无
setting-appearance-fleet-background-blur-option-4 = 轻度
setting-appearance-fleet-background-blur-option-8 = 柔和
setting-appearance-fleet-background-blur-option-16 = 较强
setting-appearance-fleet-background-blur-option-32 = 磨砂
setting-servers-archive-purge-days-label = 归档数据清除天数
setting-servers-archive-purge-days-help = 已归档服务器的存储数据在被 Crow 彻底清除前的保留时长。服务器记录本身永不删除。
setting-servers-archive-purge-days-option-30 = 30 天
setting-servers-archive-purge-days-option-60 = 60 天
setting-servers-archive-purge-days-option-90 = 90 天 · 默认
setting-servers-archive-purge-days-option-180 = 180 天
setting-servers-archive-purge-days-option-never = 永不清除
setting-appearance-gui-font-size-label = 界面字体大小
setting-appearance-gui-font-size-help = 用户界面的字体大小（单位：pt）。
setting-appearance-terminal-font-size-label = 终端字体大小
setting-appearance-terminal-font-size-help = 服务器终端中的字体大小（单位：pt）。
setting-appearance-start-maximized-label = 启动时最大化
setting-appearance-start-maximized-help = 以最大化窗口打开 Crow，下次启动时生效。
setting-appearance-language-label = 语言
setting-appearance-language-help = Crow 界面的显示语言：en，或语言目录中语言包的代码（如 es.ftl 对应 es）。
setting-appearance-time-zones-label = 时区列表
setting-appearance-time-zones-help = 可在标题栏时钟中切换显示的时区：时区名称，以逗号分隔（如 Europe/Madrid, Asia/Tokyo）。
setting-appearance-time-zone-label = 当前时区
setting-appearance-time-zone-help = 显示您本地时间所使用的时区；留空表示使用本机时区。标题栏时钟会在此记住您的上次选择。
setting-servers-host-key-max-age-days-label = 主机密钥最长使用天数
setting-servers-host-key-max-age-days-help = 服务器 SSH 主机密钥使用多久后，“服务器群告警”会提示需要轮换（服务器群 → 危险操作区 → 轮换所有主机密钥）。
setting-servers-host-key-max-age-days-option-180 = 180 天
setting-servers-host-key-max-age-days-option-365 = 1 年 · 默认
setting-servers-host-key-max-age-days-option-730 = 2 年
setting-servers-host-key-max-age-days-option-never = 永不警告
setting-servers-geoip-regions-label = GeoIP 地区识别
setting-servers-geoip-regions-help = 根据公网 IP 为缺少云元数据的服务器查找所属国家/地区，在本机查询 DB-IP 免费国家/地区数据库（约每月从 db-ip.com 下载一次；绝不会向任何地方发送服务器地址）。IP 地理定位由 DB-IP（db-ip.com）提供，采用 CC BY 4.0 许可。
setting-general-update-check-label = 检查更新
setting-general-update-check-help = 每天向 GitHub 检查一次是否有新版 Crow，并在版本号旁提示。仅请求发行版列表，不会发送关于您或服务器的任何信息。
setting-general-update-prereleases-label = 检查预发布版本
setting-general-update-prereleases-help = 同时提供预发布版本（Beta 版）。本身即为预发布版本的构建始终会接收更新的预发布版。
setting-general-update-auto-install-label = 自动安装更新
setting-general-update-auto-install-help = 自动下载并安装新版本，前提是 slsa-verifier 校验通过发行版的签名溯源证明（需已安装该工具）。Crow 会提示重启，绝不会自行重启。

## Plugins (src/plugins.rs; looked up by their English text)
plugin-multipass-name = Multipass
plugin-multipass-about = 本机上的 Ubuntu 虚拟机：使用 Crow 的密钥启动实例即可加入服务器群；支持导入、电源控制和删除。
plugin-podman-name = Podman
plugin-podman-about = 本机上的实验容器，可纳管为测试节点。
plugin-distrobox-name = Distrobox
plugin-distrobox-about = 作为实验容器管理的 Distrobox 环境（底层基于 Podman 或 Docker）。
plugin-docker-name = Docker
plugin-docker-about = 由 Docker 运行的实验容器。
plugin-containers-name = 服务器容器
plugin-containers-about = 通过 SSH 管理服务器上的 Docker 与 Podman：容器、Compose 应用栈、已发布端口、日志、启动/停止/重启以及魔棒工具。会在每台服务器的侧边栏中添加“容器”。
plugin-linode-name = Linode
plugin-linode-about = 您的 Linode 实例：支持导入实例、读取地域、控制电源以及创建快照。
plugin-upcloud-name = UpCloud
plugin-upcloud-about = 您的 UpCloud 服务器：支持导入服务器、读取可用区、控制电源以及创建快照。
plugin-aws-name = AWS EC2
plugin-aws-about = 您的 AWS EC2 实例：支持导入实例、读取地域、控制电源以及创建快照。
plugin-email-name = 邮件通知
plugin-email-about = 通过您自己的 SMTP 服务器发送告警邮件：严重告警立即发送，警告汇总为一份摘要。在 Crow 运行期间发送。

## Edit server (ERR-166)
identity-bar-edit = 编辑
fleet-edit-server-title = 编辑 { $name }
fleet-edit-server-address-stays = 地址 { $address } 保持不变：新地址对应新的主机密钥，如需更换请重新添加服务器。
fleet-edit-server-name = 名称
fleet-edit-server-environment = 环境
fleet-edit-server-group = 分组
fleet-edit-server-role = 角色
fleet-edit-server-tags = 标签
fleet-edit-server-how-crow-reaches-it = Crow 连接方式
fleet-edit-server-login-user = 登录用户
fleet-edit-server-key = 密钥
fleet-edit-server-route = 路由
fleet-edit-server-default-key = SSH 默认密钥
fleet-edit-server-direct = 直连
fleet-edit-server-via = 经由 { $route }
fleet-edit-server-trying = 正在尝试使用新方式登录…
fleet-edit-server-tried-first = Crow 会在保存前先测试新的登录方式。
fleet-edit-server-cancel = 取消
fleet-edit-server-save = 保存
app-edit-server-needs-a-name = 服务器必须有名称。
app-edit-server-name-control = 名称不能包含控制字符。
app-edit-server-name-taken = 已有另一台服务器名为 { $name }。
app-edit-server-container-name = 实验容器必须保留其容器名称：Crow 通过该名称定位容器。
app-edit-server-login-user = 登录用户不能为空，也不能包含空格。
app-edit-server-not-a-bastion = 该服务器不是可供当前服务器中转的跳板机。
app-edit-server-couldnt-log-in = 未保存任何更改：Crow 无法通过该方式登录。{ $e }
app-edit-server-saved = 已保存 { $name }。
app-edit-server-name-placeholder = web-1
app-edit-server-role-placeholder = web, db, cache…
app-edit-server-tags-placeholder = 以逗号分隔

## Click to copy (ERR-191)
copy-flash-click-to-copy = 点击复制地址
copy-flash-copied = 已复制 ✓

## Page tabs (ERR-190)
page-tabs-fleet-configuration = 服务器群配置
page-tabs-topology = 拓扑
page-tabs-settings = 设置

## Dokku PaaS (ERR-203..ERR-210)
plugin-dokku-name = Dokku
plugin-dokku-about = 通过 SSH 管理服务器上的 Dokku PaaS：应用、Procfile 扩缩容、Postgres/Redis 后端服务、暂存环境密钥、域名、Let's Encrypt TLS、部署密钥与一键引导安装。会在每台服务器的侧边栏中添加“Dokku”。
sidebar-dokku = Dokku
containers-dokku-badge = DOKKU
containers-open-in-dokku = 在 Dokku 中打开
topology-dokku-app-degraded = Dokku 应用 { $name } 存在崩溃或缺失的进程
topology-dokku-app-maintenance = Dokku 应用 { $name } 正处于维护模式
topology-dokku-app-no-tls = Dokku 应用 { $name } 的域名未启用 TLS
dokku-placeholder-app-name = 应用名称（例如 billing-api）
dokku-placeholder-service-name = 服务名称（例如 main-db）
dokku-placeholder-global-domain = apps.example.com
dokku-placeholder-le-email = ops@example.com
dokku-placeholder-env-key = KEY_NAME
dokku-placeholder-env-val = 密钥或配置值
dokku-placeholder-dotenv = 每行一条 KEY=value…
dokku-placeholder-domain = api.example.com
dokku-placeholder-port = http:80:5000
dokku-placeholder-mount-host = /var/lib/dokku/data/storage/app
dokku-placeholder-mount-container = /app/storage
dokku-placeholder-deploy-image = ghcr.io/org/app:latest
app-dokku-done = { $summary } — 已完成。
app-dokku-failed = { $summary }：{ $e }
app-dokku-invalid-email = 请输入有效的 Let's Encrypt 联系邮箱地址。
app-dokku-enter-valid-image = 请输入不含空格的容器镜像引用。
app-dokku-mount-paths-must-be-absolute = 宿主机和容器路径都必须是不含冒号的绝对路径（/...）。
app-dokku-no-valid-key-value-lines = 未找到可暂存的有效 KEY=VALUE 行。
app-dokku-watching-in-checks = 已将 { $label }（{ $url }）添加到服务器群检查。
dokku-header-title = Dokku · { $server_name }
dokku-apps-running-count = { $running }/{ $total } 运行中
dokku-btn-global-tls = 全局与 TLS
dokku-btn-plugins = 插件（{ $count }）
dokku-btn-deploy-keys = 部署密钥（{ $count }）
dokku-btn-new-service = + 新建服务
dokku-btn-new-app = + 新建应用
dokku-reading = 读取中…
dokku-refresh = 刷新
dokku-running-cmd = 正在运行：{ $b }…
dokku-reading-server = 正在读取 Dokku 应用与后端服务…
dokku-couldnt-read = 无法读取此服务器上的 Dokku：{ $e }
dokku-not-installed-title = 此服务器尚未安装 Dokku
dokku-not-installed-desc = Dokku 可将 Linux 服务器变成基于 Docker 的单机 PaaS：支持 git push 部署、Procfile 进程扩缩容、托管 Postgres/Redis 后端服务、零停机检查以及自动 Let's Encrypt TLS。
dokku-btn-bootstrap = 在此服务器引导安装 Dokku
dokku-confirm-bootstrap = 确认安装 Docker（若缺失）并在此服务器上引导安装 Dokku v0.35.15？
dokku-confirm = 确认
dokku-cancel = 取消
dokku-section-apps = 应用
dokku-section-services = 后端服务
dokku-no-apps-yet = 此服务器上尚无 Dokku 应用。
dokku-no-services-yet = 此服务器上尚无 Dokku 后端服务。
dokku-panel-global-title = 全局虚拟主机域名与 Let's Encrypt 自动续期
dokku-global-vhost-domain = 全局虚拟主机域名
dokku-btn-set-domain = 设置域名
dokku-le-contact-email = Let's Encrypt 联系邮箱
dokku-btn-save-le-cron = 保存并启用定时任务
dokku-le-cron-active = Let's Encrypt 自动续期定时任务已激活。
dokku-le-cron-inactive = Let's Encrypt 自动续期定时任务尚未安装。
dokku-panel-plugins-title = 官方 Dokku 插件目录
dokku-panel-plugins-desc = 官方插件将以 root 身份安装在服务器上，提供托管数据库、缓存、维护页面和自动 TLS 等功能。
dokku-plugin-installed = 已安装
dokku-btn-install = 安装
dokku-panel-keys-title = Git Push 部署密钥（Crow 密钥中心桥接）
dokku-panel-keys-desc = 授权来自 Crow 密钥中心的密钥，以便开发者通过 git push dokku main 进行部署。
dokku-key-authorized = 已授权
dokku-btn-authorize-key = 授权用于 Git Push
dokku-btn-revoke = 撤销
dokku-panel-new-app-title = 创建 Dokku 应用
dokku-btn-create-app = 创建应用
dokku-panel-new-service-title = 创建后端服务
dokku-btn-create-service = 创建服务
dokku-col-app = 应用
dokku-col-state = 状态
dokku-col-scale = 副本规模
dokku-col-cpu-mem = CPU / 内存
dokku-col-domains = 域名
dokku-col-services = 已关联服务
dokku-col-deploy = 部署
dokku-col-service = 服务
dokku-col-engine = 引擎 / 版本
dokku-col-linked-apps = 已关联应用
dokku-state-degraded = 已降级
dokku-state-maintenance = 维护中
dokku-state-running = 运行中
dokku-state-unscaled = 未扩缩
dokku-state-stopped = 已停止
dokku-btn-console = 控制台
dokku-btn-start = 启动
dokku-btn-restart = 重启
dokku-btn-stop = 停止
dokku-btn-rebuild = 重建
dokku-btn-maint-enable = 开启维护
dokku-btn-maint-disable = 关闭维护
dokku-btn-destroy = 销毁
dokku-confirm-destroy-app = 永久销毁此应用、其容器以及配置？
dokku-confirm-maint-on = 将此应用设为维护模式？访客将看到维护页面。
dokku-confirm-maint-off = 退出维护模式并恢复实时流量？
dokku-confirm-app-action = 对该应用执行此生命周期操作？
dokku-confirm-link-service = 将服务关联到 { $app }？这会向应用配置注入 { $env_var }。
dokku-confirm-unlink-service = 取消服务与 { $app } 的关联？这会从应用配置移除 { $env_var }。
dokku-confirm-export-service = 将数据库转储导出到服务器的 /var/backups？
dokku-confirm-destroy-service = 永久销毁此后端服务及其所有数据？
dokku-confirm-service-action = 对该后端服务执行此操作？
dokku-tab-overview = 概览
dokku-tab-env = 环境变量
dokku-tab-domains = 域名与 TLS
dokku-tab-services = 服务
dokku-tab-deploy = 部署
dokku-tab-logs = 日志
dokku-live-container-usage = 实时容器资源占用
dokku-procfile-scaling = Procfile 进程扩缩容
dokku-proc-running-desired = { $running }/{ $desired } 运行中
dokku-btn-apply-scale = 应用扩缩
dokku-storage-mounts = 宿主机持久化存储挂载
dokku-no-storage-mounts = 未挂载宿主机持久化存储目录。
dokku-btn-unmount = 卸载
dokku-btn-mount = 挂载并重启
dokku-btn-dotenv-paste = 粘贴 .env
dokku-env-restart-yes = 应用时重启：开
dokku-env-restart-no = 应用时重启：关
dokku-env-staged-summary = 已暂存：{ $set } 项设置 · { $unset } 项移除
dokku-btn-apply-env = 应用环境变量
dokku-btn-stage = 暂存
dokku-btn-import-dotenv = 暂存 .env
dokku-reading-env = 正在通过 SSH 读取应用环境变量…
dokku-no-env-vars = 此应用尚未设置环境变量。
dokku-badge-linked = 已关联
dokku-btn-hide = 隐藏
dokku-btn-show = 显示
dokku-btn-unset = 移除
dokku-tls-enabled = Let's Encrypt / TLS 证书已启用
dokku-tls-disabled = 此应用尚未配置 TLS 证书
dokku-btn-renew-le = 续期证书
dokku-btn-enable-le = 启用 Let's Encrypt
dokku-le-email-needed = Let's Encrypt 需要先设置联系邮箱，该邮箱将用于此服务器上的所有应用
dokku-domains-heading = 应用虚拟主机域名
dokku-no-domains = 此应用尚未配置域名。
dokku-btn-watch-checks = 加入检查监控
dokku-btn-remove = 移除
dokku-btn-add-domain = 添加域名
dokku-ports-heading = 代理端口映射
dokku-btn-add-port = 添加端口
dokku-backing-services-for-app = 后端服务与关联
dokku-link-restart-yes = 关联时重启：开
dokku-link-restart-no = 关联时重启：关
dokku-btn-unlink = 取消关联
dokku-btn-link = 关联到应用
dokku-deploy-git-push = Git Push 部署
dokku-btn-copy-git = 复制 Git 远程地址
dokku-btn-manage-deploy-keys = 管理部署密钥
dokku-deploy-from-image = 从容器镜像部署（dokku git:from-image）
dokku-btn-deploy-image = 部署镜像
dokku-logs-all = 全部
dokku-btn-export-dump = 导出转储
dokku-badge-tls = TLS
dokku-usage-cpu-mem = CPU { $cpu }% · 内存 { $mem }

# Outbound Wire & Egress Traceability
page-tabs-wire = 网络追踪
titlebar-outbound-wire = 出站网络追踪
app-palette-outbound-wire = 出站网络追踪
status-bar-wire-silenced = 网络追踪 · 已静默
status-bar-wire-active = 网络追踪 · { $total } · { $active } 活跃
status-bar-wire-calls = 网络追踪 · { $total } 次调用
wire-search-placeholder = 筛选目标、调用方、协议或命令…
wire-history-cleared = 已清空出站网络追踪历史
wire-exported-to = 已将 { $count } 条网络追踪事件导出至 { $path }
wire-export-failed = 导出失败：{ $e }
wire-title = 出站网络追踪与出站台账
wire-badge-dual-witness = 双层内核见证
wire-subtitle = 记录 Crow 发起的每一次出站 SSH 执行、HTTP/HTTPS 请求、TCP 横幅探测、DNS 查询、SMTP 中继、AI 调用和插件进程，并与实时 Linux /proc 内核套接字交叉校验。
wire-btn-silence-on = 出站静默：开
wire-btn-silence-off = 出站静默：关
wire-btn-scan-proc = 扫描 /PROC
wire-btn-export-jsonl = 导出 JSONL
wire-btn-clear = 清空
wire-stat-total-calls = 出站调用总数
wire-stat-in-flight = 当前有 { $count } 个正在进行
wire-stat-bytes = 载荷流量
wire-stat-redacted-ledger = 已脱敏的 TX + RX 台账
wire-stat-errors-blocked = 错误 / 已拦截
wire-stat-errors-sub = 非零退出码或被静默拦截的调用
wire-stat-kernel-sockets = 实时 /PROC 套接字
wire-stat-proc-net = /proc/net/tcp + /proc/net/udp
wire-stat-kernel-witness = 内核见证
wire-witness-verified = 100% 已核对
wire-witness-unaccounted = { $count } 项未归因
wire-stat-witness-sub = 进程树与网络追踪台账对比
wire-stat-posture = 出站态势
wire-posture-silenced = 锁定（已静默）
wire-posture-tracing = 主动追踪
wire-stat-posture-sub = 全局出站守门器
wire-tab-ledger = 出站台账（{ $count }）
wire-tab-proc-sockets = 实时内核套接字（{ $count }）
wire-filter-all = 全部
wire-destinations-label = 目标地址
wire-col-seq = 序号
wire-col-time = 时间（UTC）
wire-col-cat = 接口面
wire-col-proto = 协议
wire-col-caller = 调用方
wire-col-destination = 目标 / 跳点
wire-col-summary = 命令 / 端点
wire-col-bytes = TX / RX
wire-col-duration = 延迟
wire-col-status = 状态
wire-empty-ledger = 没有符合当前筛选条件的出站调用。
wire-proc-explainer = 于 { $time } UTC 采样的实时内核套接字表，涵盖 Crow PID { $pid }、所有子进程以及分离的 SSH ControlMaster 复用连接。每个非回环套接字都必须与活跃的网络追踪台账目标或 SSH ControlMaster 匹配。
wire-proc-col-process = PID / 进程
wire-proc-col-proto = 协议
wire-proc-col-local = 本地地址
wire-proc-col-remote = 远程对端
wire-proc-col-state = 状态
wire-proc-col-inode = INODE
wire-proc-col-attribution = 归因
wire-proc-empty = Crow 及其子进程当前未持有打开的 TCP 或 UDP 套接字。
wire-drawer-title = 网络追踪载荷与归因检查器
wire-meta-timestamp = 时间戳（UTC）
wire-meta-caller = 调用方归因
wire-meta-protocol = 协议
wire-meta-target = 目标地址
wire-meta-endpoint = 端点 / 命令
wire-meta-hop = 路由 / 跳板机跳点
wire-meta-direct = 直连（无跳板机）
wire-meta-duration = 耗时
wire-meta-bytes = 字节数（TX / RX）
wire-drawer-request = 出站请求 / STDIN 脚本（已脱敏）
wire-drawer-response = 入站响应 / STDOUT + STDERR（已脱敏）
wire-drawer-empty = 在出站台账中选择任意调用，即可查看完整的脱敏请求载荷、响应输出、调用方归因及路由信息。

# Crow Background Service & Performance Bottlenecks (ERR-203, ERR-226)
settings-agent = 后台服务
settings-agent-header-title = 后台监控与性能瓶颈检测器
settings-agent-enrolled-count = 已纳管 { $enrolled } / { $total }
settings-agent-sample-now = 立即采样
settings-agent-intro = 当 Crow 桌面窗口关闭时，在本地后台运行 crow --daemon，保持性能历史连续，并对已纳管服务器持续检测 CPU、负载、内存和磁盘性能瓶颈。Crow 在远程服务器上保持完全无代理，所有遥测数据均通过标准 SSH 采集。
settings-agent-vault-password-warning = 您的保险库受主密码保护。在 Crow 关闭期间，除非使用开放密钥环防护状态，否则 crow --daemon 仅能使用操作系统 ssh-agent 中可用的 SSH 密钥或标准的未加密 ~/.ssh 密钥文件。
settings-agent-status-active = 已激活 · 运行中
settings-agent-status-stopped = 已安装 · 已停止
settings-agent-status-not-installed = 未安装
settings-agent-never = 从未
settings-agent-service-card-title = 本地系统服务（crow --daemon）
settings-agent-restart-service = 重启
settings-agent-enable-and-start = 启用并启动服务
settings-agent-stop-and-remove = 停止并移除服务
settings-agent-unit-file = UNIT / PLIST 路径
settings-agent-last-sample = 上次监控采样
settings-agent-coordination = GUI 协同
settings-agent-yields-when-gui-open = Crow GUI 打开时自动让出
settings-agent-poll-interval = 后台轮询间隔
settings-agent-rule-cpu-title = 持续 CPU 饱和
settings-agent-rule-cpu-desc = 当 CPU 使用率连续 3 次采样达到或超过 85% 时触发标记，并指出占用最高的 CPU 进程。
settings-agent-rule-load-title = 负载 / vCPU 队列性能瓶颈
settings-agent-rule-load-desc = 当 1 分钟平均负载连续 3 次采样超过 vCPU 数量的 1.5 倍时触发标记。
settings-agent-rule-mem-title = 内存压力
settings-agent-rule-mem-desc = 当 RAM 使用率连续 3 次采样达到或超过 90% 时触发标记，并指出占用最高的内存进程。
settings-agent-rule-disk-title = 磁盘增长余量不足（< 14 天）
settings-agent-rule-disk-desc = 当磁盘使用率至少达到 70%，且按过去 6 小时线性增长推算将在 14 天内耗尽空间时触发标记。
settings-agent-bottlenecks-card-title = 性能瓶颈检测
settings-agent-bottlenecks-card-subtitle = 同时评估实时 GUI 采样与后台 crow --daemon 采样
settings-agent-enabled = 已启用
settings-agent-disabled = 已禁用
settings-agent-enrollment-card-title = 服务器纳管
settings-agent-enrollment-card-subtitle = 选择在 Crow 关闭时由 crow --daemon 监控的服务器（也可在每台服务器的顶部栏单独切换）
settings-agent-enroll-all = 全部纳管
settings-agent-unenroll-all = 全部取消纳管
settings-agent-no-servers-in-fleet = 服务器群中尚无服务器。请先添加服务器，再将其纳管至 crow --daemon。
settings-agent-last-sample-row = 上次采样 { $when }
settings-agent-enrolled = 已纳管
settings-agent-not-enrolled = 关闭
settings-agent-service-installed-and-started = 已安装并启动 crow --daemon 后台服务。
settings-agent-service-stopped-and-removed = 已停止并移除 crow --daemon 后台服务。
settings-agent-sampled-enrolled-servers = 已采样 { $count } 台已纳管服务器（{ $alerts } 项告警变更）。
identity-bar-agent-on = 监控：开
identity-bar-agent-off = 监控：关
fleet-edit-server-agent = 后台监控（crow --daemon）
overview-bottlenecks-detected = { $count ->
        [one] 检测到 { $count } 项性能瓶颈
       *[other] 检测到 { $count } 项性能瓶颈
    }
onboard-header-subtitle = 通过 SSH 连接现有主机，或部署预置 Crow 保险库 SSH 密钥的新云实例
onboard-nav-existing-ssh = 现有服务器（SSH）
onboard-nav-cloud-provision = 云实例部署
onboard-nav-deploy-vm = 部署云实例
onboard-cloud-subtitle = 启动预置 Crow 保险库 SSH 密钥的新 Linode、UpCloud 或 AWS EC2 实例，随后验证并纳管
onboard-cloud-configure-providers = 配置云服务商 →
onboard-cloud-enable-plugins = 启用云服务商插件 →
onboard-cloud-empty-desc = 在“设置 → 插件”中启用 Linode、UpCloud 或 AWS，并在“设置 → 云服务商”中添加 API 令牌，即可直接从此界面部署云虚拟机。
onboard-target-summary = 目标摘要
onboard-instance-spec = 实例规格
onboard-summary-endpoint = 端点
onboard-summary-route = 路由
onboard-summary-auth = 身份验证
onboard-summary-host-key = 主机密钥
onboard-summary-auto-enroll-note = 实例启动并获得 IP 地址后，Crow 会自动打开 SSH 主机密钥验证窗口，便于您核验并将其加入服务器群。
onboard-boot-title = 启动监视器
onboard-boot-subtitle = 正在等待云实例操作系统启动以及 SSH 守护进程就绪
onboard-boot-waiting-desc = 实例已创建。Crow 正在监控 SSH 端口 22，上线后将自动连接并验证主机密钥。
onboard-boot-polling-title = 正在轮询 SSH 端口 22（每 { $interval } 秒）
onboard-boot-skip-manual = 跳至手动配置 →
onboard-boot-polling-live = 轮询进行中
onboard-boot-terminal-log = 实时启动与连接日志

unit-editor-revisions = 修订版本（{ $count }）
unit-editor-loading = 正在从主机加载单元定义…
unit-editor-restart-on-apply = 应用时重启
unit-editor-close = 关闭
unit-editor-applying = 正在原子化应用更改、重载 systemd 并验证状态…
unit-editor-dry-run-verified = 试运行验证通过：{ $out }
unit-editor-verification-failed = 验证失败：{ $err }
unit-editor-history-title = { $unit } 的修订历史与一键回滚
unit-editor-no-history = 此服务尚无已记录的更改。

security-stance-portable-open-warning = 已启用便携模式或自定义数据目录，但开放模式会将保管库密钥保存在当前电脑的系统密钥环中。在切换到锁定模式之前，已保存的密钥不会随目录迁移到其他电脑。
settings-portable-mode-badge = 便携模式
settings-custom-data-dir-badge = 自定义数据目录
settings-portable-storage-note = 配置、保管库数据库、插件和本地数据均存储在此目录中，而非系统默认位置。
fleet-csv-import-btn = 导入 CSV
fleet-csv-export-btn = 导出 CSV
fleet-csv-choose-file = 选择要导入的服务器 CSV 文件
fleet-csv-nothing-to-export = 没有可导出的 SSH 服务器。
fleet-csv-exported = 已导出 { $count } 台服务器到 { $file }
fleet-csv-export-failed = 导出失败：{ $err }
fleet-csv-read-failed = 无法读取 CSV 文件：{ $err }
fleet-csv-parse-failed = 无效的 CSV：{ $err }
fleet-csv-imported-count = 已导入 { $count } 台服务器
fleet-csv-skipped-duplicates = 已跳过 { $count } 条重复项
fleet-csv-invalid-rows = 已跳过 { $count } 条无效行
fleet-csv-password-column-ignored = 已忽略密码列（Crow 从不存储密码）
app-palette-import-servers-csv = 从 CSV 导入服务器
app-palette-export-servers-csv = 导出服务器到 CSV
