# nest overlay

[![Number of ebuilds: 1674](https://img.shields.io/badge/ebuild-1674-orange.svg)](https://img.shields.io/badge/ebuild-1674-orange.svg)
[![GitHub repo size in bytes](https://img.shields.io/github/repo-size/SpiderX/portage-overlay.svg)](https://img.shields.io/github/repo-size/SpiderX/portage-overlay.svg)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/2323/badge)](https://www.bestpractices.dev/en/projects/2323/passing)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://www.conventionalcommits.org)
[![Codacy Badge](https://app.codacy.com/project/badge/Grade/01c60be97b884ea78bba7c232a4d8ca8)](https://www.codacy.com/gh/SpiderX/portage-overlay/dashboard?utm_source=github.com&amp;utm_medium=referral&amp;utm_content=SpiderX/portage-overlay&amp;utm_campaign=Badge_Grade)
[![gentoo qa-reports](https://img.shields.io/badge/gentoo-QA%20report-6E56AF)](https://qa-reports.gentoo.org/output/repos/nest.html)
[![linters](https://github.com/SpiderX/portage-overlay/actions/workflows/linters.yml/badge.svg)](https://github.com/SpiderX/portage-overlay/actions/workflows/linters.yml)
[![sasts](https://github.com/SpiderX/portage-overlay/actions/workflows/sasts.yml/badge.svg)](https://github.com/SpiderX/portage-overlay/actions/workflows/sasts.yml)
[![docs](https://github.com/SpiderX/portage-overlay/actions/workflows/docs.yml/badge.svg)](https://github.com/SpiderX/portage-overlay/actions/workflows/docs.yml)

## How to use this overlay

For automatic install, you must have [`app-eselect/eselect-repository`](https://packages.gentoo.org/packages/app-eselect/eselect-repository)
installed on your system for this to work.

### `eselect-repository`
```console
eselect repository enable nest
```

For manual install, through [local overlay](https://wiki.gentoo.org/wiki/Creating_an_ebuild_repository), you should add this in `/etc/portage/repos.conf/nest.conf`:

```console
[nest]
location = /var/db/repos/nest
sync-type = git
sync-uri = https://github.com/SpiderX/portage-overlay.git
priority=9999
```

Afterwards, simply run `emerge --sync`, and Portage should seamlessly make all our ebuilds available.

## List of Ebuilds

This overlay consists of an [Gentoo Portage](https://www.gentoo.org/) ebuilds for projects:

<details>
    <summary>Expand</summary>

*   app-admin/[anf](https://forum.nag.ru/index.php?/topic/195398-anat-advanced-asymmetric-cg-nat-xt_anat-module-yadra-dlya-linux) | Utilities for Assimetric NAT module for Linux xtables
*   app-admin/[awsdtc](https://github.com/c1982/awsdtc) | AWS Data Transfer Cost Explorer
*   app-admin/[aws-sam-cli](https://github.com/aws/aws-sam-cli) | CLI tool to manage Serverless applications using AWS SAM
*   app-admin/[awslog](https://github.com/jaksi/awslog) | History and changes of configuration versions of AWS resources
*   app-admin/[awsls](https://github.com/jckuester/awsls) | A list command for AWS resources
*   app-admin/[awsometag](https://github.com/mhausenblas/awsometag) | Simple command-line snippet manager
*   app-admin/[awsume](https://github.com/trek10inc/awsume) | A utility for easily assuming AWS IAM roles from command line
*   app-admin/[awsume-console-plugin](https://github.com/trek10inc/awsume-console-plugin) | Use assumed role to open AWS console in default browser
*   app-admin/[awstaghelper](https://github.com/mpostument/awstaghelper) | AWS bulk tagging tool
*   app-admin/[aws-vault](https://github.com/ByteNess/aws-vault) | A vault for securely storing and accessing AWS credentials
*   app-admin/[azcopy](https://github.com/Azure/azure-storage-azcopy) | A command-line utility to manage Azure Storage accounts
*   app-admin/[charts-syncer](https://github.com/bitnami/charts-syncer) | Tool for synchronizing Helm Chart repositories
*   app-admin/[cfn-policy-validator](https://github.com/awslabs/aws-cloudformation-iam-policy-validator) | IAM Policy Validator for AWS CloudFormation
*   app-admin/[cli53](https://github.com/barnybug/cli53) | Command line tool for Amazon Route 53
*   app-admin/[container-service-extension](https://github.com/vmware/container-service-extension) | Container Service Extension for vCloud Director
*   app-admin/[csp-reporter](https://github.com/yandex/csp-reporter) | Content Security Policy logs parser
*   app-admin/[cw](https://github.com/lucagrulla/cw) | Tail AWS CloudWatch Logs from your terminal
*   app-admin/[digaws](https://github.com/sampointer/digaws) | Look up region and other information for any AWS IP address
*   app-admin/[digaz](https://github.com/sampointer/digaz) | Look up region and other information for any Azure IP address
*   app-admin/[digg](https://github.com/sampointer/digg) | Look up region and other information for any Google IP address
*   app-admin/[docker-pretty-ps](https://github.com/politeauthority/docker-pretty-ps) | docker ps in colored and long output
*   app-admin/[doctl](https://github.com/digitalocean/doctl) | A command line tool for DigitalOcean services
*   app-admin/[ebs-autoresize](https://github.com/mpostument/ebs-autoresize) | Automatically resize EBS
*   app-admin/[eks-node-viewer](https://github.com/awslabs/eks-node-viewer) | EKS Node Viewer
*   app-admin/[fselect](https://github.com/jhspetersson/fselect) | Find files with SQL-like queries
*   app-admin/[glaball](https://github.com/flant/glaball) | Gitlab bulk administration tool
*   app-admin/[google-cloud-cli](https://docs.cloud.google.com/sdk/gcloud) | Google Cloud CLI
*   app-admin/[grex](https://github.com/pemistahl/grex) | A CLI tool for generating regular expressions
*   app-admin/[ibmcloud-bin](https://github.com/IBM-Cloud/ibm-cloud-cli-release) | IBM Cloud Developer Tools
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/qtpass.svg?header=)](https://repology.org/project/qtpass/versions) app-admin/[qtpass](https://qtpass.org) | Multi-platform GUI for pass, the standard unix password manager
*   app-admin/[jl](https://github.com/koenbollen/jl) | A tool for working with structured JSON logging
*   app-admin/[kmon](https://github.com/orhun/kmon) | Linux Kernel Manager and Activity Monitor
*   app-admin/[kubecm](https://github.com/sunny0826/kubecm) | Manage your kubeconfig more easily
*   app-admin/[mkeosimg](https://github.com/sowbug/mkeosimg) | Ubiquiti EdgeOS image from a system tarball
*   app-admin/[netexec](https://github.com/Pennyw0rth/NetExec) | The Network Execution Tool
*   app-admin/[ngxtop-ce](https://github.com/ngxtop/ngxtop) | real-time metrics for nginx server (and others)
*   app-admin/[netutils-linux](https://github.com/strizhechenko/netutils-linux) | Suite of network stack performance tunning utilities
*   app-admin/[oras](https://github.com/oras-project/oras) | A CLI to push and pull files from any OCI registry
*   app-admin/[profile-cleaner](https://github.com/graysky2/profile-cleaner) | Vacuum and reindex browser sqlite databases
*   app-admin/[rain](https://github.com/aws-cloudformation/rain) | A development workflow tool for working with AWS CloudFormation
*   app-admin/[reach](https://github.com/luhring/reach) | A static network verification tool for AWS
*   app-admin/[reprepro](https://salsa.debian.org/brlink/reprepro) | A tool to handle local repositories of Debian packages
*   app-admin/[rhit](https://github.com/Canop/rhit) | A nginx log explorer
*   app-admin/[ripe-atlas-tools](https://github.com/RIPE-NCC/ripe-atlas-tools) | The official command-line client for RIPE Atlas
*   app-admin/[semaphore-bin](https://github.com/ansible-semaphore/semaphore) | Modern UI for Ansible
*   app-admin/[sinker](https://github.com/plexsystems/sinker) | Sync images from one container registry to another
*   app-admin/[spot](https://github.com/umputun/spot) | Deployment and configuration of resources on remote machines
*   app-admin/[spotinfo](https://github.com/alexei-led/spotinfo) | Exploring AWS EC2 Spot inventory
*   app-admin/[stern](https://github.com/stern/stern) | Multi pod and container log tailing for Kubernetes
*   app-admin/[terraform-provider-postgresql](https://github.com/cyrilgdn/terraform-provider-postgresql) | Terraform PostgreSQL provider
*   app-admin/[terraform-provider-proxmox](https://github.com/bpg/terraform-provider-proxmox) | Terraform Provider for Proxmox
*   app-admin/[terraform-provider-vcd](https://registry.terraform.io/providers/vmware/vcd/latest/docs) | Terraform VMware vCloud Director provider
*   app-admin/[topngx](https://github.com/gsquire/topngx) | A top for NGINX
*   app-admin/[trailscraper](https://github.com/flosell/trailscraper) | Command-line tool to get information out of AWS CloudTrail
*   app-admin/[tztail](https://github.com/thecasualcoder/tztail) | A log view in various timezones
*   app-admin/[unitctl-bin](https://github.com/freeunitorg/freeunit) | FreeUnit CLI
*   app-admin/[userdbadm](https://nasauber.de/opensource/userdbadm/) | Tool to manage (PAM) userdb files with crypted passwords
*   app-admin/[uwsgitop](https://github.com/xrmx/uwsgitop) | uWSGI stats viewer
*   app-admin/[vault-backend-migrator](https://github.com/adamdecaf/vault-backend-migrator) | Tool to migrate data across vault clusters
*   app-admin/[vcd-cli](https://github.com/vmware/vcd-cli) | Utility to check AWS resource limits and usage
*   app-admin/[vector-bin](https://github.com/vectordotdev/vector) | High performance logs, metrics, and events router
*   app-admin/[whatfiles](https://github.com/spieglt/whatfiles) | Log what files are accessed by any Linux process
*   app-admin/[yaml-vault](https://github.com/jimdo/yaml-vault) | Utility to import/export data from HashiCorp Vault
*   app-backup/[clickhouse-backup](https://github.com/Altinity/clickhouse-backup) | Tool for easy ClickHouse backup and restore
*   app-backup/[hashget](https://github.com/yaroslaff/hashget) | Deduplication tool for archiving data with extremely high ratio
*   app-backup/[pgbackrest](https://pgbackrest.org) | Reliable PostgreSQL Backup & Restore
*   app-backup/[urbackup-client](https://www.urbackup.org/) | Client Server backup system
*   app-backup/[urbackup-server](https://www.urbackup.org/) | Client Server backup system
*   app-backup/[wal-g](https://github.com/wal-g/wal-g) | Archival restoration tool for databases
*   app-containers/[crane](https://github.com/google/go-containerregistry) | Tool for interacting with remote container images and registries
*   app-containers/[lazydocker](https://github.com/jesseduffield/lazydocker) | Lazier way to manage everything docker
*   app-crypt/[acme-client](https://git.sr.ht/~graywolf/acme-client-portable) | Secure Let's Encrypt client
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/acme.sh.svg?header=)](https://repology.org/project/acme.sh/versions) app-crypt/[acme-sh](https://github.com/acmesh-official/acme.sh) | A pure Unix shell script implementing ACME client protocol
*   app-crypt/[age](https://github.com/FiloSottile/age) | Simple, modern and secure encryption tool
*   app-crypt/[digidoc4-client](https://github.com/open-eid/DigiDoc4-Client) | Digital signing and encrypting documents
*   app-crypt/[labca](https://github.com/hakwerk/labca) | A private Certificate Authority for internal (lab) use
*   app-crypt/[lxqt-wallet](https://github.com/lxqt/lxqt_wallet) | A kwallet like functionality for lxqt
*   app-crypt/[rolesanywhere-credential-helper](https://github.com/aws/rolesanywhere-credential-helper) | AWS IAM Roles Anywhere Credential Helper
*   app-crypt/[sops](https://github.com/mozilla/sops) | Simple and flexible tool for managing secrets
*   app-crypt/[step-cli](https://github.com/smallstep/cli) | A zero trust swiss army knife for working with X509
*   app-crypt/[step-ca](https://github.com/smallstep/certificates) | A private certificate authority and ACME server
*   app-crypt/[step-kms-plugin](https://github.com/smallstep/step-kms-plugin) | Smallstep CA cloud KMS plugin
*   app-crypt/[totp](https://github.com/arcanericky/totp) | Time-Based One-Time Password Code Generator
*   app-crypt/[transcrypt](https://github.com/elasticdog/transcrypt) | Transparently encrypt files within a git repository
*   app-crypt/[web-eid](https://github.com/web-eid/web-eid-app) | Digital signing and authentication operations with electronic ID
*   app-editors/[lite](https://github.com/rxi/lite) | A lightweight text editor written in Lua
*   app-editors/[micro](https://github.com/zyedidia/micro) | A modern and intuitive terminal-based text editor
*   app-editors/[marktext](https://github.com/marktext/marktext) | A simple and elegant open-source markdown editor
*   app-editors/[notes](https://github.com/nuttyartist/notes) | Note taking application, write down your thoughts
*   app-editors/[NotepadNext](https://github.com/dail8859/NotepadNext) | A cross-platform reimplementation of Notepad++
*   app-editors/[typora](https://typora.io) | A minimal markdown editor and reader
*   app-emulation/[looking-glass](https://looking-glass.io) | A low latency KVM FrameRelay implementation for guests with VGA PCI Passthrough
*   app-emulation/[qio](https://github.com/SpiderX/qio) | QEMU Init OpenRC
*   app-emulation/[vmware-modules](https://github.com/philipl/vmware-host-modules) | VMware kernel modules
*   app-emulation/[vmware-vmrc](https://docs.vmware.com/en/VMware-Remote-Console/index.html) | VMware Remote Console
*   app-emulation/[vmware-workstation](https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion) | Emulate a complete PC without the performance overhead
*   app-forensics/[gitleaks](https://github.com/gitleaks/gitleaks) | Auditing git repository for secrets and keys
*   app-forensics/[kerbrute](https://github.com/ropnop/kerbrute) | A tool to perform Kerberos pre-auth bruteforcing
*   app-forensics/[whispers](https://github.com/adeptex/whispers) | Identify hardcoded secrets in static structured text
*   app-metrics/[amazon-cloudwatch-agent](https://github.com/aws/amazon-cloudwatch-agent) | Amazon Cloudwatch Agent
*   app-metrics/[aws-otel-collector](https://github.com/aws-observability/aws-otel-collector) | Amazon AWS Opentelemetry Collector
*   app-metrics/[do-agent](https://github.com/digitalocean/do-agent) | DigitalOcean Agent for Enhanced Droplet Graphs
*   app-misc/[ag](https://github.com/ggreer/the_silver_searcher) | A code-searching tool with a focus on speed
*   app-misc/[amazon-ec2-instance-selector](https://github.com/aws/amazon-ec2-instance-selector) | Amazon EC2 Instance Selector
*   app-misc/[ccut](https://github.com/ColumPaget/ColumsCut) | A unix cut command with a couple of extra features
*   app-misc/[chatgpt-desktop](https://chatgpt.com) | Desktop application for ChatGPT and Codex
*   app-misc/[cheat](https://github.com/cheat/cheat) | Interactive cheatsheets on the command-line
*   app-misc/[cointop](https://github.com/cointop-sh/cointop) | Interactive cryptocurrency monitor
*   app-misc/[deco](https://sourceforge.net/projects/deco/) | Demos Commander, a free Norton Commander clone
*   app-misc/[gitmux](https://github.com/arl/gitmux) | Git in your tmux status bar
*   app-misc/[gron](https://github.com/tomnomnom/gron) | Make JSON greppable
*   app-misc/[hq](https://github.com/coderobe/hq) | A HTML processor inspired by jq
*   app-misc/[htmlq](https://github.com/mgdm/htmlq) | Like jq, but for HTML
*   app-misc/[jshon](https://github.com/keenerd/jshon) | JSON parser designed for maximum convenience within the shell
*   app-misc/[jsqry-cli2-bin](https://github.com/jsqry/jsqry-cli2) | CLI tool (similar to jq) to query JSON using sane DSL
*   app-misc/[kando-bin](https://github.com/kando-menu/kando) | A pie menu for the desktop
*   app-misc/[mcommander](https://github.com/blue-panels/mcommander) | M-Commander, based on GNU Midnight Commander
*   app-misc/[mime-types](https://github.com/InfrastructureServices/mailcap) | Provides /etc/mime.types file
*   app-misc/[mop](https://github.com/mop-tracker/mop) | Stock market tracker for hackers
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/pet.svg?header=)](https://repology.org/project/pet/versions) app-misc/[pet](https://github.com/knqyf263/pet) | Simple command-line snippet manager
*   app-misc/[tmux-autoreload](https://github.com/b0o/tmux-autoreload) | Automatically reload your tmux config file on change
*   app-misc/[tmux-battery](https://github.com/tmux-plugins/tmux-battery) | Plug and play battery percentage and icon indicator for Tmux
*   app-misc/[tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) | Continuous saving of tmux environment
*   app-misc/[tmux-copycat](https://github.com/tmux-plugins/tmux-copycat) | A plugin that enhances tmux search
*   app-misc/[tmux-cowboy](https://github.com/tmux-plugins/tmux-cowboy) | Kill hanging processes fast inside tmux pane
*   app-misc/[tmux-cpu](https://github.com/tmux-plugins/tmux-cpu) | Plug and play cpu percentage and icon indicator for Tmux
*   app-misc/[tmux-df](https://github.com/tassaron/tmux-df) | Tmux plugin to show disk space in the statusbar
*   app-misc/[tmux-fastcopy](https://github.com/abhinav/tmux-fastcopy) | Easymotion-style text copying for tmux
*   app-misc/[tmux-filter](https://github.com/MaximilianGaedig/tmux-filter) | Filter logs by some text or pattern
*   app-misc/[tmux-fpp](https://github.com/tmux-plugins/tmux-fpp) | Quickly open any path on terminal window in editor
*   app-misc/[tmux-fzf](https://github.com/sainnhe/tmux-fzf) | Use fzf to manage your tmux work environment
*   app-misc/[tmux-git-autofetch](https://github.com/thepante/tmux-git-autofetch) | Automatically fetches current opened git repositories
*   app-misc/[tmux-logging](https://github.com/tmux-plugins/tmux-logging) | Easy logging and screen capturing for Tmux
*   app-misc/[tmux-maildir-counter](https://github.com/tmux-plugins/tmux-maildir-counter) | Plugin that counts files on a specific mail directory
*   app-misc/[tmux-menus](https://github.com/jaclu/tmux-menus) | Popup menus for tmux to help with managing your environment
*   app-misc/[tmux-mighty-scroll](https://github.com/noscript/tmux-mighty-scroll) | Seamless mouse scroll in tmux
*   app-misc/[tmux-named-snapshot](https://github.com/spywhere/tmux-named-snapshot) | A tmux-resurrect extension for named snapshot support
*   app-misc/[tmux-nerd-font-window-name](https://github.com/joshmedeski/tmux-nerd-font-window-name) | Nerd Font icons for your tmux windows
*   app-misc/[tmux-net-speed](https://github.com/tmux-plugins/tmux-net-speed) | Tmux plugin to monitor upload and download speed
*   app-misc/[tmux-newsboat](https://github.com/tmux-plugins/tmux-newsboat) | Display newsboat counters in tmux status line
*   app-misc/[tmux-notify](https://github.com/rickstaa/tmux-notify) | Tmux plugin to notify about finished processes
*   app-misc/[tmux-online-status](https://github.com/tmux-plugins/tmux-online-status) | Tmux plugin that displays online status
*   app-misc/[tmux-open](https://github.com/tmux-plugins/tmux-open) | Tmux key bindings for quick opening of file or url
*   app-misc/[tmux-pain-control](https://github.com/tmux-plugins/tmux-pain-control) | Standard pane key-bindings for tmux
*   app-misc/[tmux-plugin-manager](https://github.com/tmux-plugins/tpm) | Tmux Plugin Manager
*   app-misc/[tmux-powerline](https://github.com/erikw/tmux-powerline) | A hackable status bar for tmux
*   app-misc/[tmux-power-zoom](https://github.com/jaclu/tmux-power-zoom) | Zoom pane to separate window, and unzoom it back
*   app-misc/[tmux-prefix-highlight](https://github.com/tmux-plugins/tmux-prefix-highlight) | Tmux plugin for highlights by tmux prefix key
*   app-misc/[tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) | Persists tmux environment across system restarts
*   app-misc/[tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) | Basic tmux settings everyone can agree on
*   app-misc/[tmux-sessionist](https://github.com/tmux-plugins/tmux-sessionist) | Lightweight tmux utils for manipulating sessions
*   app-misc/[tmux-sidebar](https://github.com/tmux-plugins/tmux-sidebar) | A sidebar with the directory tree for tmux
*   app-misc/[tmux-suspend](https://github.com/MunifTanjim/tmux-suspend) | Suspend local tmux session
*   app-misc/[tmux-urlview](https://github.com/tmux-plugins/tmux-urlview) | Quickly open any url in tmux pane
*   app-misc/[tmux-yank](https://github.com/tmux-plugins/tmux-yank) | Tmux plugin for copying to system clipboard
*   app-misc/[topfew](https://github.com/timbray/topfew) | Finds most often fields in a stream of records
*   app-misc/[up](https://github.com/akavel/up) | Tool for writing Linux pipes with instant live preview
*   app-misc/[xsv](https://github.com/BurntSushi/xsv) | A fast CSV command line toolkit
*   app-misc/[xq](https://github.com/sibprogrammer/xq) | Command-line JSON processor for binary data
*   app-office/[obsidian](https://obsidian.md/) | A knowledge base of plain text Markdown files
*   app-office/[tradingview](https://www.tradingview.com/desktop/) | A charting platform for traders and investors
*   app-office/[webull-desktop](https://www.webull.com/introduce/desktop-native) | Invest in stocks, ETFs, and options with Webull Financial
*   app-shells/[fpp](https://github.com/facebook/pathpicker) | Command line tool to select files out of bash output
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/peco.svg?header=)](https://repology.org/project/peco/versions) app-shells/[peco](https://github.com/peco/peco) | Simplistic interactive filtering tool
*   app-shells/[tlog](https://github.com/Scribery/tlog) | Terminal I/O logger
*   app-text/[confget](https://devel.ringlet.net/textproc/confget/) | Read variables from INI-style configuration files
*   app-text/[csvlens](https://github.com/YS-L/csvlens) | Command line csv viewer
*   app-text/[keening](https://github.com/SpiderX/keening) | A simple command line pastebin designed to be used together with ssh
*   dev-build/[build2](https://build2.org) | Cross-platform toolchain for building and packaging C++ code
*   dev-build/[lito](https://github.com/litocpp/lito) | Module-first C++ build tool with manifest
*   dev-build/[qtilitools](https://github.com/qtilities/qtilitools) | Scripts/commands used in the Qtilities organization
*   dev-cpp/[belr](https://gitlab.linphone.org/BC/public/belr) | Language recognition library by Belledonne Communications
*   dev-cpp/[commoncpp2](http://www.gnu.org/software/commoncpp/) | GNU Common C++ 2
*   dev-cpp/[frozen](https://github.com/serge-sans-paille/frozen) | A header-only, constexpr alternative to gperf for C++14 users
*   dev-cpp/[jsoncpp](https://github.com/open-source-parsers/jsoncpp) | CMake files for C++ JSON reader and writer
*   dev-cpp/[libxsd](https://www.codesynthesis.com/products/xsd/) | A cross-platform W3C XML Schema to C++ data binding compiler library
*   dev-cpp/[libxsd-frontend](https://www.codesynthesis.com/projects/libxsd-frontend/) | A compiler frontend for the W3C XML Schema definition language
*   dev-cpp/[libcutl](https://www.codesynthesis.com/projects/libcutl/) | A collection of C++ libraries (successor of libcult)
*   dev-cpp/[span](https://github.com/tcbrindle/span) | Implementation of C++20's std::span for older compilers
*   dev-cpp/[string-view-lite](https://github.com/martinmoene/string-view-lite) | A single-file header-only version of a C++17-like string_view
*   dev-cpp/[xsd](https://www.codesynthesis.com/products/xsd/) | A cross-platform W3C XML Schema to C++ data binding compiler
*   dev-db/[datanymizer](https://github.com/datanymizer/datanymizer) | Powerful database anonymizer with flexible rules
*   dev-db/[dbcrossbar](https://www.dbcrossbar.org) | Copy tabular data between databases, CSV files and cloud storage
*   dev-db/[dbgate-bin](https://github.com/dbgate/dbgate) | Database manager for MySQL, PostgreSQL, SQL Server and MongoDB
*   dev-db/[dummy_seclabel](https://github.com/postgres/postgres) | Regression testing of the SECURITY LABEL
*   dev-db/[dynamodb-shell](https://github.com/awslabs/dynamodb-shell) | A command line client (shell) for AWS DynamoDB
*   dev-db/[dynein](https://github.com/awslabs/dynein) | DynamoDB Command Line Interface
*   dev-db/[go-sqlcmd](https://github.com/microsoft/go-sqlcmd) | CLI for SQL Server and Azure SQL
*   dev-db/[ip4r](https://github.com/RhodiumToad/ip4r) | IP address and IP range index types for PostgreSQL
*   dev-db/[libodb](https://codesynthesis.com/products/odb/) | Common ODB runtime library
*   dev-db/[libodb-sqlite](https://codesynthesis.com/products/odb/) | ODB SQLite runtime library
*   dev-db/[litestream](https://github.com/benbjohnson/litestream) | Streaming replication for SQLite
*   dev-db/[msodbcsql](https://learn.microsoft.com/en-us/sql/connect/odbc/microsoft-odbc-driver-for-sql-server) | Microsoft ODBC Driver for SQL Server
*   dev-db/[mssql-cli](https://github.com/dbcli/mssql-cli) | CLI for SQL Server Database
*   dev-db/[mssql-tools](https://learn.microsoft.com/en-us/sql/tools/overview-sql-tools?view=sql-server-ver17) | Microsoft SQL Server Tools for Linux
*   dev-db/[pg_cron](https://github.com/citusdata/pg_cron) | Run periodic jobs in PostgreSQL
*   dev-db/[pg_hint_plan](https://github.com/ossc-db/pg_hint_plan) | Manually force decisions in execution plans of PostgreSQL
*   dev-db/[odb](https://codesynthesis.com/products/odb/) | ODB SQLite runtime library
*   dev-db/[odyssey](https://github.com/yandex/odyssey) | Scalable PostgreSQL connection pooler
*   dev-db/[pgaudit](https://github.com/pgaudit/pgaudit) | PostgreSQL Audit Extension
*   dev-db/[pg-safeupdate](https://github.com/eradman/pg-safeupdate) | PostgreSQL extension that requires criteria for UPDATE and DELETE
*   dev-db/[pg_profile](https://github.com/zubkov-andrei/pg_profile) | Postgres historic performance reports
*   dev-db/[pg_repack](https://github.com/reorg/pg_repack) | PostgreSQL extension for data reorganization
*   dev-db/[pg_squeeze](https://github.com/cybertec-postgresql/pg_squeeze) | A PostgreSQL extension for automatic bloat cleanup
*   dev-db/[pg_timetable](https://github.com/cybertec-postgresql/pg_timetable) | Advanced scheduling for PostgreSQL
*   dev-db/[pgcenter](https://github.com/lesovsky/pgcenter) | Command-line admin tool for observing and troubleshooting Postgres
*   dev-db/[pgloader](https://github.com/dimitri/pgloader) | A data loading tool for PostgreSQL, using the COPY command
*   dev-db/[postgresql_anonymizer](https://gitlab.com/dalibo/postgresql_anonymizer) | Anonymization & Data Masking for PostgreSQL
*   dev-db/[sqlbench](https://github.com/felixge/sqlbench) | Measures and compares execution time of one or more SQL queries
*   dev-db/[sqlpackage](https://docs.microsoft.com/en-us/sql/tools/sqlpackage/sqlpackage?view=sql-server-ver17) | Automates SQL Server database development tasks
*   dev-db/[soci](https://github.com/SOCI/soci) | Database access library for C++
*   dev-db/[step-badger](https://github.com/lukasz-lobocki/step-badger) | Exporting data out of the badger database of step-ca
*   dev-db/[tableplus](https://tableplus.com) | Modern, native, and friendly GUI tool for relational databases
*   dev-db/[usql](https://github.com/xo/usql) | Universal command-line interface for SQL databases
*   dev-haskell/[aeson-jsonpath](https://github.com/taimoorzaeem/aeson-jsonpath) | Parse and run JSONPath queries on Aeson documents
*   dev-haskell/[aeson-qq](https://github.com/sol/aeson-qq) | JSON quasiquoter for Haskell
*   dev-haskell/[authenticate-oauth](https://github.com/yesodweb/authenticate) | Library to authenticate with OAuth for Haskell web applications
*   dev-haskell/[auto-update](https://github.com/yesodweb/wai) | Efficiently run periodic, on-demand actions
*   dev-haskell/[base-prelude](https://github.com/nikita-volkov/base-prelude) | The most complete prelude formed only from the base package
*   dev-haskell/[binary-parser](https://github.com/nikita-volkov/binary-parser) | A highly-efficient but limited parser API for bytestrings
*   dev-haskell/[bytestring-strict-builder](https://github.com/nikita-volkov/bytestring-strict-builder) | An efficient strict bytestring builder
*   dev-haskell/[bytestring-tree-builder](https://github.com/nikita-volkov/bytestring-tree-builder) | A ByteString builder implementation based on the binary tree
*   dev-haskell/[cache](https://github.com/hverr/haskell-cache) | An in-memory key/value store with expiration support
*   dev-haskell/[cipher-aes128](https://github.com/TomMD/cipher-aes128) | AES and common modes using AES-NI when available
*   dev-haskell/[colourista](https://github.com/kowainik/colourista) | Convenient interface for printing colourful messages
*   dev-haskell/[concise](https://github.com/frasertweedale/hs-concise) | Utilities for Control.Lens.Cons
*   dev-haskell/[configurator-pg](https://github.com/robx/configurator-pg) | Reduced parser for configurator-ng config files
*   dev-haskell/[contravariant-extras](https://github.com/nikita-volkov/contravariant-extras) | Extras for the contravariant package
*   dev-haskell/[conversion](https://github.com/nikita-volkov/conversion) | Universal converter between values of different types
*   dev-haskell/[conversion-bytestring](https://github.com/nikita-volkov/conversion-bytestring) | Conversion instances for the bytestring library
*   dev-haskell/[conversion-text](https://github.com/nikita-volkov/conversion-text) | Conversion instances for the text library
*   dev-haskell/[commutative-semigroups](https://github.com/obsidiansystems/commutative-semigroups) | Commutative semigroups
*   dev-haskell/[cpphs](https://github.com/haskell-pkg-janitors/cpphs) | A liberalised re-implementation of cpp, the C pre-processor
*   dev-haskell/[crypto-pubkey-types](https://github.com/vincenthz/hs-crypto-pubkey-types) | Generic cryptography Public keys algorithm types
*   dev-haskell/[cryptohash-cryptoapi](https://github.com/vincenthz/hs-cryptohash-cryptoapi) | Crypto-api interfaces for cryptohash
*   dev-haskell/[daemons](https://github.com/scvalex/daemons) | Daemons in Haskell made fun and easy
*   dev-haskell/[data-bword](https://github.com/mvv/data-bword) | Extra operations on binary words of fixed length
*   dev-haskell/[data-checked](https://github.com/mvv/data-checked) | Type-indexed runtime-checked properties for Haskell
*   dev-haskell/[data-dword](https://github.com/mvv/data-dword) | Stick two binary words together to get a bigger one
*   dev-haskell/[data-endian](https://github.com/mvv/data-endian) | Endian-sensitive data
*   dev-haskell/[data-serializer](https://github.com/mvv/data-serializer) | Common API for Haskell serialization libraries
*   dev-haskell/[data-sketches](https://github.com/iand675/datasketches-haskell) | Stochastic streaming algorithms for approximate computation
*   dev-haskell/[data-sketches-core](https://github.com/iand675/datasketches-haskell) | Stochastic streaming algorithms for approximate computation
*   dev-haskell/[data-textual](https://github.com/mvv/data-textual) | Human-friendly textual representations for Haskell
*   dev-haskell/[deepseq](https://github.com/haskell/deepseq) | Deep evaluation of data structures
*   dev-haskell/[deferred-folds](https://github.com/nikita-volkov/deferred-folds) | Abstractions over deferred folds
*   dev-haskell/[doctest-parallel](https://github.com/martijnbastiaan/doctest-parallel) | Test interactive Haskell examples
*   dev-haskell/[drbg](https://github.com/TomMD/DRBG) | Deterministic random bit generator (aka PRNG)
*   dev-haskell/[either](https://github.com/ekmett/either) | An either monad transformer
*   dev-haskell/[expiring-cache-map](https://codeberg.org/elblake/expiring-cache-map) | General purpose simple caching
*   dev-haskell/[filelock](https://github.com/haskell-pkg-janitors/filelock) | Portable interface to file locking
*   dev-haskell/[focus](https://github.com/nikita-volkov/focus) | Manipulating elements of container data structures
*   dev-haskell/[fuzzyset](https://github.com/laserpants/fuzzyset-haskell) | A fuzzy string set implementation in Haskell
*   dev-haskell/[generic-monoid](https://hackage.haskell.org/package/generic-monoid) | Derive monoid instances for product types
*   dev-haskell/[ghc-exactprint](https://github.com/alanz/ghc-exactprint) | ExactPrint for GHC
*   dev-haskell/[gitrev](https://github.com/acfoltzer/gitrev) | Compile git revision info into Haskell projects
*   dev-haskell/[haskell-src](https://github.com/haskell-pkg-janitors/haskell-src) | Support for manipulating Haskell source code
*   dev-haskell/[hasql](https://github.com/nikita-volkov/hasql) | An efficient PostgreSQL driver with a flexible mapping API
*   dev-haskell/[hasql-dynamic-statements](https://github.com/nikita-volkov/hasql-dynamic-statements) | Dynamic statements for Hasql
*   dev-haskell/[hasql-implicits](https://github.com/nikita-volkov/hasql-implicits) | Implicit definitions for Hasql
*   dev-haskell/[hasql-notifications](https://github.com/diogob/hasql-notifications) | PostgreSQL Asynchronous notification
*   dev-haskell/[hasql-pool](https://github.com/nikita-volkov/hasql-pool) | A pool of connections for Hasql
*   dev-haskell/[hasql-transaction](https://github.com/nikita-volkov/hasql-transaction) | Abstraction over transactions for Hasql
*   dev-haskell/[heredoc](https://hackage.haskell.org/package/heredoc) | multi-line string / here document using QuasiQuotes
*   dev-haskell/[hslogger](https://github.com/haskell-hvr/hslogger) | Versatile logging framework
*   dev-haskell/[hspec-api](https://github.com/hspec/hspec) | A Testing Framework for Haskell
*   dev-haskell/[hspec-expectations-lifted](https://github.com/hspec/hspec-expectations-lifted) | A version of hspec-expectations generalized to MonadIO
*   dev-haskell/[hspec-golden](https://github.com/stackbuilders/hspec-golden) | Golden tests for hspec
*   dev-haskell/[hspec-junit-formatter](https://github.com/freckle/hspec-junit-formatter) | A JUnit XML runner/formatter for hspec
*   dev-haskell/[hspec-wai-json](https://github.com/hspec/hspec-wai) | Testing JSON APIs with hspec-wai
*   dev-haskell/[htf](https://github.com/skogsbaer/HTF) | The Haskell Test Framework
*   dev-haskell/[hxt](https://github.com/UweSchmidt/hxt) | A collection of tools for processing XML with Haskell
*   dev-haskell/[hxt-charproperties](https://github.com/UweSchmidt/hxt) | Character properties and classes for XML and Unicode
*   dev-haskell/[hxt-regex-xmlschema](https://github.com/UweSchmidt/hxt) | A regular expression library for W3C XML Schema regular expressions
*   dev-haskell/[hxt-unicode](https://github.com/UweSchmidt/hxt) | Unicode en-/decoding functions for utf8, iso-latin-* and other encodings
*   dev-haskell/[ilist](https://github.com/brandonhamilton/ilist) | Index-related functions for lists
*   dev-haskell/[indexed-profunctors](https://github.com/well-typed/optics) | Utilities for indexed profunctors
*   dev-haskell/[insert-ordered-containers](https://github.com/phadej/insert-ordered-containers) | Associative containers retating insertion order for traversals
*   dev-haskell/[interpolatedstring-perl6](https://github.com/audreyt/interpolatedstring-perl6) | QuasiQuoter for Perl6 style multi-line interpolated
*   dev-haskell/[iso8601-time](https://github.com/nh2/iso8601-time) | Convert to/from the ISO 8601 time format
*   dev-haskell/[isomorphism-class](https://github.com/nikita-volkov/isomorphism-class) | Isomorphism typeclass solving the conversion problem
*   dev-haskell/[jose](https://github.com/frasertweedale/hs-jose) | Haskell JOSE and JWT library
*   dev-haskell/[jose-jwt](https://github.com/tekul/jose-jwt) | JSON Object Signing and Encryption Library
*   dev-haskell/[json-ast](https://github.com/nikita-volkov/json-ast) | Universal JSON AST datastructure
*   dev-haskell/[keys](https://github.com/ekmett/keys) | Keyed functors and containers
*   dev-haskell/[language-docker](https://github.com/hadolint/language-docker) | Haskell Dockerfile parser, pretty-printer and EDSL
*   dev-haskell/[lawful-conversions](https://github.com/nikita-volkov/lawful-conversions) | Lawful typeclasses for bidirectional conversion between types
*   dev-haskell/[lens-aeson](https://github.com/lens/lens-aeson) | Law-abiding lenses for aeson
*   dev-haskell/[list-t](https://github.com/nikita-volkov/list-t) | ListT done right
*   dev-haskell/[loch-th](https://github.com/liskin/loch-th) | Support for precise error locations in source files
*   dev-haskell/[managed](https://hackage.haskell.org/package/managed) | A monad for managed values
*   dev-haskell/[mime-mail](https://github.com/snoyberg/mime-mail) | Compose MIME email messages
*   dev-haskell/[minisat](https://hackage.haskell.org/package/minisat) | A Haskell bundle of the Minisat SAT solver
*   dev-haskell/[modern-uri](https://github.com/mrkkrp/modern-uri) | Modern library for working with URIs
*   dev-haskell/[monad-time](https://github.com/scrive/monad-time) | Type class for monads which carry the notion of the current time
*   dev-haskell/[monoid-subclasses](https://github.com/blamario/monoid-subclasses) | Subclasses of Monoid
*   dev-haskell/[mtl-prelude](https://github.com/nikita-volkov/mtl-prelude) | Reexports of most definitions from mtl and transformers
*   dev-haskell/[neat-interpolation](https://github.com/nikita-volkov/neat-interpolation) | Quasiquoter for neat and simple multiline text interpolation
*   dev-haskell/[network-ip](https://github.com/mvv/network-ip) | Internet Protocol data structures
*   dev-haskell/[optics-core](https://github.com/well-typed/optics) | Optics as an abstract interface
*   dev-haskell/[optics-extra](https://github.com/well-typed/optics) | Extra utilities and instances for optics-core
*   dev-haskell/[optics-th](https://github.com/well-typed/optics) | Optics as an abstract interface
*   dev-haskell/[optional-args](https://hackage.haskell.org/package/optional-args) | Optional function arguments
*   dev-haskell/[pipes](https://github.com/Gabriella439/pipes) | Compositional pipelines
*   dev-haskell/[placeholders](https://github.com/ahammar/placeholders) | Placeholders for use while developing Haskell code
*   dev-haskell/[pointed](https://github.com/ekmett/pointed) | Pointed and copointed data
*   dev-haskell/[polyparse](https://github.com/haskell-pkg-janitors/polyparse) | A variety of alternative parser combinator libraries
*   dev-haskell/[port-utils](https://github.com/jfischoff/port-utils) | Utilities for creating and waiting on ports
*   dev-haskell/[postgresql-binary](https://github.com/nikita-volkov/postgresql-binary) | Encoders and decoders for the PostgreSQL's binary format
*   dev-haskell/[postgresql-libpq](https://github.com/haskellari/postgresql-libpq) | low-level binding to libpq
*   dev-haskell/[postgresql-libpq-configure](https://github.com/haskellari/postgresql-libpq) | A low-level binding to libpq to configure based provider
*   dev-haskell/[postgresql-libpq-pkgconfig](https://github.com/haskellari/postgresql-libpq) | A low-level binding to libpq for pkg-config based provider
*   dev-haskell/[postgres-options](https://github.com/jfischoff/postgres-options) | An Options type for PostgreSQL
*   dev-haskell/[postgresql-simple](https://github.com/haskellari/postgresql-libpq) | Mid-Level PostgreSQL client library
*   dev-haskell/[primes](https://github.com/sebfisch/primes) | Efficient, purely functional generation of prime numbers
*   dev-haskell/[pretty-simple](https://github.com/cdepillabout/pretty-simple) | Haskell data types that have a Show instance
*   dev-haskell/[prettyclass](https://hackage.haskell.org/package/prettyclass) | Pretty printing class similar to Show
*   dev-haskell/[primitive-extras](https://github.com/nikita-volkov/primitive-extras) | Extras for the primitive library
*   dev-haskell/[primitive-unlifted](https://github.com/haskell-primitive/primitive-unlifted) | Primitive GHC types with unlifted types inside
*   dev-haskell/[prometheus-client](https://github.com/fimad/prometheus-haskell) | Haskell client library for exposing prometheus.io metrics
*   dev-haskell/[prometheus-metrics-ghc](https://github.com/fimad/prometheus-haskell) | Haskell client library for exposing prometheus.io metrics
*   dev-haskell/[protolude](https://github.com/sdiehl/protolude) | A sensible starting Prelude template
*   dev-haskell/[ptr](https://github.com/nikita-volkov/ptr) | Abstractions for operations on pointers
*   dev-haskell/[puresat](https://github.com/phadej/puresat) | Pure Haskell SAT-solver
*   dev-haskell/[ram](https://github.com/jappeace/ram) | memory and related abstraction stuff
*   dev-haskell/[random-shuffle](https://hackage.haskell.org/package/random-shuffle) | Random shuffle implementation
*   dev-haskell/[ranged-sets](https://github.com/PaulJohnson/Ranged-sets) | Ranged sets for Haskell
*   dev-haskell/[rebase](https://github.com/nikita-volkov/rebase) | A more progressive alternative to the 'base' package
*   dev-haskell/[req](https://github.com/mrkkrp/req) | Easy-to-use, type-safe, expandable, high-level HTTP client library
*   dev-haskell/[rerebase](https://github.com/nikita-volkov/rerebase) | Reexports from 'base' with a bunch of other standard libraries
*   dev-haskell/[rsa](https://github.com/GaloisInc/RSA) | Implementation of RSA, using the padding schemes of PKCS#1 v2.1
*   dev-haskell/[scotty](https://github.com/scotty-web/scotty) | Haskell web framework
*   dev-haskell/[scrypt](https://github.com/informatikr/scrypt) | Stronger password hashing via sequential memory-hard functions
*   dev-haskell/[selective](https://github.com/snowleopard/selective) | Selective applicative functors
*   dev-haskell/[semver](https://github.com/brendanhay/semver) | Representation, manipulation, and serialisation of Semantic Versions
*   dev-haskell/[spdx](https://github.com/phadej/spdx) | SPDX license expression language Representation, manipulation, and serialisation of Semantic Versions
*   dev-haskell/[stm-hamt](https://github.com/nikita-volkov/stm-hamt) | STM-specialised Hash Array Mapped Trie
*   dev-haskell/[strict-list](https://github.com/nikita-volkov/strict-list) | Strict linked list
*   dev-haskell/[swagger2](https://github.com/GetShopTV/swagger2) | Swagger 2.0 data model
*   dev-haskell/[tasty-discover](https://github.com/haskell-works/tasty-discover) | Test discovery for the tasty framework
*   dev-haskell/[tasty-hspec](https://github.com/mitchellwrosen/tasty-hspec) | Hspec support for the Tasty test framework
*   dev-haskell/[template-haskell-compat-v0208](https://github.com/nikita-volkov/template-haskell-compat-v0208) | Backward-compatibility layer for Template Haskell newer than 2.8
*   dev-haskell/[text-builder](https://github.com/nikita-volkov/text-builder) | Efficient strict text builder
*   dev-haskell/[text-builder-core](https://github.com/nikita-volkov/text-builder-core) | Internals of text-builder
*   dev-haskell/[text-builder-dev](https://github.com/nikita-volkov/text-builder-dev) | Edge of developments for text-builder
*   dev-haskell/[text-latin1](https://github.com/mvv/text-latin1) | Latin-1 (including ASCII) utility functions for Haskell
*   dev-haskell/[text-metrics](https://github.com/mrkkrp/text-metrics) | Calculate various string metrics efficiently in Haskell
*   dev-haskell/[text-printer](https://github.com/mvv/text-printer) | Abstract interace for Haskell text builders/printers
*   dev-haskell/[testcontainers](https://github.com/testcontainers/testcontainers-hs) | Docker containers for your integration tests
*   dev-haskell/[testcontainers-postgresql](https://github.com/nikita-volkov/testcontainers-postgresql) | Testcontainers integration for PostgreSQL
*   dev-haskell/[timerep](https://github.com/HugoDaniel/timerep) | Parse and display time according to some RFCs
*   dev-haskell/[tmp-postgres](https://github.com/jfischoff/tmp-postgres) | Create temporary postgres instances
*   dev-haskell/[tuple](https://github.com/augustss/tuple) | Various functions on tuples
*   dev-haskell/[turtle](https://hackage.haskell.org/package/turtle) | Shell programming, Haskell-style
*   dev-haskell/[tz](https://github.com/ysangkok/haskell-tz) | Efficient time zone handling
*   dev-haskell/[tzdata](https://github.com/ysangkok/haskell-tzdata) | Distribution of the standard time zone database
*   dev-haskell/[type-hint](https://github.com/mvv/type-hint) | Haskell library for helping type inference by using proxy values
*   dev-haskell/[tzdata](https://github.com/nilcons/haskell-tzdata) | Distribution of the standard time zone database
*   dev-haskell/[uri-bytestring](https://github.com/Soostone/uri-bytestring) | Haskell URI parsing as ByteStrings
*   dev-haskell/[vector-instances](https://github.com/ekmett/vector-instances) | Additional Instances for Data.Vector
*   dev-haskell/[wai-middleware-static](https://github.com/scotty-web/wai-middleware-static) | WAI middleware that serves requests to static files
*   dev-haskell/[xmlgen](https://github.com/skogsbaer/xmlgen) | Fast XML generation library
*   dev-java/[classgraph](https://github.com/classgraph/classgraph) | An uber-fast parallelized Java classpath scanner and module scanner
*   dev-java/[jetty-http](https://github.com/jetty/jetty.project) | HTTP implementation library for Eclipse Jetty
*   dev-java/[jetty-io](https://github.com/jetty/jetty.project) | Non-blocking I/O library for Eclipse Jetty
*   dev-java/[jetty-jmx](https://github.com/jetty/jetty.project) | JMX integration library for Eclipse Jetty
*   dev-java/[jetty-server](https://github.com/jetty/jetty.project) | HTTP server implementation for Eclipse Jetty
*   dev-java/[jetty-util](https://github.com/jetty/jetty.project) | Common utility library for Eclipse Jetty
*   dev-java/[tomcat-api](https://tomcat.apache.org/) | Core Apache Tomcat interfaces and classes
*   dev-java/[tomcat-el-api](https://tomcat.apache.org/) | Apache Tomcat EL API
*   dev-java/[tomcat-embed-el](https://tomcat.apache.org/) | Apache Tomcat embedded Expression Language engine
*   dev-java/[tomcat-jasper](https://tomcat.apache.org/) | Apache Tomcat Jasper JSP engine
*   dev-java/[tomcat-jasper-el](https://tomcat.apache.org/) | Apache Tomcat Jasper Expression Language engine
*   dev-java/[tomcat-jsp-api](https://tomcat.apache.org/) | Apache Tomcat JSP API
*   dev-java/[tomcat-juli](https://tomcat.apache.org/) | Apache Tomcat JULI logging implementation
*   dev-java/[tomcat-servlet-api](https://tomcat.apache.org/) | Apache Tomcat Servlet API
*   dev-java/[tomcat-util](https://tomcat.apache.org/) | Apache Tomcat utility library
*   dev-java/[tomcat-util-scan](https://tomcat.apache.org/) | Apache Tomcat scanning utilities
*   dev-libs/[QmlMaterial](https://github.com/hypengw/QmlMaterial) | Material Design for QML
*   dev-libs/[belcard](https://gitlab.linphone.org/BC/public/belcard) | VCard standard format manipulation library
*   dev-libs/[belle-sip](https://gitlab.linphone.org/BC/public/belle-sip) | SIP (RFC3261) implementation
*   dev-libs/[ccrtp](https://www.gnu.org/software/ccrtp/) | GNU ccRTP - Implementation of the IETF real-time transport protocol
*   dev-libs/[ucommon](https://www.gnu.org/software/commoncpp/) | A class framework that was specifically designed for telephony applications
*   dev-libs/[dstu-engine](https://github.com/dstucrypt/dstu-engine) | OpenSSL engine for DSTU 4145
*   dev-libs/[fastText](https://github.com/facebookresearch/fastText) | Library for fast text representation and classification
*   dev-libs/[intel-dfp](https://www.intel.com/content/www/us/en/developer/articles/tool/intel-decimal-floating-point-math-library.html) | Intel Decimal Floating-Point Math Library
*   dev-libs/[libbson](https://github.com/mongodb/mongo-c-driver/tree/master/src/libbson) | Library routines related to building,parsing and iterating BSON documents
*   dev-libs/[libcommuni](https://communi.github.io) | A cross-platform IRC framework written with Qt
*   dev-libs/[libdatrie](https://github.com/tlwg/libdatrie) | Double-Array Trie Library
*   dev-libs/[libdict](https://github.com/rtbrick/libdict) | C library of key-value data structures
*   dev-libs/[libdigidocpp](https://github.com/open-eid/libdigidocpp) | Library for handling digitally signed documents
*   dev-libs/[libfixposix](https://github.com/sionescu/libfixposix) | Thin wrapper over POSIX syscalls
*   dev-libs/[liblinphone](https://gitlab.linphone.org/BC/public/liblinphone) | SIP library supporting voice/video calls and text messaging
*   dev-libs/[libmongocrypt](https://github.com/mongodb/libmongocrypt) | C library for Client Side and Queryable Encryption in MongoDB
*   dev-libs/[libopenrazer](https://github.com/z3ntu/libopenrazer) | Qt wrapper around the D-Bus API from OpenRazer
*   dev-libs/[libstudxml](https://codesynthesis.com/projects/libstudxml/) | Streaming XML pull parser and streaming XML serializer
*   dev-libs/[libthai](https://github.com/tlwg/libthai) | A a set of Thai language support routines
*   dev-libs/[lief](https://github.com/lief-project/LIEF) | Library to Instrument Executable Formats (C++, Python, Rust)
*   dev-libs/[lime](https://gitlab.linphone.org/BC/public/lime) | C++ library implementing Open Whisper System Signal protocol
*   dev-libs/[njs](https://github.com/nginx/njs) | NGINX JavaScript
*   dev-libs/[modest](https://github.com/lexborisov/modest) | Fast HTML renderer
*   dev-libs/[mongo-c-driver](https://github.com/mongodb/mongo-c-driver) | Client library written in C for MongoDB
*   dev-libs/[qmltermwidget](https://github.com/Swordfish90/qmltermwidget) | QML port of qtermwidget
*   dev-libs/[rustc-demangle](https://github.com/rust-lang/rustc-demangle) | Library for Rust symbol demangling
*   dev-libs/[spirv-reflect](https://github.com/KhronosGroup/SPIRV-Reflect) | Provides a C/C++ reflection API for SPIR-V shader bytecode
*   dev-libs/[xml-security-c](https://santuario.apache.org) | Apache C++ XML security libraries
*   dev-libs/[zrtpcpp](https://github.com/wernerd/ZRTPCPP) | VCard standard format manipulation library
*   dev-lisp/[3bmd](https://github.com/3b/3bmd) | Markdown processor in Common Lisp using Esrap parser
*   dev-lisp/[access](https://github.com/AccelerationNet/access) | A common lisp library to unify access to common data-structures
*   dev-lisp/[anaphora](https://github.com/spwhitton/anaphora) | The anaphoric macro collection from Hell
*   dev-lisp/[arnesi](https://github.com/AccelerationNet/arnesi) | A bag-of-tools utilities library
*   dev-lisp/[asdf-finalizers](https://gitlab.common-lisp.net/asdf/asdf-finalizers) | Portable simple API to work with backtraces in Common Lisp
*   dev-lisp/[asdf-flv](https://github.com/didierverna/asdf-flv) | ASDF extension to provide support for file-local variables
*   dev-lisp/[asdf-system-connections](https://github.com/lisp-maintainers/asdf-system-connections) | Auto-loading of Common Lisp systems
*   dev-lisp/[babel](https://github.com/cl-babel/babel) | A charset encoding/decoding library
*   dev-lisp/[bordeaux-threads](https://github.com/sionescu/bordeaux-threads) | Portable shared-state concurrency for Common Lisp
*   dev-lisp/[buildapp](https://github.com/xach/buildapp) | Buildapp makes it easy to build application executables with SBCL
*   dev-lisp/[cffi](https://github.com/cffi/cffi) | The Common Foreign Function Interface
*   dev-lisp/[chipz](https://github.com/sharplispers/chipz) | A library for decompressing deflate, zlib, and gzip data
*   dev-lisp/[chunga](https://github.com/edicl/chunga) | Portable chunked streams for Common Lisp
*   dev-lisp/[cl-abnf](https://github.com/dimitri/cl-abnf) | Common Lisp ABNF Parser Generator
*   dev-lisp/[cl-ansi-text](https://github.com/pnathan/cl-ansi-text) | ANSI control string characters, focused on color
*   dev-lisp/[cl-base64](https://tracker.debian.org/pkg/cl-base64) | Common Lisp package to encode and decode base64 with URI support
*   dev-lisp/[cl-colors](https://github.com/tpapp/cl-colors) | Simple color library for Common Lisp
*   dev-lisp/[cl-colors2](https://codeberg.org/cage/cl-colors2) | Simple color library for Common Lisp
*   dev-lisp/[cl-containers](https://github.com/hraban/cl-containers) | Containers Library for Common Lisp
*   dev-lisp/[cl-csv](https://github.com/AccelerationNet/cl-csv) | A common lisp library providing easy csv reading and writing
*   dev-lisp/[cl-db3](https://github.com/dimitri/cl-db3) | A Common Lisp lib to read dbf files version 3
*   dev-lisp/[cl-difflib](https://github.com/wiseman/cl-difflib) | A Common Lisp library for computing differences between sequences
*   dev-lisp/[cl-fad](https://github.com/edicl/cl-fad) | Portable pathname library for Common Lisp
*   dev-lisp/[cl-graph](https://github.com/hraban/cl-graph) | Common Lisp library for manipulating graphs
*   dev-lisp/[cl-html-diff](https://github.com/wiseman/cl-html-diff) | A Common Lisp library for generating a human-readable diff
*   dev-lisp/[cl-interpol](https://github.com/edicl/cl-interpol) | Common Lisp surface syntax niceties
*   dev-lisp/[cl-ixf](https://github.com/dimitri/cl-ixf) | Tools to handle IBM PC version of IXF file format
*   dev-lisp/[cl-json](https://github.com/sharplispers/cl-json) | Json encoder and decoder for Common-Lisp
*   dev-lisp/[cl-l10n](https://gitlab.common-lisp.net/cl-l10n/cl-l10n) | Portable CL Locale Support
*   dev-lisp/[cl-l10n-cldr](https://gitlab.common-lisp.net/cl-l10n/cl-l10n-cldr) | CLDR files for cl-l10n package
*   dev-lisp/[cl-log](https://www.cliki.net/cl-log) | Common Lisp general purpose logging utility
*   dev-lisp/[cl-markdown](https://gitlab.common-lisp.net/cl-markdown/cl-markdown) | Portable simple API to work with backtraces in Common Lisp
*   dev-lisp/[cl-mathstats](https://github.com/hraban/cl-mathstats) | An unordered collection of mathematical routines
*   dev-lisp/[cl-mssql](https://github.com/archimag/cl-mssql) | Common Lisp library for interacting with MS SQL databases
*   dev-lisp/[cl-mustache](https://github.com/kanru/cl-mustache) | Common Lisp Mustache Template Renderer
*   dev-lisp/[cl-pdf](https://github.com/mbattyani/cl-pdf) | Cross-platform Common Lisp library for generating PDF files
*   dev-lisp/[cl-plus-ssl](https://github.com/cl-plus-ssl/cl-plus-ssl) | A Common Lisp interface to OpenSSL
*   dev-lisp/[cl-sqlite](https://github.com/TeMPOraL/cl-sqlite) | Common Lisp binding for SQLite
*   dev-lisp/[cl-typesetting](https://github.com/mbattyani/cl-typesetting) | Common Lisp Typesetting system
*   dev-lisp/[cl-utilities](https://cl-utilities.common-lisp.dev) | A library of semi-standard utilities
*   dev-lisp/[cl-variates](https://gitlab.common-lisp.net/cl-variates/cl-variates) | Portable Common Lisp Random Number Generation
*   dev-lisp/[cl-who](https://github.com/edicl/cl-who) | Yet another Lisp markup language
*   dev-lisp/[closer-mop](https://closer.common-lisp.dev/closer-mop.html) | Common Lisp Metaobject Protocol compatibility layer
*   dev-lisp/[closure-common](https://github.com/sharplispers/closure-common) | An internal helper library for the closure web browser
*   dev-lisp/[clsql](https://github.com/sharplispers/clsql) | A multi-platform SQL interface for Common Lisp
*   dev-lisp/[clsql-helper](https://github.com/AccelerationNet/clsql-helper) | A Common Lisp library to smooth some of CLSQLs rough edges
*   dev-lisp/[clunit2](https://codeberg.org/cage/clunit2) | Common Lisp unit testing framework
*   dev-lisp/[collectors](https://github.com/AccelerationNet/collectors) | A Common lisp library providing collector macros
*   dev-lisp/[colorize](https://github.com/kingcons/colorize) | A Syntax Highlighting library
*   dev-lisp/[command-line-arguments](https://github.com/fare/command-line-arguments) | Trivial command-line argument parsing library for Common Lisp
*   dev-lisp/[contextl](https://codeberg.org/pcostanza/contextl) | CLOS extension for Context-oriented Programming
*   dev-lisp/[cxml](https://github.com/sharplispers/cxml) | An XML parser written in Common Lisp
*   dev-lisp/[data-table](https://github.com/AccelerationNet/data-table) | A Common Lisp data structure representing tabular data
*   dev-lisp/[documentation-utils](https://github.com/Shinmera/documentation-utils) | A few simple tools to help you with documenting your library
*   dev-lisp/[drakma](https://github.com/edicl/drakma) | HTTP client written in Common Lisp
*   dev-lisp/[dynamic-classes](https://github.com/hraban/dynamic-classes) | Dynamic class definition for Common Lisp
*   dev-lisp/[eos](https://github.com/adlai/Eos) | A unit test library for Common Lisp
*   dev-lisp/[esrap](https://github.com/scymtym/esrap) | Common Lisp packrat parser
*   dev-lisp/[fare-utils](https://gitlab.common-lisp.net/frideau/fare-utils) | A collection of small utilities by Fare Rideau
*   dev-lisp/[fiasco](https://github.com/joaotavora/fiasco) | A test framework for Common Lisp
*   dev-lisp/[fiveam](https://github.com/lispci/fiveam) | Common Lisp regression testing framework
*   dev-lisp/[flexi-streams](https://github.com/edicl/flexi-streams) | Flexible bivalent streams for Common Lisp
*   dev-lisp/[form-fiddle](https://github.com/Shinmera/form-fiddle) | A collection of utilities to destructure lambda forms
*   dev-lisp/[garbage-pools](https://github.com/archimag/garbage-pools) | Implementation pools for resource management
*   dev-lisp/[global-vars](https://github.com/lmj/global-vars) | Define efficient global variables in Common Lisp
*   dev-lisp/[html-encode](https://www.cliki.net/html-encode) | Common Lisp library for encoding text in various web-savvy formats
*   dev-lisp/[hu-dwim-asdf](https://github.com/hu-dwim/hu.dwim.asdf) | Common Lisp extensions to ASDF
*   dev-lisp/[hu-dwim-common](https://github.com/hu-dwim/hu.dwim.common) | Common Lisp package with code shared by all hu.dwim projects
*   dev-lisp/[hu-dwim-common-lisp](https://github.com/hu-dwim/hu.dwim.common-lisp) | A redefinition of the standard Common Lisp package
*   dev-lisp/[hu-dwim-computed-class](https://github.com/hu-dwim/hu.dwim.computed-class) | Constraint based change propagation with CLOS integration
*   dev-lisp/[hu-dwim-def](https://github.com/hu-dwim/hu.dwim.def) | One macro to define them all
*   dev-lisp/[hu-dwim-defclass-star](https://github.com/hu-dwim/hu.dwim.defclass-star) | A Common Lisp DEFCLASS* for less boilerplate
*   dev-lisp/[hu-dwim-delico](https://github.com/hu-dwim/hu.dwim.delico) | Delimited, interpreted shift-reset continuation
*   dev-lisp/[hu-dwim-graphviz](https://github.com/hu-dwim/hu.dwim.graphviz) | Graphviz layouting using CFFI bindings
*   dev-lisp/[hu-dwim-logger](https://github.com/hu-dwim/hu.dwim.logger) | Generic purpose logger utility
*   dev-lisp/[hu-dwim-partial-eval](https://github.com/hu-dwim/hu.dwim.partial-eval) | Customizable partial evaluation for Common Lisp
*   dev-lisp/[hu-dwim-perec](https://hub.darcs.net/hu.dwim/hu.dwim.perec) | RDBMS based persistent CLOS, an object relational mapping (ORM)
*   dev-lisp/[hu-dwim-presentation](https://hub.darcs.net/hu.dwim/hu.dwim.presentation) | Common Lisp component based GUI framework
*   dev-lisp/[hu-dwim-quasi-quote](https://github.com/hu-dwim/hu.dwim.quasi-quote) | Quasi quoted domain specific languages and transformations
*   dev-lisp/[hu-dwim-rdbms](https://hub.darcs.net/hu.dwim/hu.dwim.rdbms) | Relational database independent RDBMS and SQL abstractions
*   dev-lisp/[hu-dwim-serializer](https://github.com/hu-dwim/hu.dwim.serializer) | Generic serializer and deserializer for Common Lisp
*   dev-lisp/[hu-dwim-stefil](https://github.com/hu-dwim/hu.dwim.stefil) | A Simple Test Framework In Lisp
*   dev-lisp/[hu-dwim-syntax-sugar](https://github.com/hu-dwim/hu.dwim.syntax-sugar) | Framework to work with syntax sugars in Common Lisp
*   dev-lisp/[hu-dwim-uri](https://github.com/hu-dwim/hu.dwim.uri) | Uniform Resource Identifier in Common Lisp
*   dev-lisp/[hu-dwim-util](https://github.com/hu-dwim/hu.dwim.util) | Various utilities for Common Lisp
*   dev-lisp/[hu-dwim-walker](https://github.com/hu-dwim/hu.dwim.walker) | Customizable code walker for Common Lisp
*   dev-lisp/[hu-dwim-web-server](https://hub.darcs.net/hu.dwim/hu.dwim.web-server) | Common Lisp iolib based HTTP server
*   dev-lisp/[hu-dwim-zlib](https://github.com/hu-dwim/hu.dwim.zlib) | Common Lisp FFI wrapper for zlib
*   dev-lisp/[hunchentoot](https://github.com/edicl/hunchentoot) | Web server written in Common Lisp
*   dev-lisp/[idna](https://github.com/antifuchs/idna) | Common Lisp IDNA encding / decoding functions
*   dev-lisp/[ieee-floats](https://github.com/marijnh/ieee-floats) | Flexible bivalent streams for Common Lisp
*   dev-lisp/[iolib](https://github.com/sionescu/iolib) | Common Lisp I/O library
*   dev-lisp/[ironclad](https://www.cliki.net/ironclad) | A cryptographic toolkit written in Common Lisp
*   dev-lisp/[iterate](https://gitlab.common-lisp.net/iterate/iterate) | A common lisp ITERATE macro library
*   dev-lisp/[kmrcl](https://tracker.debian.org/pkg/cl-kmrcl) | General Utilities for Common Lisp Programs
*   dev-lisp/[language-codes](https://github.com/Shinmera/language-codes) | A simple library mapping ISO language codes to language names
*   dev-lisp/[let-plus](https://github.com/sharplispers/let-plus) | Common Lisp Destructuring extension of LET
*   dev-lisp/[lift](https://github.com/hraban/lift) | LIsp Framework for Testing
*   dev-lisp/[lisp-unit2](https://github.com/AccelerationNet/lisp-unit2) | A Test Framework for Common Lisp in the style of JUnit
*   dev-lisp/[lml2](https://tracker.debian.org/pkg/cl-lml2) | Lisp Markup Language
*   dev-lisp/[local-time](https://github.com/dlowe-net/local-time) | Time manipulation library for Common Lisp
*   dev-lisp/[lparallel](https://github.com/lmj/lparallel) | Parallelism for Common Lisp
*   dev-lisp/[lw-compat](https://codeberg.org/pcostanza/lw-compat) | A few utility functions from the LispWorks library
*   dev-lisp/[md5](https://github.com/pmai/md5) | Common Lisp implementation of the MD5 Message-Digest Algorithm
*   dev-lisp/[metabang-bind](https://github.com/hraban/metabang-bind) | Cacro that generalizes multiple-value-bind
*   dev-lisp/[metacopy](https://github.com/hraban/metacopy) | Flexible Common Lisp shallow/deep copy mechanism
*   dev-lisp/[metatilities-base](https://github.com/hraban/metatilities-base) | Metabang base set of core utilities
*   dev-lisp/[mgl-pax](https://github.com/melisgl/mgl-pax) | Common Lisp documentation system
*   dev-lisp/[moptilities](https://github.com/hraban/moptilities) | Compatibility layer for minor MOP implementation differences
*   dev-lisp/[multilang-documentation](https://github.com/Shinmera/multilang-documentation) | A drop-in replacement for cl:documentation
*   dev-lisp/[named-readtables](https://github.com/melisgl/named-readtables) | Flexible bivalent streams for Common Lisp
*   dev-lisp/[optima](https://github.com/m2ym/optima) | Optimized Pattern Matching Library for Common Lisp
*   dev-lisp/[parachute](https://github.com/Shinmera/parachute) | An extensible and cross-compatible testing framework
*   dev-lisp/[parse-number](https://github.com/sharplispers/parse-number) | Number parsing library
*   dev-lisp/[postmodern](https://marijnhaverbeke.nl/postmodern/) | A Common Lisp PostgreSQL programming interface
*   dev-lisp/[prove](https://github.com/fukamachi/prove) | Yet another unit testing framework for Common Lisp
*   dev-lisp/[ptester](https://tracker.debian.org/pkg/cl-ptester) | Portable test harness package
*   dev-lisp/[puri](https://tracker.debian.org/pkg/cl-puri) | Portable Universal Resource Indentifier Library
*   dev-lisp/[py-configparser](https://tracker.debian.org/pkg/cl-py-configparser) | ConfigParser Python module functionality in Common Lisp
*   dev-lisp/[pythonic-string-reader](https://github.com/smithzvk/pythonic-string-reader) | A simple and unintrusive read table modification
*   dev-lisp/[qmynd](https://github.com/qitab/qmynd) | MySQL Native Driver for Common Lisp
*   dev-lisp/[quri](https://github.com/fukamachi/quri) | Yet another URI library for Common Lisp
*   dev-lisp/[rfc2109](https://gitlab.common-lisp.net/rfc2109/rfc2109) | Common Lisp RFC2109 compliant cookies
*   dev-lisp/[rfc2388](https://github.com/jdz/rfc2388) | An implementation of RFC 2388 in Common Lisp
*   dev-lisp/[rfc2388-binary](https://gitlab.common-lisp.net/ucw/rfc2388-binary) | Parsing multipart/form-data data streams library
*   dev-lisp/[rt](https://www.cliki.net/rt) | Common Lisp regression tester from MIT
*   dev-lisp/[salza2](https://github.com/xach/salza2) | Compressed data in the ZLIB, DEFLATE, or GZIP data formats
*   dev-lisp/[slime](https://github.com/slime/slime) | The Superior Lisp Interaction Mode for Emacs
*   dev-lisp/[split-sequence](https://www.cliki.net/split-sequence) | Functions to partition a Common Lisp sequence
*   dev-lisp/[swap-bytes](https://github.com/sionescu/swap-bytes) | Efficient endianness conversion for SBCL
*   dev-lisp/[symbol-munger](https://github.com/AccelerationNet/symbol-munger) | A common lisp library to to help convert between various formats
*   dev-lisp/[system-locale](https://github.com/Shinmera/system-locale) | A library to retrieve the system's configured locale and language
*   dev-lisp/[trivial-backtrace](https://github.com/hraban/trivial-backtrace) | Portable simple API to work with backtraces in Common Lisp
*   dev-lisp/[trivial-custom-debugger](https://github.com/phoe/trivial-custom-debugger) | Allows arbitrary functions to become the standard Lisp debugger
*   dev-lisp/[trivial-features](https://github.com/trivial-features/trivial-features) | Ensures consistent FEATURES across multiple implementations
*   dev-lisp/[trivial-garbage](https://github.com/trivial-garbage/trivial-garbage) | Portable GC-related APIs for Common Lisp
*   dev-lisp/[trivial-indent](https://github.com/Shinmera/trivial-indent) | Allow indentation hints for SWANK
*   dev-lisp/[trivial-octet-streams](https://github.com/sharplispers/trivial-octet-streams) | A Common Lisp library for octet input and output streams
*   dev-lisp/[trivial-shell](https://github.com/hraban/trivial-shell) | A simple Common-Lisp interface to the underlying Operating System
*   dev-lisp/[trivial-sockets](https://github.com/usocket/trivial-sockets) | A trivial networking library for Common Lisp
*   dev-lisp/[trivial-utf8](https://gitlab.common-lisp.net/trivial-utf-8/trivial-utf-8) | Portable simple API to work with backtraces in Common Lisp
*   dev-lisp/[trivial-with-current-source-form](https://github.com/scymtym/trivial-with-current-source-form) | Helps macro writers produce better errors for macro users
*   dev-lisp/[try](https://github.com/melisgl/try) | Flexible bivalent streams for Common Lisp
*   dev-lisp/[uax15](https://github.com/sabracrolleton/uax-15) | Common lisp implementation of unicode normalization functions
*   dev-lisp/[unit-test](https://github.com/hanshuebner/unit-test) | Common Lisp unit-testing framework
*   dev-lisp/[usocket](https://github.com/usocket/usocket) | Universal socket library for Common Lisp
*   dev-lisp/[uuid](https://github.com/dardoria/uuid) | Common Lisp implementation of UUIDs according to RFC4122
*   dev-lisp/[xmls](https://github.com/rpgoldman/xmls) | Simple, lightweight XML library for Common Lisp
*   dev-lisp/[yason](https://github.com/phmarek/yason) | Common Lisp JSON serializer written with simplicity in mind
*   dev-lisp/[zpb-ttf](https://github.com/xach/zpb-ttf) | Access TrueType fonts with Common Lisp
*   dev-lisp/[zs3](https://github.com/xach/zs3) | Common Lisp library for working with Amazon's S3
*   dev-lua/[lyaml](https://github.com/gvvaughan/lyaml) | LibYAML binding for Lua
*   dev-ml/[afl-persistent](https://github.com/stedolan/ocaml-afl-persistent) | Persistent-mode afl-fuzz for ocaml OCaml
*   dev-ml/[alcotest-lwt](https://github.com/mirage/alcotest) | A lightweight and colourful test framework
*   dev-ml/[ambient-context](https://github.com/ocaml-tracing/ambient-context) | Abstraction over thread- and continuation-local storage mechanisms
*   dev-ml/[memtrace](https://github.com/janestreet/memtrace) | Streaming client for OCaml's Memprof
*   dev-ml/[alsa](https://github.com/savonet/ocaml-alsa) | OCaml bindings to alsa-lib
*   dev-ml/[ao](https://github.com/savonet/ocaml-ao) | OCaml bindings to libao
*   dev-ml/[arp](https://github.com/mirage/arp) | Address Resolution Protocol purely in OCaml
*   dev-ml/[asetmap](https://github.com/dbuenzli/asetmap) | Alternative, compatible, OCaml standard library Sets and Maps
*   dev-ml/[asn1-combinators](https://github.com/mirleft/ocaml-asn1-combinators) | Embed typed ASN.1 grammars in OCaml
*   dev-ml/[async_ssl](https://github.com/janestreet/memtrace) | Streaming client for OCaml's Memprof
*   dev-ml/[atd](https://github.com/ahrefs/atd) | Static types for JSON APIs
*   dev-ml/[awa](https://github.com/mirage/awa-ssh) | Purely functional SSH library in OCaml
*   dev-ml/[backoff](https://github.com/ocaml-multicore/backoff) | Exponential backoff mechanism for OCaml
*   dev-ml/[bechamel](https://github.com/mirage/bechamel) | Agnostic benchmark in OCaml
*   dev-ml/[bheap](https://github.com/backtracking/bheap) | OCaml binary heap implementation
*   dev-ml/[bisect_ppx](https://github.com/aantron/bisect_ppx) | Code coverage for OCaml and ReScript
*   dev-ml/[bjack](https://github.com/savonet/ocaml-bjack) | OCaml blocking JACK API
*   dev-ml/[bstr](https://github.com/robur-coop/bstr) | A synthetic library for bigstrings
*   dev-ml/[ca-certs](https://github.com/mirage/ca-certs) | Detect root CA certificates from the operating system
*   dev-ml/[ca-certs-nss](https://github.com/mirage/ca-certs-nss) | X.509 trust anchors extracted from Mozilla's NSS
*   dev-ml/[cachet](https://github.com/robur-coop/cachet) | A simple cache system for mmap in OCaml
*   dev-ml/[calendar](https://github.com/ocaml-community/calendar) | Ocaml library to handle dates and time
*   dev-ml/[camlimages](https://gitlab.com/camlspotter/camlimages) | An image manipulation library for ocaml
*   dev-ml/[carton](https://github.com/robur-coop/carton) | Implementation of PACKv2 file in OCaml
*   dev-ml/[checkseum](https://github.com/mirage/checkseum) | Adler-32, CRC32 and CRC32-C implementation in C and OCaml
*   dev-ml/[chrome-trace](https://github.com/ocaml/dune) | Chrome trace event generation library
*   dev-ml/[cmarkit](https://github.com/dbuenzli/cmarkit) | CommonMark parser and renderer for OCaml
*   dev-ml/[cohttp](https://github.com/mirage/ocaml-cohttp) | OCaml library for HTTP clients and servers
*   dev-ml/[conduit](https://github.com/mirage/ocaml-conduit) | A network connection establishment library
*   dev-ml/[containers](https://github.com/c-cube/ocaml-containers) | Standard library extension and interfaces to various libraries
*   dev-ml/[crowbar](https://github.com/stedolan/crowbar) | Property fuzzing for OCaml
*   dev-ml/[cry](https://github.com/savonet/ocaml-cry) | OCaml native module for icecast/shoutcast source protocols
*   dev-ml/[cstruct](https://github.com/mirage/ocaml-cstruct) | Access C-like structures directly from OCaml
*   dev-ml/[data-encoding](https://gitlab.com/nomadic-labs/data-encoding) | Type-safe encoding to and decoding from JSON
*   dev-ml/[decompress](https://github.com/mirage/decompress) | Implementation of Zlib and GZip in OCaml
*   dev-ml/[diet](https://github.com/mirage/ocaml-diet) | Ocaml Discrete Interval Encoding Trees
*   dev-ml/[digestif](https://github.com/mirage/digestif) | Simple hash algorithms in OCaml
*   dev-ml/[dns](https://github.com/mirage/ocaml-dns) | OCaml implementation of the DNS protocol
*   dev-ml/[dns-cli](https://github.com/mirage/ocaml-dns) | OCaml implementation of the DNS protocol
*   dev-ml/[dns-client](https://github.com/mirage/ocaml-dns) | OCaml implementation of the DNS protocol
*   dev-ml/[dns-stub](https://github.com/mirage/ocaml-dns) | OCaml implementation of the DNS protocol
*   dev-ml/[dune-rpc](https://github.com/ocaml/dune) | Communicate with dune using rpc
*   dev-ml/[domain-local-await](https://github.com/ocaml-multicore/domain-local-await) | Scheduler independent blocking
*   dev-ml/[domain-local-timeout](https://github.com/ocaml-multicore/domain-local-timeout) | A scheduler independent timeout mechanism
*   dev-ml/[domain-name](https://github.com/hannesm/domain-name) | RFC 1035 Internet domain names
*   dev-ml/[domain_shims](https://gitlab.com/gasche/domain-shims) | Domain module for OCaml 4
*   dev-ml/[dscheck](https://github.com/ocaml-multicore/dscheck) | Experimental model checker for testing concurrent algorithms
*   dev-ml/[dssi](https://github.com/savonet/ocaml-dssi) | OCaml bindings to dssi
*   dev-ml/[dtools](https://github.com/savonet/ocaml-dtools) | OCaml daemon tools library
*   dev-ml/[duff](https://github.com/mirage/duff) | Pure OCaml implementation of libXdiff
*   dev-ml/[dune-build-info](https://github.com/ocaml/dune) | Embed locations informations inside executable and libraries
*   dev-ml/[dune-configurator](https://github.com/ocaml/dune) | Helper library for gathering system configuration
*   dev-ml/[dune-private-libs](https://github.com/ocaml/dune) | Private libraries of Dune
*   dev-ml/[duppy](https://github.com/savonet/ocaml-duppy) | OCaml advanced scheduler
*   dev-ml/[eio](https://github.com/ocaml-multicore/eio) | Effects-Based Parallel IO for OCaml
*   dev-ml/[either](https://github.com/mirage/either) | Compatibility module for Either in OCaml 4.12
*   dev-ml/[encore](https://github.com/mirage/encore) | Library to generate encoder/decoder which ensure isomorphism
*   dev-ml/[emile](https://github.com/mirage/emile) | Parser of email address in OCaml
*   dev-ml/[eqaf](https://github.com/mirage/eqaf) | Constant-time equal function on string
*   dev-ml/[ethernet](https://github.com/mirage/ethernet) | OCaml Ethernet (IEEE 802.3) layer, used in MirageOS
*   dev-ml/[ezcurl](https://github.com/c-cube/ezcurl) | A simple wrapper around OCurl
*   dev-ml/[ezjsonm](https://github.com/mirage/ezjsonm) | An easy interface on top of the Jsonm library
*   dev-ml/[faad](https://github.com/savonet/ocaml-faad) | OCaml bindings to faad2
*   dev-ml/[faraday](https://github.com/inhabitedtype/faraday) | Serialization library built for speed and memory efficiency
*   dev-ml/[fdkaac](https://github.com/savonet/ocaml-fdkaac) | OCaml bindings to fdk-aac
*   dev-ml/[ffmpeg](https://github.com/savonet/ocaml-ffmpeg) | OCaml bindings to ffmpeg
*   dev-ml/[fiber](https://github.com/ocaml-dune/fiber) | Dune's monadic structured concurrency library
*   dev-ml/[flac](https://github.com/savonet/ocaml-flac) | OCaml bindings to flac
*   dev-ml/[flux](https://github.com/robur-coop/flux) | A streaming library for Miou
*   dev-ml/[frei0r](https://github.com/savonet/ocaml-frei0r) | OCaml bindings to frei0r plugins
*   dev-ml/[gavl](https://github.com/savonet/ocaml-gavl) | OCaml bindings to Gavl video manipulation library
*   dev-ml/[gd](https://github.com/savonet/ocaml-gd) | OCaml interface to the GD graphics library
*   dev-ml/[git](https://github.com/mirage/ocaml-git) | Pure OCaml Git format and protocol
*   dev-ml/[gluten](https://github.com/anmonteiro/gluten) | Reusable runtime library for network protocols
*   dev-ml/[gmap](https://github.com/hannesm/gmap) | Heterogenous maps over a GADT
*   dev-ml/[gstreamer](https://github.com/savonet/ocaml-gstreamer) | OCaml bindings to gstreamer
*   dev-ml/[h1](https://github.com/robur-coop/ocaml-h1) | A scalable web server for OCaml
*   dev-ml/[h2](https://github.com/anmonteiro/ocaml-h2) | An HTTP/2 implementation written in pure OCaml
*   dev-ml/[happy-eyeballs](https://github.com/robur-coop/happy-eyeballs) | Connecting to a remote host via IP version 4 or 6
*   dev-ml/[hex](https://github.com/mirage/ocaml-hex) | Library providing hexadecimal converters
*   dev-ml/[httpun](https://github.com/anmonteiro/httpun) | A scalable web server written in OCaml
*   dev-ml/[hxd](https://github.com/dinosaure/hxd) | Hexdump in OCaml
*   dev-ml/[inotify](https://github.com/whitequark/ocaml-inotify) | OCaml bindings for inotify
*   dev-ml/[io-page](https://github.com/mirage/io-page) | IO memory page library for Mirage backends
*   dev-ml/[iomux](https://github.com/ocaml-multicore/ocaml-iomux) | OCaml bindings for IO multiplexers
*   dev-ml/[ipaddr](https://github.com/mirage/ocaml-ipaddr) | A library for manipulation of IP (and MAC) address representations
*   dev-ml/[irc-client](https://github.com/johnelse/ocaml-irc-client) | Pure OCaml implementation of the Open Sound Control protocol
*   dev-ml/[iter](https://github.com/c-cube/iter) | Simple iterator abstract datatype
*   dev-ml/[jemalloc](https://github.com/ahrefs/ocaml-jemalloc) | Bindings to jemalloc mallctl api
*   dev-ml/[js_of_ocaml](https://github.com/ocsigen/js_of_ocaml) | Compiler from OCaml bytecode to JavaScript
*   dev-ml/[jsonrpc](https://github.com/ocaml/ocaml-lsp) | Jsonrpc protocol implementation
*   dev-ml/[junit](https://github.com/Khady/ocaml-junit) | OCaml package to produce JUnit xml reports
*   dev-ml/[kcas](https://github.com/ocaml-multicore/kcas) | Software Transactional Memory for OCaml
*   dev-ml/[kdf](https://github.com/robur-coop/kdf) | Key deriving functions in OCaml
*   dev-ml/[ke](https://github.com/mirage/ke) | Fast implementation of queue in OCaml
*   dev-ml/[lablgtk](https://github.com/garrigue/lablgtk) | OCaml bindings to GTK-3
*   dev-ml/[ladspa](https://github.com/savonet/ocaml-ladspa) | OCaml bindings to LADSPA plugins
*   dev-ml/[lame](https://github.com/savonet/ocaml-lame) | OCaml bindings to lame
*   dev-ml/[lastfm](https://github.com/savonet/ocaml-lastfm) | OCaml interface for Lastfm
*   dev-ml/[lilv](https://github.com/savonet/ocaml-lilv) | OCaml bindings to lilv
*   dev-ml/[lo](https://github.com/savonet/ocaml-lo) | OCaml bindings to liblo
*   dev-ml/[lru](https://github.com/pqwy/lru) | Scalable LRU caches for OCaml
*   dev-ml/[lsp](https://github.com/ocaml/ocaml-lsp) | OCaml Language Server Protocol implementation
*   dev-ml/[lwt-dllist](https://github.com/mirage/lwt-dllist) | Mutable doubly-linked list with Lwt iterators
*   dev-ml/[lwt_log](https://github.com/ocsigen/lwt_log) | Lwt-friendly logger
*   dev-ml/[lwt_ssl](https://github.com/ocsigen/lwt_ssl) | OpenSSL binding with concurrent I/O
*   dev-ml/[mad](https://github.com/savonet/ocaml-mad) | OCaml bindings to libmad
*   dev-ml/[magic](https://github.com/Chris00/ocaml-magic) | OCaml bindings to libmagic
*   dev-ml/[magic-mime](https://github.com/mirage/ocaml-magic-mime) | Map filenames to common MIME types
*   dev-ml/[md2mld](https://github.com/mseri/md2mld) | Little cli to convert md files into mld files
*   dev-ml/[mdx](https://github.com/realworldocaml/mdx) | Execute code blocks inside your documentation
*   dev-ml/[mem_usage](https://github.com/savonet/ocaml-mem_usage) | Cross-platform memory usage information
*   dev-ml/[merlin](https://github.com/ocaml/merlin) | Context sensitive completion for OCaml in Vim and Emacs
*   dev-ml/[metadata](https://github.com/savonet/ocaml-metadata) | Read metadata from various file formats
*   dev-ml/[metrics](https://github.com/mirage/metrics) | Infrastructure to collect metrics from OCaml applications
*   dev-ml/[mimic](https://github.com/dinosaure/mimic) | A simple protocol dispatcher
*   dev-ml/[miou](https://github.com/robur-coop/miou) | Composable concurrency primitives for OCaml
*   dev-ml/[mirage](https://github.com/mirage/mirage) | The MirageOS library operating system
*   dev-ml/[mirage-block](https://github.com/mirage/mirage-block) | Block implementations for mirage
*   dev-ml/[mirage-block-unix](https://github.com/mirage/mirage-block-unix) | Unix implementation of the Mirage_types.BLOCK interface
*   dev-ml/[mirage-channel](https://github.com/mirage/mirage-channel) | Buffered channels for MirageOS FLOW types
*   dev-ml/[mirage-crypto](https://github.com/mirage/mirage-crypto) | Simple symmetric cryptography for the modern age
*   dev-ml/[mirage-flow](https://github.com/mirage/mirage-flow) | Flow implementations and combinators for MirageOS
*   dev-ml/[mirage-kv](https://github.com/mirage/mirage-kv) | MirageOS signatures for key/value devices
*   dev-ml/[mirage-mtime](https://github.com/mirage/mirage-mtime) | Monotonic time for MirageOS
*   dev-ml/[mirage-net](https://github.com/mirage/mirage-net) | Network signatures for MirageOS
*   dev-ml/[mirage-ptime](https://github.com/mirage/mirage-ptime) | POSIX time functions for MirageOS
*   dev-ml/[mirage-sleep](https://github.com/mirage/mirage-sleep) | Sleep operation for MirageOS
*   dev-ml/[mirage-time](https://github.com/mirage/mirage-time) | Time signatures for MirageOS
*   dev-ml/[mirage-unix](https://github.com/mirage/mirage-unix) | Unix core platform libraries for MirageOS
*   dev-ml/[mirage-vnetif](https://github.com/mirage/mirage-vnetif) | Virtual network interface and software bridge for Mirage
*   dev-ml/[mirage-xen](https://github.com/mirage/mirage-xen) | Xen core platform libraries for MirageOS
*   dev-ml/[mm](https://github.com/savonet/ocaml-mm) | OCaml multimedia library
*   dev-ml/[monolith](https://gitlab.inria.fr/fpottier/monolith) | A framework for strong random testing of OCaml libraries
*   dev-ml/[mosaic](https://github.com/invariant-hq/mosaic) | Terminal user interfaces for OCaml
*   dev-ml/[multicore-bench](https://github.com/ocaml-multicore/multicore-bench) | Framework for writing multicore benchmark executables
*   dev-ml/[multicore-magic](https://github.com/ocaml-multicore/multicore-magic) | Low-level multicore utilities for OCaml
*   dev-ml/[multicoretests](https://github.com/ocaml-multicore/multicoretests) | Various utility functions for property-based testing
*   dev-ml/[notty](https://github.com/pqwy/notty) | Declarative terminal graphics for OCaml
*   dev-ml/[obackward](https://github.com/semgrep/obackward) | OCaml bindings to backward-cpp
*   dev-ml/[ocaml-version](https://github.com/ocurrent/ocaml-version) | Manipulate, parse and generate OCaml compiler version strings
*   dev-ml/[ocamlc-loc](https://github.com/ocaml/dune) | Parse ocaml compiler output into structured form
*   dev-ml/[ocamlformat](https://github.com/ocaml-ppx/ocamlformat) | Auto-formatter for OCaml code
*   dev-ml/[ocolor](https://github.com/marc-chevalier/ocolor) | Print with style in your terminal
*   dev-ml/[ocp-indent](https://github.com/OCamlPro/ocp-indent) | Indentation tool for OCaml
*   dev-ml/[ocplib-json-typed](https://github.com/OCamlPro/ocplib-json-typed) | Libraries for reliable manipulation JSON objects
*   dev-ml/[ohex](https://github.com/robur-coop/ohex) | Hexadecimal encoding and decoding
*   dev-ml/[ogg](https://github.com/savonet/ocaml-ogg) | OCaml bindings to libogg
*   dev-ml/[omd](https://github.com/ocaml-community/omd) | A Markdown frontend in pure OCaml
*   dev-ml/[opam-monorepo](https://github.com/tarides/opam-monorepo) | Assemble and manage fully vendored Dune repositories
*   dev-ml/[opentelemetry](https://github.com/ocaml-tracing/ocaml-opentelemetry) | Instrumentation and serialization for opentelemetry
*   dev-ml/[optint](https://github.com/mirage/optint) | Efficient integer types on 64-bit architectures
*   dev-ml/[opus](https://github.com/savonet/ocaml-opus) | OCaml bindings to opus
*   dev-ml/[osc](https://github.com/johnelse/ocaml-osc) | Pure OCaml implementation of the Open Sound Control protocol
*   dev-ml/[oseq](https://github.com/c-cube/oseq) | Purely functional iterators compatible with standard seq
*   dev-ml/[paf](https://github.com/dinosaure/paf-le-chien) | Port of HTTP/AF & H2 with Mirage and mimic
*   dev-ml/[pcap-format](https://github.com/mirage/ocaml-pcap) | OCaml code for generating and analysing pcap files
*   dev-ml/[pecu](https://github.com/mirage/pecu) | Implementation of quoted-printable encoder/decoder from RFC2045
*   dev-ml/[portaudio](https://github.com/savonet/ocaml-portaudio) | OCaml bindings to portaudio
*   dev-ml/[posix](https://github.com/savonet/ocaml-posix) | OCaml bindings to the various POSIX APIs
*   dev-ml/[posix-socket](https://github.com/savonet/ocaml-posix) | OCaml bindings for posix sockets
*   dev-ml/[ppx_yojson_conv](https://github.com/janestreet/ppx_yojson_conv) | A plugin to generate Yojson conversion functions
*   dev-ml/[ppx_yojson_conv_lib](https://github.com/janestreet/ppx_yojson_conv_lib) | A Runtime lib for ppx_yojson_conv
*   dev-ml/[ppxlib](https://github.com/ocaml-ppx/ppxlib) | Base library and tools for ppx rewriters
*   dev-ml/[progress](https://github.com/CraigFe/progress) | Progress bar library for OCaml
*   dev-ml/[prometheus](https://github.com/mirage/prometheus) | OCaml library for reporting metrics to a Prometheus server
*   dev-ml/[protoc](https://github.com/mransan/ocaml-protoc) | A Protobuf Compiler for OCaml
*   dev-ml/[psq](https://github.com/pqwy/psq) | Functional Priority Search Queues for OCaml
*   dev-ml/[pulseaudio](https://github.com/savonet/ocaml-pulseaudio) | OCaml bindings to pulseaudio
*   dev-ml/[py](https://github.com/zshipko/ocaml-py) | Python bindings for OCaml
*   dev-ml/[pyro-caml](https://github.com/semgrep/pyro-caml) | A statistical continuous profiler for OCaml
*   dev-ml/[python-str-repr](https://github.com/reynir/python-str-repr) | Python string escaping for OCaml
*   dev-ml/[randomconv](https://github.com/hannesm/randomconv) | Convert random byte vectors to numbers
*   dev-ml/[samplerate](https://github.com/savonet/ocaml-samplerate) | OCaml bindings to libsamplerate
*   dev-ml/[sarif](https://github.com/gborough/sarif) | Static Analysis Results Interchange Format (SARIF) For OCaml
*   dev-ml/[saturn](https://github.com/ocaml-multicore/saturn) | Parallelism-Safe Data Structures for Multicore OCaml
*   dev-ml/[semver](https://github.com/rgrinberg/ocaml-semver) | Semantic Versioning module for OCaml
*   dev-ml/[shared-memory-ring](https://github.com/mirage/shared-memory-ring) | Xen-style shared memory rings
*   dev-ml/[shine](https://github.com/savonet/ocaml-shine) | OCaml bindings to libshine
*   dev-ml/[soundtouch](https://github.com/savonet/ocaml-soundtouch) | OCaml bindings to libsoundtouch
*   dev-ml/[speex](https://github.com/savonet/ocaml-speex) | OCaml bindings to speex
*   dev-ml/[sqlite3](https://github.com/mmottl/sqlite3-ocaml) | SQLite3 bindings for OCaml
*   dev-ml/[srt](https://github.com/savonet/ocaml-srt) | OCaml bindings for Secure, Reliable, Transport protocol library
*   dev-ml/[syslog](https://github.com/geneanet/ocaml-syslog) | OCaml syslog client functions
*   dev-ml/[taglib](https://github.com/savonet/ocaml-taglib) | OCaml bindings to taglib
*   dev-ml/[tar](https://github.com/mirage/ocaml-tar) | Pure OCaml library to read and write tar files
*   dev-ml/[tcpip](https://github.com/mirage/mirage-tcpip) | OCaml TCP/IP networking stack, used in MirageOS
*   dev-ml/[terminal_size](https://github.com/cryptosense/terminal_size) | Get the size of the attached terminal in OCaml
*   dev-ml/[testo](https://github.com/mjambon/testo) | Test framework for OCaml
*   dev-ml/[theora](https://github.com/savonet/ocaml-theora) | OCaml bindings to libtheora
*   dev-ml/[thread-local-storage](https://github.com/c-cube/thread-local-storage) | Efficient thread local storage for OCaml
*   dev-ml/[thread-table](https://github.com/ocaml-multicore/thread-table) | A lock-free thread-safe integer keyed hash table
*   dev-ml/[timedesc](https://github.com/daypack-dev/timere) | OCaml date time handling and reasoning suite
*   dev-ml/[tiny_httpd](https://github.com/c-cube/tiny_httpd) | Minimal HTTP server using good old threads
*   dev-ml/[tls](https://github.com/mirleft/ocaml-tls) | Transport Layer Security purely in OCaml
*   dev-ml/[tree-sitter](https://github.com/semgrep/ocaml-tree-sitter-core) | OCaml code generator and runtime library for tree-sitter
*   dev-ml/[tsdl](https://github.com/dbuenzli/tsdl) | Thin bindings to SDL for OCaml
*   dev-ml/[tsdl-image](https://github.com/sanette/tsdl-image) | OCaml SDL2_image bindings to go with Tsdl
*   dev-ml/[tsdl-ttf](https://github.com/sanette/tsdl-ttf) | OCaml SDL2_ttf bindings to go with Tsdl
*   dev-ml/[tsort](https://github.com/dmbaturin/ocaml-tsort) | Easy to use and user-friendly topological sort module for OCaml
*   dev-ml/[tyxml](https://github.com/ocsigen/tyxml) | A library for building correct HTML and SVG documents
*   dev-ml/[unix-errno](https://github.com/xapi-project/ocaml-unix-errno) | Unix errno types, maps, and support for OCaml
*   dev-ml/[uri](https://github.com/mirage/ocaml-uri) | An RFC3986 URI/URL parsing library
*   dev-ml/[uring](https://github.com/ocaml-multicore/ocaml-uring) | Bindings to io_uring for OCaml
*   dev-ml/[vchan](https://github.com/mirage/ocaml-vchan) | Xen Vchan implementation
*   dev-ml/[visitors](https://gitlab.inria.fr/fpottier/visitors) | An OCaml syntax extension for generating visitor classes
*   dev-ml/[vorbis](https://github.com/savonet/ocaml-vorbis) | OCaml bindings to libvorbis
*   dev-ml/[windtrap](https://github.com/invariant-hq/windtrap) | One library for all your OCaml tests
*   dev-ml/[x509](https://github.com/mirleft/ocaml-x509) | X509 handling in OCaml
*   dev-ml/[xdg](https://github.com/ocaml/dune) | XDG Base Directory Specification
*   dev-ml/[xenstore](https://github.com/mirage/ocaml-xenstore) | Xenstore protocol in pure OCaml
*   dev-ml/[xenstore-clients](https://github.com/xapi-project/ocaml-xenstore-clients) | Unix client tools for accessing xenstore
*   dev-ml/[xiph](https://github.com/savonet/ocaml-xiph) | OCaml bindings for flac, ogg, opus, speex, theora, vorbis
*   dev-ml/[xmlm](https://github.com/dbuenzli/xmlm) | Ocaml XML manipulation module
*   dev-ml/[xmlplaylist](https://github.com/savonet/ocaml-xmlplaylist) | OCaml module to parse various RSS playlist formats
*   dev-ml/[yaml](https://github.com/avsm/ocaml-yaml) | OCaml interface to the YAML 1.1 spec
*   dev-ml/[yamlx](https://github.com/mjambon/yamlx) | Pure-OCaml YAML 1.2 & 1.1 Library
*   dev-ml/[zarith_stubs_js](https://github.com/janestreet/zarith_stubs_js) | Javascripts stubs for the Zarith library
*   dev-qt/[qtgrpc]() | Protobuf and gRPC support for Qt
*   dev-perl/[Protocol-WebSocket]() | WebSocket protocol
*   dev-perl/[SCGI]() | SCGI interface module
*   dev-php/[amphp-amp](https://github.com/amphp/amp) | A non-blocking concurrency framework for PHP applications
*   dev-php/[amphp-byte-stream](https://github.com/amphp/byte-stream) | A non-blocking stream abstraction for PHP based on Amp
*   dev-php/[amphp-cache](https://github.com/amphp/cache) | A fiber-aware cache API
*   dev-php/[amphp-dns](https://github.com/amphp/dns) | Async DNS resolution for PHP
*   dev-php/[amphp-file](https://github.com/amphp/file) | An abstraction layer and non-blocking file access solution
*   dev-php/[amphp-hpack](https://github.com/amphp/hpack) | HTTP/2 header compression implementation in PHP
*   dev-php/[amphp-http](https://github.com/amphp/http) | HTTP primitives which can be shared by servers and clients
*   dev-php/[amphp-http-client](https://github.com/amphp/http-client) | Advanced async HTTP client library for PHP
*   dev-php/[amphp-http-server](https://github.com/amphp/http-server) | An advanced async HTTP server library for PHP
*   dev-php/[amphp-parallel](https://github.com/amphp/parallel) | An advanced parallelization library for PHP
*   dev-php/[amphp-parser](https://github.com/amphp/parser) | A generator parser to make streaming parsers simple
*   dev-php/[amphp-phpunit-util](https://github.com/amphp/phpunit-util) | Helper package to ease testing with PHPUnit
*   dev-php/[amphp-pipeline](https://github.com/amphp/pipeline) | Concurrent iterators and pipeline operations
*   dev-php/[amphp-process](https://github.com/amphp/process) | An async process dispatcher
*   dev-php/[amphp-serialization](https://github.com/amphp/serialization) | Serialization tools for IPC and data storage in PHP
*   dev-php/[amphp-socket](https://github.com/amphp/socket) | Non-blocking socket and TLS functionality for PHP
*   dev-php/[amphp-sync](https://github.com/amphp/sync) | Non-blocking synchronization primitives for PHP
*   dev-php/[amphp-windows-registry](https://github.com/amphp/windows-registry) | Windows Registry Reader
*   dev-php/[brick-math](https://github.com/brick/math) | Arbitrary-precision arithmetic library for PHP
*   dev-php/[cache-integration-tests](https://github.com/php-cache/integration-tests) | Integration tests for PSR-6 cache
*   dev-php/[cache-tag-interop](https://github.com/php-cache/tag-interop) | Shared interfaces for tags. These are soon-to-be-PSR
*   dev-php/[composer](https://github.com/composer/composer) | Dependency Manager for PHP
*   dev-php/[composer-ca-bundle](https://github.com/composer/ca-bundle) | Find the system CA bundle or fall back to the Mozilla one
*   dev-php/[composer-class-map-generator](https://github.com/composer/class-map-generator) | Utilities to scan PHP code and generate class maps
*   dev-php/[composer-metadata-minifier](https://github.com/composer/metadata-minifier) | Small utility library that handles metadata minification and expansion
*   dev-php/[composer-pcre](https://github.com/composer/pcre) | PCRE wrapping library that offers type-safe preg_ replacements
*   dev-php/[composer-semver](https://github.com/composer/semver) | Semantic versioning utilities, constraint parsing, and checking
*   dev-php/[composer-spdx-licenses](https://github.com/composer/spdx-licenses) | Tools for working with and validating SPDX licenses
*   dev-php/[composer-xdebug-handler](https://github.com/composer/xdebug-handler) | Restart a CLI process without loading the xdebug extension
*   dev-php/[daverandom-callback-validator](https://github.com/DaveRandom/CallbackValidator) | Tools for validating callback signatures in PHP
*   dev-php/[daverandom-enum](https://github.com/DaveRandom/Enum) | A base class for enumerations in PHP
*   dev-php/[daverandom-libdns](https://github.com/DaveRandom/LibDNS) | DNS implementation in pure PHP
*   dev-php/[daverandom-network-primitives](https://github.com/DaveRandom/NetworkPrimitives) | Primitive types for network programming in PHP
*   dev-php/[doctrine-annotations](https://github.com/doctrine/annotations) | Doctrine Annotations
*   dev-php/[doctrine-cache](https://github.com/doctrine/cache) | Doctrine Cache
*   dev-php/[doctrine-collections](https://github.com/doctrine/collections) | Doctrine Collections Abstraction Layer
*   dev-php/[doctrine-common](https://github.com/doctrine/common) | Doctrine Common
*   dev-php/[doctrine-data-fixtures](https://github.com/doctrine/data-fixtures) | Doctrine Data Fixtures Extension
*   dev-php/[doctrine-dbal](https://github.com/doctrine/dbal) | Doctrine Database Abstraction Layer
*   dev-php/[doctrine-deprecations](https://github.com/doctrine/deprecations) | Doctrine Deprecations
*   dev-php/[doctrine-event-manager](https://github.com/doctrine/event-manager) | Doctrine Event Manager
*   dev-php/[doctrine-inflector](https://github.com/doctrine/inflector) | Doctrine Inflector
*   dev-php/[doctrine-instantiator](https://github.com/doctrine/instantiator) | Doctrine Instantiator
*   dev-php/[doctrine-lexer](https://github.com/doctrine/lexer) | Doctrine Lexer
*   dev-php/[doctrine-orm](https://github.com/doctrine/orm) | Doctrine Object Relational Mapper
*   dev-php/[doctrine-persistence](https://github.com/doctrine/persistence) | Doctrine Persistence
*   dev-php/[egulias-email-validator](https://github.com/egulias/EmailValidator) | PHP Email address validator
*   dev-php/[fedora-autoloader](https://github.com/php-fedora/autoloader) | Fedora's Static PSR-4, PSR-0, and classmap autoloader
*   dev-php/[friendsofphp-proxy-manager-lts](https://github.com/FriendsOfPHP/proxy-manager-lts) | Proxy Manager LTS
*   dev-php/[guzzlehttp-promises](https://github.com/guzzle/promises) | Guzzle Promises library for PHP with synchronous support
*   dev-php/[guzzlehttp-psr7](https://github.com/guzzle/psr7) | PSR-7 HTTP message library
*   dev-php/[hamcrest](https://github.com/hamcrest/hamcrest-php) | PHP Hamcrest implementation
*   dev-php/[http-interop-http-factory-tests](https://github.com/http-interop/http-factory-tests) | Unit tests for HTTP Factory implementations
*   dev-php/[http2jp-hpack-test-case](https://github.com/http2jp/hpack-test-case) | HPACK Test Case
*   dev-php/[jean85-pretty-package-versions](https://github.com/Jean85/pretty-package-versions) | Independent wrapper to get pretty versions strings
*   dev-php/[json-schema-test-suite](https://github.com/json-schema-org/JSON-Schema-Test-Suite) | A language agnostic test suite for the JSON Schema specifications
*   dev-php/[justinrainbow-json-schema](https://github.com/jsonrainbow/json-schema) | JSON Schema for PHP
*   dev-php/[kelunik-certificate](https://github.com/kelunik/certificate) | Access certificate details and transform between different formats
*   dev-php/[laminas-code](https://github.com/laminas/laminas-code) | Extensions to the PHP Reflection API
*   dev-php/[laminas-diactoros](https://github.com/laminas/laminas-diactoros) | PSR HTTP Message implementations
*   dev-php/[laminas-stdlib](https://github.com/laminas/laminas-stdlib) | SPL extensions, array utilities, error handlers, and more
*   dev-php/[league-flysystem](https://github.com/thephpleague/flysystem) | Abstraction for local and remote filesystems
*   dev-php/[league-flysystem-local](https://github.com/thephpleague/flysystem-local) | Sub-split of Flysystem for local file storage
*   dev-php/[league-html-to-markdown](https://github.com/thephpleague/html-to-markdown) | HTML To Markdown for PHP
*   dev-php/[league-mime-type-detection](https://github.com/thephpleague/mime-type-detection) | League Mime Type Detection
*   dev-php/[league-uri](https://github.com/thephpleague/uri) | URI manipulation Library
*   dev-php/[league-uri-components](https://github.com/thephpleague/uri-components) | League URI Components
*   dev-php/[league-uri-interfaces](https://github.com/thephpleague/uri-interfaces) | League URI Interfaces
*   dev-php/[marc-mabe-php-enum](https://github.com/marc-mabe/php-enum) | Simple and fast implementation of enumerations with native PHP
*   dev-php/[masterminds-html5](https://github.com/Masterminds/html5-php) | An HTML5 parser and serializer for PHP
*   dev-php/[mikehaertl-php-shellcommand](https://github.com/mikehaertl/php-shellcommand) | Simple object oriented interface to execute shell commands in PHP
*   dev-php/[mockery](https://github.com/mockery/mockery) | Flexible PHP mock object framework
*   dev-php/[mongodb](https://github.com/mongodb/mongo-php-library) | The Official MongoDB PHP library
*   dev-php/[myclabs-deep-copy](https://github.com/myclabs/deepcopy) | Create deep copies (clones) of your objects
*   dev-php/[nikic-include-interceptor](https://github.com/nikic/include-interceptor) | A library to intercept PHP includes
*   dev-php/[nikic-php-fuzzer](https://github.com/nikic/php-fuzzer) | Experimental fuzzer for PHP libraries
*   dev-php/[nikic-php-parser](https://github.com/nikic/PHP-Parser) | A PHP parser written in PHP
*   dev-php/[nyholm-psr7](https://github.com/Nyholm/psr7) | A super lightweight PSR-7 implementation
*   dev-php/[pecl-ds]() | Native Data Structures for PHP
*   dev-php/[pecl-eio]() | PHP wrapper for libeio library
*   dev-php/[pecl-ev]() | PECL extension providing interface to libev library
*   dev-php/[pecl-igbinary]() | Drop in replacement for the standard PHP serializer
*   dev-php/[pecl-mcrypt]() | Bindings for the libmcrypt library
*   dev-php/[pecl-memcache]() | PHP extension for using memcached
*   dev-php/[pecl-mongodb]() | MongoDB database driver for PHP
*   dev-php/[pecl-msgpack]() | PHP extension for interfacing with MessagePack
*   dev-php/[pecl-parallel]() | A succint parallel concurrency API for PHP
*   dev-php/[pecl-rdkafka]() | PHP Kafka client
*   dev-php/[pecl-uuid]() | PHP PECL UUID extension
*   dev-php/[pecl-uv]() | PHP PECL UV extension
*   dev-php/[phar-io-manifest](https://github.com/phar-io/manifest) | Reading phar.io manifest information from a PHP Archive (PHAR)
*   dev-php/[phar-io-version](https://github.com/phar-io/version) | Library for handling version information and constraints
*   dev-php/[php-http-discovery](https://github.com/php-http/httplug) | The HTTP client abstraction for PHP
*   dev-php/[php-http-httplug](https://github.com/php-http/httplug) | The HTTP client abstraction for PHP
*   dev-php/[php-http-message-factory](https://github.com/php-http/message-factory) | Httplug Factory interfaces for PSR-7 HTTP Message
*   dev-php/[php-http-promise](https://github.com/php-http/promise) | Promise used for asynchronous HTTP requests
*   dev-php/[php-http-psr7-integration-tests](https://github.com/php-http/psr7-integration-tests) | A PSR-7 implementation tests
*   dev-php/[phpdocumentor-reflection-common](https://github.com/phpDocumentor/ReflectionCommon) | phpDocumentor ReflectionCommon component
*   dev-php/[phpdocumentor-reflection-docblock](https://github.com/phpDocumentor/ReflectionDocBlock) | phpDocumentor ReflectionDocBlock component
*   dev-php/[phpdocumentor-type-resolver](https://github.com/phpDocumentor/TypeResolver) | phpDocumentor TypeResolver component
*   dev-php/[phpspec-prophecy](https://github.com/phpspec/prophecy) | Highly opinionated mocking framework for PHP
*   dev-php/[phpspec-prophecy-phpunit](https://github.com/phpspec/prophecy-phpunit) | Integrating Prophecy in PHPUnit test cases
*   dev-php/[phpstan-phpdoc-parser](https://github.com/phpstan/phpdoc-parser) | PHPDoc Parser for PHPStan
*   dev-php/[phpunit](https://github.com/sebastianbergmann/phpunit) | The PHP Unit Testing framework
*   dev-php/[phpunit-php-code-coverage](https://github.com/sebastianbergmann/php-code-coverage) | Library for PHP code coverage information
*   dev-php/[phpunit-php-file-iterator](https://github.com/sebastianbergmann/php-file-iterator) | FilterIterator implementation that filters files
*   dev-php/[phpunit-php-invoker](https://github.com/sebastianbergmann/php-invoker) | Library to invoke PHP callables with a timeout
*   dev-php/[phpunit-php-text-template](https://github.com/sebastianbergmann/php-text-template) | A simple template engine
*   dev-php/[phpunit-php-timer](https://github.com/sebastianbergmann/php-timer) | Utility class for timing
*   dev-php/[phpunit-phpcov](https://github.com/sebastianbergmann/phpcov) | TextUI frontend for php-code-coverage
*   dev-php/[predis](https://github.com/predis/predis) | Flexible and feature-complete Redis client for PHP
*   dev-php/[psr-cache](https://github.com/php-fig/cache) | Common Cache Interface (PHP FIG PSR-6)
*   dev-php/[psr-clock](https://github.com/php-fig/container) | Clock Interface (PHP FIG PSR-20)
*   dev-php/[psr-container](https://github.com/php-fig/container) | Common Container Interface (PHP FIG PSR-11)
*   dev-php/[psr-event-dispatcher](https://github.com/php-fig/event-dispatcher) | Event Dispatcher Interface (PHP FIG PSR-14)
*   dev-php/[psr-http-client](https://github.com/php-fig/http-client) | Common interfaces for HTTP Client
*   dev-php/[psr-http-factory](https://github.com/php-fig/http-factory) | Implementation of PSR-17 (HTTP Message Factories)
*   dev-php/[psr-http-message](https://github.com/php-fig/http-message) | Common interfaces for HTTP messages
*   dev-php/[psr-log](https://github.com/php-fig/log) | Common interface for logging libraries
*   dev-php/[psr-simple-cache](https://github.com/php-fig/simple-cache) | PHP FIG Simple Cache PSR
*   dev-php/[ralouphie-getallheaders](https://github.com/ralouphie/getallheaders) | PHP getallheaders polyfill
*   dev-php/[react-promise](https://github.com/reactphp/promise) | A lightweight implementation of CommonJS Promises/A for PHP
*   dev-php/[relay](https://relay.so) | High-performance Redis client and shared in-memory cache for PHP
*   dev-php/[revolt-event-loop](https://github.com/revoltphp/event-loop) | Event loop for concurrent PHP applications
*   dev-php/[scrypt]() | A PHP wrapper for the scrypt hashing algorithm
*   dev-php/[sebastian-cli-parser](https://github.com/sebastianbergmann/cli-parser) | Library for parsing CLI options
*   dev-php/[sebastian-code-unit](https://github.com/sebastianbergmann/code-unit) | Collection of PHP code units
*   dev-php/[sebastian-code-unit-reverse-lookup](https://github.com/sebastianbergmann/code-unit-reverse-lookup) | Looks up which function or method a line of code belongs to
*   dev-php/[sebastian-comparator](https://github.com/sebastianbergmann/comparator) | Compare PHP values for equality
*   dev-php/[sebastian-complexity](https://github.com/sebastianbergmann/complexity) | Library for calculating the complexity of PHP code units
*   dev-php/[sebastian-diff](https://github.com/sebastianbergmann/diff) | PHP Diff implementation
*   dev-php/[sebastian-environment](https://github.com/sebastianbergmann/environment) | PHP code that has runtime-specific execution paths
*   dev-php/[sebastian-exporter](https://github.com/sebastianbergmann/exporter) | Export PHP variables for visualization
*   dev-php/[sebastian-global-state](https://github.com/sebastianbergmann/global-state) | Snapshotting of global state
*   dev-php/[sebastian-lines-of-code](https://github.com/sebastianbergmann/lines-of-code) | Library for counting the lines of code in PHP source code
*   dev-php/[sebastian-object-enumerator](https://github.com/sebastianbergmann/object-enumerator) | Traverses array structures and object graphs
*   dev-php/[sebastian-object-reflector](https://github.com/sebastianbergmann/object-reflector) | Allows reflection of object attributes
*   dev-php/[sebastian-recursion-context](https://github.com/sebastianbergmann/recursion-context) | Recursively process PHP variables
*   dev-php/[sebastian-type](https://github.com/sebastianbergmann/type) | Library that helps with managing the version number
*   dev-php/[sebastian-version](https://github.com/sebastianbergmann/version) | Library that helps with managing the version number
*   dev-php/[seld-jsonlint](https://github.com/Seldaek/jsonlint) | JSON Lint for PHP
*   dev-php/[seld-phar-utils](https://github.com/Seldaek/phar-utils) | PHAR file format utilities, for when PHP phars you up
*   dev-php/[seld-signal-handler](https://github.com/Seldaek/signal-handler) | Simple unix signal handler
*   dev-php/[spomky-labs-pki-framework](https://github.com/spomky-labs/pki-framework) | Public Key Infrastructure
*   dev-php/[spx](https://github.com/NoiseByNorthwest/php-spx) | A PHP wrapper fo the scrypt hashing algorithm
*   dev-php/[staabm-side-effects-detector](https://github.com/staabm/side-effects-detector) | Analyzes php-code for side-effects
*   dev-php/[symfony-amqp-messenger](https://github.com/symfony/amqp-messenger) | Symfony AMQP Messenger
*   dev-php/[symfony-browser-kit](https://github.com/symfony/browser-kit) | Symfony BrowserKit Component
*   dev-php/[symfony-config](https://github.com/symfony/config) | Symfony Config Component
*   dev-php/[symfony-console](https://github.com/symfony/console) | Eases the creation of beautiful and testable command line interfaces
*   dev-php/[symfony-cache](https://github.com/symfony/cache) | Symfony PSR-6 implementation for caching
*   dev-php/[symfony-cache-contracts](https://github.com/symfony/cache-contracts) | Symfony Cache Contracts
*   dev-php/[symfony-clock](https://github.com/symfony/clock) | Symfony Clock Component
*   dev-php/[symfony-css-selector](https://github.com/symfony/css-selector) | Symfony CssSelector Component
*   dev-php/[symfony-dependency-injection](https://github.com/symfony/dependency-injection) | Symfony DependencyInjection Component
*   dev-php/[symfony-deprecation-contracts](https://github.com/symfony/deprecation-contracts) | A generic function and convention to trigger deprecation notices
*   dev-php/[symfony-doctrine-bridge](https://github.com/symfony/doctrine-bridge) | Symfony Doctrine Bridge
*   dev-php/[symfony-doctrine-messenger](https://github.com/symfony/doctrine-messenger) | Symfony Doctrine Messenger
*   dev-php/[symfony-dom-crawler](https://github.com/symfony/dom-crawler) | Symfony DomCrawler Component
*   dev-php/[symfony-emoji](https://github.com/symfony/emoji) | Provides access to emoji characters
*   dev-php/[symfony-error-handler](https://github.com/symfony/error-handler) | Tools to manage errors and ease debugging PHP code
*   dev-php/[symfony-event-dispatcher](https://github.com/symfony/event-dispatcher) | Symfony EventDispatcher Component
*   dev-php/[symfony-event-dispatcher-contracts](https://github.com/symfony/event-dispatcher-contracts) | A set of event dispatcher abstractions
*   dev-php/[symfony-expression-language](https://github.com/symfony/expression-language) | Symfony ExpressionLanguage Component
*   dev-php/[symfony-filesystem](https://github.com/symfony/filesystem) | Provides basic utilities for the filesystem
*   dev-php/[symfony-finder](https://github.com/symfony/finder) | Symfony Finder Component
*   dev-php/[symfony-form](https://github.com/symfony/form) | Symfony Form Component
*   dev-php/[symfony-html-sanitizer](https://github.com/symfony/html-sanitizer) | Symfony HtmlSanitizer Component
*   dev-php/[symfony-http-client](https://github.com/symfony/http-client) | Symfony HttpClient Component
*   dev-php/[symfony-http-client-contracts](https://github.com/symfony/http-client-contracts) | Symfony HttpClient Contracts
*   dev-php/[symfony-http-foundation](https://github.com/symfony/http-foundation) | Defines an object-oriented layer for the HTTP specification
*   dev-php/[symfony-http-kernel](https://github.com/symfony/http-kernel) | Structured process for converting a Request into a Response
*   dev-php/[symfony-intl](https://github.com/symfony/intl) | Symfony Intl Component
*   dev-php/[symfony-ldap](https://github.com/symfony/ldap) | Symfony Ldap Component
*   dev-php/[symfony-lock](https://github.com/symfony/lock) | Symfony Lock Component
*   dev-php/[symfony-messenger](https://github.com/symfony/messenger) | Symfony Messenger Component
*   dev-php/[symfony-mime](https://github.com/symfony/mime) | Symfony MIME Component
*   dev-php/[symfony-options-resolver](https://github.com/symfony/options-resolver) | Symfony OptionsResolver Component
*   dev-php/[symfony-password-hasher](https://github.com/symfony/password-hasher) | Symfony PasswordHasher Component
*   dev-php/[symfony-phpunit-bridge](https://github.com/symfony/phpunit-bridge) | Symfony PHPUnit Bridge
*   dev-php/[symfony-polyfill-ctype](https://github.com/symfony/polyfill-ctype) | Symfony polyfill for ctype functions
*   dev-php/[symfony-polyfill-intl-grapheme](https://github.com/symfony/polyfill-intl-grapheme) | Symfony polyfill for intl's grapheme_ functions
*   dev-php/[symfony-polyfill-intl-icu](https://github.com/symfony/polyfill-intl-icu) | Symfony polyfill for intl's ICU-related data and classes
*   dev-php/[symfony-polyfill-intl-idn](https://github.com/symfony/polyfill-intl-idn) | Symfony polyfill for intl's idn_to_ascii and idn_to_utf8 functions
*   dev-php/[symfony-polyfill-intl-normalizer](https://github.com/symfony/polyfill-intl-normalizer) | Symfony polyfill for intl's Normalizer class
*   dev-php/[symfony-polyfill-mbstring](https://github.com/symfony/polyfill-mbstring) | Symfony polyfill for the Mbstring extension
*   dev-php/[symfony-polyfill-php80](https://github.com/symfony/polyfill-php80) | Backport of some PHP 8.0+ features to lower PHP versions
*   dev-php/[symfony-polyfill-php81](https://github.com/symfony/polyfill-php81) | Backport of some PHP 8.1+ features to lower PHP versions
*   dev-php/[symfony-polyfill-php83](https://github.com/symfony/polyfill-php83) | Backport of some PHP 8.3+ features to lower PHP versions
*   dev-php/[symfony-polyfill-php84](https://github.com/symfony/polyfill-php84) | Backport of some PHP 8.4+ features to lower PHP versions
*   dev-php/[symfony-polyfill-php85](https://github.com/symfony/polyfill-php85) | Backport of some PHP 8.5+ features to lower PHP versions
*   dev-php/[symfony-polyfill-uuid](https://github.com/symfony/polyfill-uuid) | Symfony polyfill for uuid functions
*   dev-php/[symfony-process](https://github.com/symfony/process) | Executes commands in sub-processes
*   dev-php/[symfony-property-access](https://github.com/symfony/property-access) | Symfony PropertyAccess Component
*   dev-php/[symfony-property-info](https://github.com/symfony/property-info) | Symfony PropertyInfo Component
*   dev-php/[symfony-rate-limiter](https://github.com/symfony/rate-limiter) | Symfony Rate Limiter Component
*   dev-php/[symfony-routing](https://github.com/symfony/routing) | Symfony Routing Component
*   dev-php/[symfony-security-core](https://github.com/symfony/security-core) | Symfony Security Core Component
*   dev-php/[symfony-security-csrf](https://github.com/symfony/security-csrf) | Symfony Security CSRF Component
*   dev-php/[symfony-security-http](https://github.com/symfony/security-http) | Symfony Security HTTP Component
*   dev-php/[symfony-serializer](https://github.com/symfony/serializer) | Symfony Serializer Component
*   dev-php/[symfony-service-contracts](https://github.com/symfony/service-contracts) | A set of service abstractions
*   dev-php/[symfony-stopwatch](https://github.com/symfony/stopwatch) | Symfony Stopwatch Component
*   dev-php/[symfony-string](https://github.com/symfony/string) | An object-oriented API to strings
*   dev-php/[symfony-translation](https://github.com/symfony/translation) | Symfony Translation Component
*   dev-php/[symfony-translation-contracts](https://github.com/symfony/translation-contracts) | Symfony Translation Contracts
*   dev-php/[symfony-type-info](https://github.com/symfony/type-info) | Extracts PHP types information
*   dev-php/[symfony-uid](https://github.com/symfony/uid) | Object-oriented API to generate and represent UIDs
*   dev-php/[symfony-validator](https://github.com/symfony/validator) | Symfony Validator Component
*   dev-php/[symfony-var-dumper](https://github.com/symfony/var-dumper) | Mechanisms for walking through any arbitrary PHP variable
*   dev-php/[symfony-var-exporter](https://github.com/symfony/var-exporter) | Symfony VarExporter Component
*   dev-php/[symfony-yaml](https://github.com/symfony/yaml) | Symfony Yaml Component
*   dev-php/[theseer-Autoload](https://github.com/theseer/Autoload) | PHP Autoload Builder
*   dev-php/[theseer-DirectoryScanner](https://github.com/theseer/DirectoryScanner) | A recursive directory scanner and filter
*   dev-php/[theseer-tokenizer](https://github.com/theseer/tokenizer) | Convert tokenized PHP source code into XML and other formats
*   dev-php/[twig](https://github.com/twigphp/Twig) | PHP templating engine with syntax similar to Django
*   dev-php/[ulrichsg-getopt-php](https://github.com/getopt-php/getopt-php) | A PHP library for command-line argument processing
*   dev-php/[web-token-jwt-library](https://github.com/web-token/jwt-library) | PHP JWT Library
*   dev-php/[webmozart-assert](https://github.com/webmozarts/assert) | Webmozart Assert
*   dev-php/[zetacomponents-Base](https://github.com/zetacomponents/Base) | Base package for any Zeta component
*   dev-php/[zetacomponents-ConsoleTools](https://github.com/zetacomponents/ConsoleTools) | A set of classes to do different actions with the console
*   dev-php/[zetacomponents-UnitTest](https://github.com/zetacomponents/UnitTest) | Unit tests for any Zeta component
*   dev-python/[aardwolf](https://github.com/skelsec/aardwolf) | Asynchronous RDP client for Python
*   dev-python/[adal](https://github.com/AzureAD/azure-activedirectory-library-for-python) | Library for authentication in Azure Active Directory
*   dev-python/[advanced-alchemy](https://github.com/litestar-org/advanced-alchemy) | Ready-to-go SQLAlchemy concoctions
*   dev-python/[aesedb](https://github.com/skelsec/aesedb) | NTDS parser toolkit
*   dev-python/[aiohttp-retry](https://github.com/inyutin/aiohttp_retry) | Simple aiohttp retry client
*   dev-python/[aiomultiprocess](https://github.com/omnilib/aiomultiprocess) | asyncio version of the standard multiprocessing module
*   dev-python/[aiosmb](https://github.com/skelsec/aiosmb) | Asynchronous SMB protocol implementation
*   dev-python/[aiowinreg](https://github.com/skelsec/aiowinreg) | Windows registry file reader
*   dev-python/[annotated-doc](https://github.com/fastapi/annotated-doc) | Document parameters, class attributes and variables inline
*   dev-python/[annoy](https://github.com/spotify/annoy) | Approximate Nearest Neighbors in C++/Python
*   dev-python/[anyconfig](https://github.com/ssato/python-anyconfig) | Generic access to configuration files in any formats
*   dev-python/[antlr3-python-runtime](https://github.com/antlr/antlr3) | Python runtime library for ANTLR 3-generated parsers
*   dev-python/[apeye](https://github.com/domdfcoding/apeye) | Handy tools for working with URLs and APIs
*   dev-python/[apeye-core](https://github.com/domdfcoding/apeye-core) | Core functionality for the apeye library
*   dev-python/[apispec](https://github.com/marshmallow-code/apispec) | A pluggable API specification generator
*   dev-python/[apispec-webframeworks](https://github.com/marshmallow-code/apispec-webframeworks) | Web framework plugins for apispec
*   dev-python/[applicationinsights](https://github.com/microsoft/ApplicationInsights-Python) | Application Insights SDK for Python
*   dev-python/[arc4](https://github.com/manicmaniac/arc4) | A small and insanely fast ARCFOUR (RC4) cipher
*   dev-python/[asgi-lifespan](https://github.com/florimondmanca/asgi-lifespan) | Programmatic startup/shutdown of ASGI apps
*   dev-python/[asn1tools](https://github.com/eerimoq/asn1tools) | ASN.1 parsing, encoding and decoding
*   dev-python/[aspectlib](https://github.com/ionelmc/python-aspectlib) | Aspect-oriented programming, monkey-patch and decorators library
*   dev-python/[assertpy](https://github.com/assertpy/assertpy) | Assertion library for unit testing
*   dev-python/[asyauth](https://github.com/skelsec/asyauth) | Unified authentication library
*   dev-python/[asyncpg](https://github.com/MagicStack/asyncpg) | A fast PostgreSQL Database Client Library for Python/asyncio
*   dev-python/[asysocks](https://github.com/skelsec/asysocks) | Asynchronous socks and http proxy library
*   dev-python/[avro](https://avro.apache.org) | Avro is a serialization and RPC framework
*   dev-python/[aws-cryptography-internal-dynamodb](https://github.com/aws/aws-cryptographic-material-providers-library) | AWS Cryptographic Internal ComAmazonawsDynamodb
*   dev-python/[aws-cryptography-internal-kms](https://github.com/aws/aws-cryptographic-material-providers-library) | AWS Cryptographic Internal ComAmazonAwsKms
*   dev-python/[aws-cryptography-internal-primitives](https://github.com/aws/aws-cryptographic-material-providers-library) | AWS Cryptographic Internal AwsCryptographyPrimitives
*   dev-python/[aws-cryptography-internal-standard-library](https://github.com/aws/aws-cryptographic-material-providers-library) | AWS Cryptographic Internal StandardLibrary
*   dev-python/[aws-cryptographic-material-providers](https://github.com/aws/aws-cryptographic-material-providers-library) | AWS Cryptographic Material Providers Library
*   dev-python/[aws-encryption-sdk](https://github.com/aws/aws-encryption-sdk-python) | AWS Encryption SDK
*   dev-python/[aws-lambda-builders](https://github.com/aws/aws-lambda-builders) | Python library to manage AWS Lambda functions
*   dev-python/[aws-lambda-powertools](https://github.com/aws-powertools/powertools-lambda-python) | A suite of Python utilities for AWS Lambda functions
*   dev-python/[azure-common](https://github.com/Azure/azure-python-devtools) | Microsoft Azure Client Common Library for Python
*   dev-python/[azure-core](https://github.com/Azure/azure-sdk-for-python) | Azure Core shared client library for Python
*   dev-python/[azure-identity](https://github.com/Azure/azure-sdk-for-python) | Azure Identity client library for Python
*   dev-python/[azure-keyvault-secrets](https://github.com/Azure/azure-sdk-for-python) | Microsoft Azure Key Vault Secrets Client Library for Python
*   dev-python/[azure-storage-blob](https://github.com/Azure/azure-sdk-for-python) | Microsoft Azure Storage Blobs Library for Python
*   dev-python/[backoff](https://github.com/litl/backoff) | Function decoration for backoff and retry
*   dev-python/[bc-detect-secrets](https://github.com/bridgecrewio/detect-secrets) | A fork of enterprise friendly way of detecting and preventing secrets
*   dev-python/[bc-jsonpath-ng](https://github.com/bridgecrewio/jsonpath-ng) | Python JSONPath Next-Generation
*   dev-python/[bc-python-hcl2](https://github.com/bridgecrewio/python-hcl2) | A fork of parser for HCL2 written in Python
*   dev-python/[beanie](https://github.com/BeanieODM/beanie) | Asynchronous Python ODM for MongoDB
*   dev-python/[billiard](https://github.com/celery/billiard) | Multiprocessing Pool Extensions
*   dev-python/[binaryornot](https://github.com/audreyfeldroy/binaryornot) | Python package to guess whether a file is binary or text
*   dev-python/[bitstruct](https://github.com/eerimoq/bitstruct) | Python bit pack/unpack package
*   dev-python/[bleak](https://github.com/hbldh/bleak) | Bluetooth Low Energy platform Agnostic Klient
*   dev-python/[bloodhound](https://github.com/dirkjanm/bloodhound.py) | Python based ingestor for BloodHound
*   dev-python/[boto](https://github.com/boto/boto) | Amazon Web Services Library
*   dev-python/[boto3-stubs](https://github.com/youtype/mypy_boto3_builder) | Type annotations for boto3
*   dev-python/[botocore-stubs](https://github.com/youtype/botocore-stubs) | Type annotations and code completion for botocore
*   dev-python/[bson](https://github.com/py-bson/bson) | Independent BSON codec for Python
*   dev-python/[cached-property](https://github.com/pydanny/cached-property) | A cached-property for decorating methods in classes
*   dev-python/[celery](https://github.com/celery/celery) | Asynchronous task job queue based on distributed message passing
*   dev-python/[certipy-ad](https://github.com/ly4k/Certipy) | Active Directory Certificate Services enumeration and abuse
*   dev-python/[channels](https://github.com/django/channels) | Brings async, event-driven capabilities to Django
*   dev-python/[chalice](https://github.com/aws/chalice) | Python Serverless Microframework for AWS
*   dev-python/[chevron](https://github.com/noahmorrison/chevron) | Mustache templating language renderer
*   dev-python/[cfgv](https://github.com/asottile/cfgv) | Validate configuration and produce human readable error messages
*   dev-python/[circuitbreaker](https://github.com/fabfuel/circuitbreaker) | Python Circuit Breaker pattern implementation
*   dev-python/[ciso8601](https://github.com/closeio/ciso8601) | Fast ISO8601 date time parser for Python written in C
*   dev-python/[click-completion](https://github.com/click-contrib/click-completion) | Enhanced completion for bash, fish, zsh in Click
*   dev-python/[click-repl](https://github.com/click-contrib/click-repl) | Subcommand REPL for click apps
*   dev-python/[coincidence](https://github.com/python-coincidence/coincidence) | Helper functions for pytest
*   dev-python/[colorpedia](https://github.com/joowani/colorpedia) | Command-line tool for looking up colors and palettes
*   dev-python/[consolekit](https://github.com/domdfcoding/consolekit) | Additional utilities for click
*   dev-python/[containerregistry](https://github.com/google/containerregistry) | Python libraries and tools for interacting with Docker registries
*   dev-python/[commandlines](https://github.com/chrissimpkins/commandlines) | Python command line argument to object parsing library
*   dev-python/[configparser](https://github.com/jaraco/configparser) | Backport of configparser from Python 3
*   dev-python/[convertdate](https://github.com/fitnr/convertdate) | Utils for converting between date formats and calculating holidays
*   dev-python/[coreapi](https://github.com/core-api/python-client) | Python client library for Core API
*   dev-python/[coreschema](https://github.com/core-api/python-coreschema) | Python CoreSchema
*   dev-python/[cprint](https://github.com/EVasseure/cprint) | Printing in color in python
*   dev-python/[crayons](https://github.com/kennethreitz/crayons) | Text UI colors
*   dev-python/[cron-converter](https://github.com/Sonic0/cron-converter) | Cron string parser and scheduler for Python
*   dev-python/[cron-descriptor](https://github.com/Salamek/cron-descriptor) | Converts cron expressions into human readable strings
*   dev-python/[crossplane](https://github.com/nginxinc/crossplane) | Fast and reliable NGINX configuration parser
*   dev-python/[cross-web](https://github.com/usecross/cross-web) | A library for working with web frameworks
*   dev-python/[ctypescrypto](https://github.com/vbwagner/ctypescrypto) | File format determination library for Python
*   dev-python/[curio](https://github.com/dabeaz/curio) | Coroutine-based library for concurrent Python systems programming
*   dev-python/[cyclonedx-python-lib](https://github.com/CycloneDX/cyclonedx-python-lib) | Python library for generating CycloneDX SBOMs
*   dev-python/[daff](https://github.com/paulfitz/daff) | Diff and patch tables
*   dev-python/[dafnyruntimepython](https://github.com/dafny-lang/dafny) | Dafny runtime for Python
*   dev-python/[daphne](https://github.com/django/daphne) | Django ASGI (HTTP/WebSocket) server
*   dev-python/[dataclasses](https://github.com/ericvsmith/dataclasses) | A backport of the dataclasses module for Python 3.6
*   dev-python/[dataclasses-jsonschema](https://github.com/s-knibbs/dataclasses-jsonschema) | JSON schema generation from dataclasses
*   dev-python/[datadiff](https://sourceforge.net/projects/datadiff/) | A library for diffs of python data structures
*   dev-python/[dateparser](https://github.com/scrapinghub/dateparser) | Date parsing library designed to parse dates from HTML pages
*   dev-python/[dbt-adapters](https://github.com/dbt-labs/dbt-adapters) | The set of adapter protocols and base functionality for dbt-core
*   dev-python/[dbt-common](https://github.com/dbt-labs/dbt-common) | The shared common utilities for dbt
*   dev-python/[dbt-postgres](https://github.com/dbt-labs/dbt-adapters) | The dbt adapter used to transform data loaded into a PostgreSQL
*   dev-python/[dbt-protos](https://github.com/dbt-labs/proto-python-public) | Protocol Buffer bindings for dbt
*   dev-python/[dbt-semantic-interfaces](https://github.com/dbt-labs/dbt-semantic-interfaces) | The shared semantic layer definitions that dbt-core and MetricFlow use
*   dev-python/[dbt-tests-adapter](https://github.com/dbt-labs/dbt-adapters) | The set of reusable tests and test fixtures for dbt
*   dev-python/[db-dtypes](https://github.com/googleapis/python-db-dtypes-pandas) | Pandas Data Types for SQL systems
*   dev-python/[diagrams](https://github.com/mingrammer/diagrams) | Diagram as Code for prototyping cloud system architectures
*   dev-python/[dishka](https://github.com/reagento/dishka) | Cute DI framework with scopes and agreeable API
*   dev-python/[decli](https://github.com/Woile/decli) | Minimal declarative cli tool
*   dev-python/[deep-merge](https://github.com/halfak/deep_merge) | A simple utility for merging python dictionaries
*   dev-python/[deprecation-alias](https://github.com/domdfcoding/deprecation-alias) | A wrapper around 'deprecation' providing support for deprecated aliases
*   dev-python/[dist-meta](https://github.com/repo-helper/dist-meta) | Parse and create Python distribution metadata
*   dev-python/[dj-rest-auth](https://github.com/iMerica/dj-rest-auth) | Authentication and Registration in Django Rest Framework
*   dev-python/[django-allauth](https://codeberg.org/allauth/django-allauth) | Django 3rd party (social) account authentication
*   dev-python/[django-choices-field](https://github.com/bellini666/django-choices-field) | Django TextChoices/IntegerChoices enum
*   dev-python/[django-celery-beat](https://github.com/celery/django-celery-beat) | Celery Periodic Tasks for Django
*   dev-python/[django-debug-toolbar](https://github.com/django-debug-toolbar/django-debug-toolbar) | A configurable set of panels that display debug information
*   dev-python/[django-environ](https://github.com/joke2k/django-environ) | An environment variables to configure Django
*   dev-python/[django-htmx](https://github.com/adamchainz/django-htmx) | Extensions for using Django with htmx
*   dev-python/[django-fake-model](https://github.com/erm0l0v/django-fake-model) | A library for creating fake models in the unit tests
*   dev-python/[django-graphiql-debug-toolbar](https://github.com/flavors/django-graphiql-debug-toolbar) | Django Debug Toolbar for GraphiQL IDE
*   dev-python/[django-guardian](https://github.com/django-guardian/django-guardian) | Implementation of per object permissions for Django
*   dev-python/[django-jsonfield](https://github.com/dmkoch/django-jsonfield) | A Django field to store validated JSON in your model
*   dev-python/[django-jinja](https://github.com/niwinz/django-jinja) | Jinja2 templating language integrated in Django
*   dev-python/[django-model-utils](https://github.com/jazzband/django-model-utils) | Django model mixins and utilities
*   dev-python/[django-mptt](https://github.com/django-mptt/django-mptt) | Utilities for implementing a modified pre-order traversal tree in django
*   dev-python/[django-ninja](https://github.com/vitalik/django-ninja) | Fast Django REST Framework
*   dev-python/[django-oauth-toolkit](https://github.com/jazzband/django-oauth-toolkit) | OAuth2 Provider for Django
*   dev-python/[django-pipeline](https://github.com/jazzband/django-pipeline) | An asset packaging library for Django
*   dev-python/[django-pglocks](https://github.com/Xof/django-pglocks) | PostgreSQL locking context managers and functions for Django
*   dev-python/[django-rest-knox](https://github.com/jazzband/django-rest-knox) | Authentication module for Django Rest Framework
*   dev-python/[django-rich](https://github.com/adamchainz/django-rich) | Extensions for using Rich with Django
*   dev-python/[django-rq](https://github.com/rq/django-rq) | Django integration for Redis Queue
*   dev-python/[django-storages](https://github.com/jschneier/django-storages) | Support for many storage backends in Django
*   dev-python/[django-tree-queries](https://github.com/feincms/django-tree-queries) | Tree queries with explicit opt-in, without configurability
*   dev-python/[djangorestframework-camel-case](https://github.com/vbabiy/djangorestframework-camel-case) | Camel case JSON support for Django REST framework
*   dev-python/[djangorestframework-dataclasses](https://github.com/oxan/djangorestframework-dataclasses) | Dataclasses serializer for Django REST framework
*   dev-python/[djangorestframework-gis](https://github.com/openwisp/django-rest-framework-gis) | Geographic add-ons for Django REST Framework
*   dev-python/[djangorestframework-recursive](https://github.com/heywbj/django-rest-framework-recursive) | Recursive Serialization for Django REST framework
*   dev-python/[djangorestframework-simplejwt](https://github.com/jazzband/djangorestframework-simplejwt) | JSON Web Token authentication plugin for the Django REST Framework
*   dev-python/[dockerfile-parse](https://github.com/containerbuildsystem/dockerfile-parse) | Python library for parsing Dockerfile files
*   dev-python/[dom-toml](https://github.com/domdfcoding/dom_toml) | Dom's tools for Tom's Obvious, Minimal Language
*   dev-python/[domdf-python-tools](https://github.com/domdfcoding/domdf_python_tools) | Helpful functions for Python
*   dev-python/[dpath](https://github.com/dpath-maintainers/dpath-python) | A python module that will check for package updates
*   dev-python/[dploot](https://github.com/zblurx/dploot) | DPAPI looting remotely and locally
*   dev-python/[drf-nested-routers](https://github.com/alanjds/drf-nested-routers) | Nested resources for the Django Rest Framework
*   dev-python/[drf-spectacular](https://github.com/tfranzel/drf-spectacular) | Sane and flexible OpenAPI 3 schema generation for Django REST framework
*   dev-python/[drf-spectacular-sidecar](https://github.com/tfranzel/drf-spectacular-sidecar) | Self-contained distribution builds of Swagger UI and Redoc with Django
*   dev-python/[drf-yasg](https://github.com/axnsan12/drf-yasg) | Yet another Swagger generator
*   dev-python/[dropbox](https://github.com/dropbox/dropbox-sdk-python) | Official Dropbox API Client
*   dev-python/[dsinternals](https://github.com/p0dalirius/pydsinternals) | Directory Services Internals Library
*   dev-python/[dunamai](https://github.com/mtkennerly/dunamai) | Dynamic versioning library and CLI
*   dev-python/[durationpy](https://github.com/icholy/durationpy) | Converting between datetime.timedelta and Go Duration strings
*   dev-python/[email-validator](https://github.com/JoshData/python-email-validator) | An email syntax and deliverability validation library
*   dev-python/[face](https://github.com/mahmoud/face) | Straightforward CLI parsing and dispatching microframework
*   dev-python/[factory-boy](https://github.com/FactoryBoy/factory_boy) | A fixtures replacement tool
*   dev-python/[fakeldap](https://github.com/zulip/fakeldap) | An implementation of a LDAPObject to fake a ldap server
*   dev-python/[faker](https://github.com/joke2k/faker) | Python package that generates fake data
*   dev-python/[fastapi](https://github.com/fastapi/fastapi) | FastAPI framework
*   dev-python/[fastavro](https://github.com/fastavro/fastavro) | Fast Avro for Python
*   dev-python/[fido2](https://github.com/Yubico/python-fido2) | Python based FIDO 2.0 library
*   dev-python/[filecheck](https://github.com/AntonLydike/filecheck) | A Python-native clone of LLVMs FileCheck tool
*   dev-python/[filetype](https://github.com/h2non/filetype.py) | Infer file type and MIME type of any file/buffer
*   dev-python/[fire](https://github.com/google/python-fire) | Library for automatically generating CLI from object
*   dev-python/[first](https://github.com/hynek/first) | Return the first true value of an iterable
*   dev-python/[fleep](https://github.com/floyernick/fleep-py) | File format determination library for Python
*   dev-python/[flup](https://www.saddi.com/software/flup/) | Random assortment of WSGI servers
*   dev-python/[frozendict](https://github.com/Marco-Sulla/python-frozendict) | A simple immutable dictionary for Python
*   dev-python/[gcs-oauth2-boto-plugin](https://github.com/GoogleCloudPlatform/gcs-oauth2-boto-plugin) | OAuth 2.0 plugin for Google Cloud Storage credentials in Boto
*   dev-python/[gensim](https://github.com/piskvorky/gensim) | Topic Modelling for Humans
*   dev-python/[gevent](https://github.com/gevent/gevent) | Coroutine-based concurrency library for Python
*   dev-python/[git-url-parse](https://github.com/coala/git-url-parse) | A simple GIT URL parser
*   dev-python/[glom](https://github.com/mahmoud/glom) | A declarative object transformer for conglomerating nested data
*   dev-python/[google-apitools](https://github.com/google/apitools) | Python library to manipulate Google APIs
*   dev-python/[google-crc32c](https://github.com/googleapis/python-crc32c) | Hardware-based implementation of the CRC32C hashing algorithm
*   dev-python/[google-cloud-appengine-admin](https://github.com/googleapis/google-cloud-python) | Python Client for App Engine Admin
*   dev-python/[google-cloud-appengine-logging](https://github.com/googleapis/google-cloud-python) | Python Client for AppEngine Logging
*   dev-python/[google-cloud-audit-log](https://github.com/googleapis/google-cloud-python) | Python Client for Audit Log
*   dev-python/[google-cloud-bigquery](https://github.com/googleapis/google-cloud-python) | Google Cloud BigQuery API client library
*   dev-python/[google-cloud-bigquery-logging](https://github.com/googleapis/google-cloud-python) | Python Client for BigQuery Logging
*   dev-python/[google-cloud-bigquery-storage](https://github.com/googleapis/google-cloud-python) | Google Cloud Bigquery Storage API client library
*   dev-python/[google-cloud-bigtable](https://github.com/googleapis/google-cloud-python) | Python Client for Cloud Bigtable
*   dev-python/[google-cloud-core](https://github.com/googleapis/google-cloud-python) | Google Cloud API client core library
*   dev-python/[google-cloud-datacatalog](https://github.com/googleapis/google-cloud-python) | Google Cloud Datacatalog API client library
*   dev-python/[google-cloud-firestore](https://github.com/googleapis/python-firestore) | Google Cloud Firestore API client library
*   dev-python/[google-cloud-iam](https://github.com/googleapis/google-cloud-python) | Google Cloud IAM API client library
*   dev-python/[google-cloud-kms](https://github.com/googleapis/google-cloud-python) | Python Client for Google Cloud Key Management Service
*   dev-python/[google-cloud-monitoring](https://github.com/googleapis/google-cloud-python) | Google Cloud Monitoring API client library
*   dev-python/[google-cloud-pubsub](https://github.com/googleapis/google-cloud-python) | Google Cloud Pub/Sub API client library
*   dev-python/[google-cloud-pubsublite](https://github.com/googleapis/python-pubsublite) | Python client library for Google Cloud Pub/Sub Lite
*   dev-python/[google-cloud-resource-manager](https://github.com/googleapis/google-cloud-python) | Google Cloud Resource Manager API client library
*   dev-python/[google-cloud-secret-manager](https://github.com/googleapis/google-cloud-python) | Google Cloud Storage API client library
*   dev-python/[google-cloud-spanner](https://github.com/googleapis/python-spanner) | Google Cloud Spanner API client library
*   dev-python/[google-cloud-storage](https://github.com/googleapis/google-cloud-python) | Google Cloud Storage API client library
*   dev-python/[google-cloud-testutils](https://github.com/googleapis/google-cloud-python) | Google Cloud Storage API client library
*   dev-python/[google-reauth](https://github.com/Google/google-reauth-python) | Google Reauth Python Library
*   dev-python/[google-resumable-media](https://github.com/googleapis/google-cloud-python) | Utilities for Google Media Downloads and Resumable Uploads
*   dev-python/[graphene](https://github.com/graphql-python/graphene) | GraphQL framework for Python
*   dev-python/[graphene-django](https://github.com/graphql-python/graphene-django) | A Django integration for Graphene
*   dev-python/[graphviz](https://github.com/xflr6/graphviz) | Simple Python interface for Graphviz
*   dev-python/[graphql-core](https://github.com/graphql-python/graphql-core) | Python port of GraphQL.js
*   dev-python/[graphql-relay](https://github.com/graphql-python/graphql-relay-py) | A library to help construct a graphql-py server supporting react-relay
*   dev-python/[grpc-interceptor](https://github.com/d5h-foss/grpc-interceptor) | Simplifies gRPC interceptors
*   dev-python/[grpc-google-iam-v1](https://github.com/googleapis/google-cloud-python) | Python Client for Cloud Identity and Access Management
*   dev-python/[gssapi](https://github.com/pythongssapi/python-gssapi) | A Python interface to RFC 2743/2744
*   dev-python/[handy-archives](https://github.com/mongomock/mongomock) | Small library for mocking pymongo collection objects for testing purposes
*   dev-python/[hatch-requirements-txt](https://github.com/repo-helper/hatch-requirements-txt) | Hatchling plugin to read project dependencies from requirements.txt
*   dev-python/[hijridate](https://github.com/mhalshehri/hijri-converter) | Hijri-Gregorian date converter
*   dev-python/[hijri-converter](https://github.com/mhalshehri/hijri-converter) | Hijri-Gregorian date converter
*   dev-python/[hsh](https://github.com/chrissimpkins/hsh) | Simple cross-platform file hash digests and file integrity checks
*   dev-python/[html5tagger](https://github.com/sanic-org/html5tagger) | Pythonic HTML generation/templating
*   dev-python/[httpx-sse](https://github.com/florimondmanca/httpx-sse) | Consume Server-Sent Event (SSE) messages with HTTPX
*   dev-python/[identify](https://github.com/pre-commit/identify) | File identification library for Python
*   dev-python/[igraph](https://github.com/igraph/python-igraph) | Python interface for igraph
*   dev-python/[impacket](https://github.com/fortra/impacket) | Collection of Python classes for working with network protocols
*   dev-python/[inquirer](https://github.com/magmax/python-inquirer) | Collection of common interactive command line user interfaces
*   dev-python/[itypes](https://github.com/tomchristie/itypes) | Simple immutable types for python
*   dev-python/[jdatetime](https://github.com/slashmili/jdatetime) | Jalali implementation of Python's datetime module
*   dev-python/[jalali-core](https://github.com/slashmili/jalali-core) | Gregorian to Jalali and inverse date convertor
*   dev-python/[jiter](https://github.com/pydantic/jiter) | Fast iterable JSON parser
*   dev-python/[jproperties](https://github.com/Tblue/python-jproperties) | Java Property file parser and writer for Python
*   dev-python/[jsmin](https://github.com/tikitu/jsmin) | JavaScript minifier
*   dev-python/[jsonfield](https://github.com/rpkilby/jsonfield) | A reusable Django model field for storing ad-hoc JSON data
*   dev-python/[kubernetes](https://github.com/kubernetes-client/python) | Kubernetes Python Client
*   dev-python/[langdetect](https://github.com/Mimino666/langdetect) | Language detection library ported from Google
*   dev-python/[lazy-model](https://github.com/BeanieODM/lazy_model) | Lazy parsing for Pydantic models
*   dev-python/[ldapdomaindump](https://github.com/dirkjanm/ldapdomaindump) | Active Directory information dumper via LDAP
*   dev-python/[libvalkey](https://github.com/valkey-io/libvalkey-py) | Python wrapper for libvalkey
*   dev-python/[litestar](https://github.com/litestar-org/litestar) | A production-ready, highly performant, extensible ASGI API Framework
*   dev-python/[litestar-htmx](https://github.com/litestar-org/litestar-htmx) | The HTMX Plugin for Litestar
*   dev-python/[livereload](https://github.com/lepture/python-livereload) | Python LiveReload is an awesome tool for web developers
*   dev-python/[luhn](https://github.com/mmcloughlin/luhn) | Generate and verify Luhn check digits
*   dev-python/[llvmlite](https://github.com/numba/llvmlite) | A lightweight wrapper around basic LLVM functionality
*   dev-python/[lsassy](https://github.com/login-securite/lsassy) | Python library to extract credentials from lsass remotely
*   dev-python/[markdown2](https://github.com/trentm/python-markdown2) | A fast and complete Python implementation of Markdown
*   dev-python/[markuppy](https://github.com/tylerbakke/MarkupPy) | An HTML/XML generator
*   dev-python/[mashumaro](https://github.com/Fatal1ty/mashumaro) | Fast and well tested serialization library
*   dev-python/[masky](https://pypi.org/project/masky) | Remotely dump domain user credentials via an ADCS
*   dev-python/[mbedtls](https://github.com/Synss/python-mbedtls) | Cryptographic library with an mbed TLS back end
*   dev-python/[mcp](https://github.com/modelcontextprotocol/python-sdk) | Python SDK for Model Context Protocol
*   dev-python/[minidump](https://github.com/skelsec/minidump) | Python library to parse Windows minidump file format
*   dev-python/[minikerberos](https://github.com/skelsec/minikerberos) | Kerberos manipulation library
*   dev-python/[minijinja](https://github.com/mitsuhiko/minijinja) | Powerful template engine for Rust with minimal dependencies
*   dev-python/[minio](https://github.com/minio/minio-py) | MinIO Client SDK for Python
*   dev-python/[mkrecipe](https://github.com/repo-helper/mkrecipe) | Recipes for building conda packages
*   dev-python/[mmh3](https://github.com/hajimes/mmh3) | Python extension for MurmurHash
*   dev-python/[mocket](https://github.com/mindflayer/python-mocket) | Socket Mock Framework
*   dev-python/[mockupdb](https://github.com/mongodb-labs/mongo-mockup-db) | MongoDB Wire Protocol server library
*   dev-python/[mock-django](https://github.com/dcramer/mock-django) | A simple library for mocking certain Django behavior
*   dev-python/[model-bakery](https://github.com/model-bakers/model_bakery) | Smart object creation facility for Django
*   dev-python/[mongo-thingy](https://github.com/Refty/mongo-thingy) | Object-Document Mapper to use MongoDB with Python
*   dev-python/[mongoengine](https://github.com/MongoEngine/mongoengine) | Python Object-Document Mapper for working with MongoDB
*   dev-python/[mongomock](https://github.com/mongomock/mongomock) | Small library for mocking pymongo collection objects for testing purposes
*   dev-python/[mongomock-motor](https://github.com/michaelkryukov/mongomock_motor) | Library for mocking AsyncIOMotorClient built on top of mongomock
*   dev-python/[montydb](https://github.com/davidlatwe/montydb) | MongoDB implemented in Python
*   dev-python/[motor](https://github.com/mongodb/motor) | Non-blocking MongoDB driver for Tornado or asyncio
*   dev-python/[moviepy](https://github.com/Zulko/moviepy) | Video editing with Python
*   dev-python/[msal](https://github.com/AzureAD/microsoft-authentication-library-for-python) | Microsoft Authentication Library (MSAL) for Python
*   dev-python/[msal-extensions](https://github.com/AzureAD/microsoft-authentication-extensions-for-python) | Microsoft Authentication Extensions for Python
*   dev-python/[msldap](https://github.com/skelsec/msldap) | LDAP library for auditing MS AD
*   dev-python/[msrest](https://github.com/Azure/msrest-for-python) | AutoRest swagger generator Python client runtime
*   dev-python/[mysql-connector-python](https://github.com/mysql/mysql-connector-python) | Python client library for MariaDB/MySQL
*   dev-python/[neo4j](https://github.com/neo4j/neo4j-python-driver) | Neo4j Bolt driver for Python
*   dev-python/[netaddr](https://github.com/drkjam/netaddr) | Network address representation and manipulation library
*   dev-python/[netapp-ontap](https://www.netapp.com/developer/) | A library for working with ONTAP's REST APIs simply in Python
*   dev-python/[ncclient](https://github.com/ncclient/ncclient) | Python library for NETCONF clients
*   dev-python/[nltk](https://github.com/nltk/nltk) | Natural Language Toolkit
*   dev-python/[nltkdata](https://www.nltk.org/nltk_data/) | Data files for NLTK
*   dev-python/[nmslib](https://github.com/nmslib/nmslib) | Non-Metric Space Library
*   dev-python/[oauth2client](https://github.com/googleapis/oauth2client) | Python library for accessing resources protected by OAuth 2.0
*   dev-python/[oci](https://github.com/oracle/oci-python-sdk) | Oracle Cloud Infrastructure Python SDK
*   dev-python/[onetimepass](https://github.com/tadeck/onetimepass) | One-time password library for HOTP and TOTP passwords
*   dev-python/[openai](https://github.com/openai/openai-python) | The official Python library for the OpenAI API
*   dev-python/[opentelemetry-exporter-otlp-proto-common](https://github.com/open-telemetry/opentelemetry-python) | OpenTelemetry Protobuf encoding
*   dev-python/[opentelemetry-exporter-otlp-proto-http](https://github.com/open-telemetry/opentelemetry-python) | OpenTelemetry Collector Protobuf over HTTP Exporter
*   dev-python/[opentelemetry-instrumentation](https://github.com/open-telemetry/opentelemetry-python-contrib) | Instrumentation Tools for OpenTelemetry Python
*   dev-python/[opentelemetry-instrumentation-asgi](https://github.com/open-telemetry/opentelemetry-python-contrib) | OpenTelemetry ASGI Instrumentation
*   dev-python/[opentelemetry-instrumentation-requests](https://github.com/open-telemetry/opentelemetry-python-contrib) | OpenTelemetry requests instrumentation
*   dev-python/[opentelemetry-instrumentation-threading](https://github.com/open-telemetry/opentelemetry-python-contrib) | OpenTelemetry requests instrumentation
*   dev-python/[opentelemetry-proto](https://github.com/open-telemetry/opentelemetry-python) | OpenTelemetry Python Proto
*   dev-python/[opentelemetry-resourcedetector-gcp](https://github.com/GoogleCloudPlatform/opentelemetry-operations-python) | OpenTelemetry Google Cloud Resource Detector
*   dev-python/[opentelemetry-test-utils](https://github.com/open-telemetry/opentelemetry-python) | Test utilities for OpenTelemetry unit tests
*   dev-python/[opentelemetry-util-http](https://github.com/open-telemetry/opentelemetry-python-contrib) | Web util for OpenTelemetry
*   dev-python/[oracledb](https://github.com/oracle/python-oracledb) | Python interface to Oracle Database
*   dev-python/[oscrypto](https://github.com/wbond/oscrypto) | Kerberos manipulation library
*   dev-python/[overrides](https://github.com/mkorpela/overrides) | A decorator to automatically detect mismatch when overriding a method
*   dev-python/[oyaml](https://github.com/wimglenn/oyaml) | Ordered YAML
*   dev-python/[packageurl-python](https://github.com/package-url/packageurl-python) | Python implementation of the package url spec
*   dev-python/[pandas-stubs](https://github.com/pandas-dev/pandas-stubs) | Type annotations for pandas
*   dev-python/[parameterized](https://github.com/wolever/parameterized) | Parameterized testing with any Python test framework
*   dev-python/[parsel](https://github.com/scrapy/parsel) | Utility to extract data from XML/HTML documents using XPath or CSS selectors
*   dev-python/[pathspec](https://github.com/cpburnz/python-path-specification) | A utility library for pattern matching of file paths
*   dev-python/[pendulum](https://github.com/python-pendulum/pendulum) | Python datetimes made easy
*   dev-python/[poetry-dynamic-versioning](https://github.com/mtkennerly/poetry-dynamic-versioning) | Plugin for Poetry to enable dynamic versioning based on VCS tags
*   dev-python/[policyuniverse](https://github.com/Netflix-Skunkworks/policyuniverse) | Parse and Process AWS IAM Policies, Statements, ARNs
*   dev-python/[polyfactory](https://github.com/litestar-org/polyfactory) | Mock data generation factories
*   dev-python/[port-for](https://github.com/fizyk/port-for) | An utility and python library for TCP ports management
*   dev-python/[portpicker](https://github.com/google/python_portpicker) | Library for finding available network ports
*   dev-python/[prance](https://github.com/RonnyPfannschmidt/prance) | Resolving Swagger/OpenAPI 2.0 and 3.0 Parser
*   dev-python/[proglog](https://github.com/Edinburgh-Genome-Foundry/Proglog) | Logs and progress bars manager for Python
*   dev-python/[promise](https://github.com/syrusakbary/promise) | Ultra-performant Promise implementation in Python
*   dev-python/[purl](https://github.com/codeinthehole/purl) | Simple Python URL class
*   dev-python/[pwdlib](https://github.com/frankie567/pwdlib) | Modern password hashing for Python
*   dev-python/[py-serializable](https://github.com/madpah/serializable) | Serialize and deserialize Python objects to and from JSON and XML
*   dev-python/[py3dns](https://launchpad.net/py3dns) | Python 3 DNS library
*   dev-python/[pyahocorasick](https://github.com/WojciechMula/pyahocorasick) | Python module implementing Aho-Corasick algorithm
*   dev-python/[pybeam](https://github.com/matwey/pybeam) | Python module to parse Erlang BEAM files
*   dev-python/[pycep-parser](https://github.com/gruebel/pycep) | A Python based Bicep parser
*   dev-python/[pycfmodel](https://github.com/Skyscanner/pycfmodel) | A python model for Cloud Formation scripts
*   dev-python/[pydantic-extra-types](https://github.com/pydantic/pydantic-extra-types) | Extra Pydantic types
*   dev-python/[pydantic-settings](https://github.com/pydantic/pydantic-settings) | Settings management using pydantic
*   dev-python/[pydash](https://github.com/dgilland/pydash) | The kitchen sink of Python functional utility libraries
*   dev-python/[pyinstrument](https://github.com/joerick/pyinstrument) | Call stack profiler for Python
*   dev-python/[pygaljs](https://github.com/ionelmc/python-pygaljs) | Python package providing assets from js module for pygal
*   dev-python/[pylnk3](https://github.com/strayge/pylnk) | Windows LNK File Parser and Creator
*   dev-python/[pymongo-auth-aws](https://github.com/mongodb/pymongo-auth-aws) | The Python MONGODB-AWS authentication mechanism for PyMongo
*   dev-python/[pymongocrypt](https://github.com/mongodb/libmongocrypt/tree/master/bindings/python) | Python bindings for libmongocrypt
*   dev-python/[pymssql](https://github.com/pymssql/pymssql) | DB-API interface to Microsoft SQL Server for Python
*   dev-python/[pymysql](https://github.com/PyMySQL/PyMySQL) | Pure-Python MySQL Driver
*   dev-python/[pynfsclient](https://github.com/Pennyw0rth/NfsClient) | Python library to simulate NFS client
*   dev-python/[pypsrp](https://github.com/jborean93/pypsrp) | PowerShell Remoting Protocol and WinRM for Python
*   dev-python/[pypi-json](https://github.com/repo-helper/pypi-json) | PyPI JSON API client library
*   dev-python/[pyproject-examples](https://github.com/repo-helper/pyproject-examples) | Example pyproject.toml configs for testing
*   dev-python/[pyproject-parser](https://github.com/repo-helper/pyproject-parser) | Parser for pyproject.toml
*   dev-python/[pypykatz](https://github.com/skelsec/pypykatz) | Python library to extract passwords from memory
*   dev-python/[pystache](https://github.com/PennyDreadfulMTG/pystache) | Mustache templating system for Python
*   dev-python/[pytest-benchmark](https://github.com/ionelmc/pytest-benchmark) | py.test fixture for benchmarking code
*   dev-python/[pytest-celery](https://github.com/celery/pytest-celery) | A shim pytest plugin to enable celery.contrib.pytest
*   dev-python/[pytest-codspeed](https://github.com/CodSpeedHQ/pytest-codspeed) | Pytest plugin to create CodSpeed benchmarks
*   dev-python/[pytest-databases](https://github.com/litestar-org/pytest-databases) | Reusable database fixtures for any and all databases
*   dev-python/[pytest-datadir-ng](https://github.com/Tblue/pytest-datadir-ng) | Fixtures for pytest to retrieve test resources from filesystem
*   dev-python/[pytest-django](https://github.com/pytest-dev/pytest-django) | A Django plugin for py.test
*   dev-python/[pytest-docker-tools](https://github.com/Jc2k/pytest-docker-tools) | Opionated helpers for creating py.test fixtures for Docker
*   dev-python/[pytest-emoji](https://github.com/hackebrot/pytest-emoji) | A pytest plugin that adds emojis to your test result report
*   dev-python/[pytest-examples](https://github.com/pydantic/pytest-examples) | Pytest plugin for testing examples in docstrings and markdown files
*   dev-python/[pytest-git](https://github.com/man-group/pytest-plugins) | Git repository fixture for py.test
*   dev-python/[pytest-insta](https://github.com/vberlier/pytest-insta) | A practical snapshot testing plugin for pytest
*   dev-python/[pytest-pythonpath](https://github.com/bigsassy/pytest-pythonpath) | plugin for adding to the PYTHONPATH from command line or configs
*   dev-python/[pytest-random-order](https://github.com/jbasko/pytest-random-order) | pytest plugin to randomise the order of tests
*   dev-python/[pytest-shutil](https://github.com/man-group/pytest-plugins) | A goodie-bag of unix shell and environment tools for py.test
*   dev-python/[pytest-snapshot](https://github.com/joseph-roitman/pytest-snapshot) | A plugin for snapshot testing with pytest
*   dev-python/[pytest-trio](https://github.com/python-trio/pytest-trio) | Python library for async concurrency and I/O
*   dev-python/[python-ulid](https://github.com/mdomke/python-ulid) | Universally unique lexicographically sortable identifier
*   dev-python/[pythonqt](https://mevislab.github.io/pythonqt/) | A dynamic Python binding for the Qt framework
*   dev-python/[python-crontab](https://gitlab.com/doctormo/python-crontab/) | Crontab module for reading and writing crontab files
*   dev-python/[python-hcl2](https://github.com/amplify-education/python-hcl2) | Python HCL2
*   dev-python/[python-libnmap](https://github.com/savon-noir/python-libnmap) | Python NMAP library
*   dev-python/[python3-openid](https://github.com/python-social-auth/social-core) | OpenID support for modern servers and consumers
*   dev-python/[python3-saml](https://github.com/SAML-Toolkits/python3-saml) | SAML Python3 Toolkit
*   dev-python/[pykickstart](https://github.com/pykickstart/pykickstart) | Python library for reading and writing kickstart files
*   dev-python/[pymeeus](https://github.com/architest/pymeeus) | Library of astronomical algorithms in Python
*   dev-python/[pyvcloud](https://github.com/vmware/pyvcloud) | VMware vCloud Director Python SDK
*   dev-python/[pyvmomi](https://github.com/vmware/pyvmomi) | VMware vSphere API Python Bindings
*   dev-python/[questionary](https://github.com/tmbo/questionary) | Python library to build pretty command line user prompts
*   dev-python/[random2](https://github.com/strichter/random2) | Python-2.7 random module ported to python-3
*   dev-python/[readchar](https://github.com/magmax/python-readchar) | Python library to read characters and key strokes
*   dev-python/[requests-mock](https://github.com/jamielennox/requests-mock) | Mock out responses from the requests package
*   dev-python/[reprint](https://github.com/Yinzo/reprint) | Binding variables and refreshing multi-line output in terminal
*   dev-python/[rich](https://github.com/willmcgugan/rich) | Validate configuration and produce human readable error messages
*   dev-python/[ripe-atlas-cousteau](https://github.com/RIPE-NCC/ripe-atlas-cousteau) | Official python wrapper around RIPE Atlas API
*   dev-python/[ripe-atlas-sagan](https://github.com/RIPE-NCC/ripe-atlas-sagan) | A parsing library for RIPE Atlas measurement results
*   dev-python/[rstr](https://github.com/leapfrogonline/rstr) | Generate random strings in Python
*   dev-python/[ruff](https://github.com/astral-sh/ruff) | Pytest module for ruff
*   dev-python/[sanic](https://github.com/sanic-org/sanic) | A web server and web framework that's written to go fast
*   dev-python/[sanic-ext](https://github.com/sanic-org/sanic-ext) | Extend Sanic installation with some core functionality
*   dev-python/[sanic-routing](https://github.com/sanic-org/sanic-routing) | Core routing component for Sanic
*   dev-python/[sanic-testing](https://github.com/sanic-org/sanic-testing) | Core testing clients for Sanic
*   dev-python/[schema](https://github.com/keleshev/schema) | Simple data validation library
*   dev-python/[scikit-learn](https://github.com/scikit-learn/scikit-learn) | Machine learning in Python
*   dev-python/[sdjson](https://github.com/domdfcoding/singledispatch-json) | Custom JSON Encoder for Python
*   dev-python/[selinux](https://github.com/pycontribs/selinux) | Pure-python selinux shim module for use in virtualenvs
*   dev-python/[sentinels](https://github.com/vmalloc/sentinels) | Various objects to denote special meanings in python
*   dev-python/[sentry-sdk](https://github.com/getsentry/sentry-python) | The official Python SDK for Sentry.io
*   dev-python/[shippinglabel](https://github.com/domdfcoding/shippinglabel) | Utilities for handling packages
*   dev-python/[shippinglabel-conda](https://github.com/domdfcoding/shippinglabel-conda) | Shippinglabel extension with utilities conda packages
*   dev-python/[shippinglabel-pypi](https://github.com/domdfcoding/shippinglabel-pypi) | Shippinglabel extension for interacting with PyPI
*   dev-python/[smart-open](https://github.com/piskvorky/smart_open) | Utils for streaming large files
*   dev-python/[sniffio](https://github.com/python-trio/sniffio) | Sniff out which async library your code is running under
*   dev-python/[snowplow-tracker](https://github.com/snowplow/snowplow-python-tracker) | Snowplow event tracker for Python
*   dev-python/[social-auth-core](https://github.com/python-social-auth/social-core) | Python Social Auth - Core
*   dev-python/[social-auth-app-django](https://github.com/python-social-auth/social-app-django) | Python Social Auth - Application - Django
*   dev-python/[sorl-thumbnail](https://github.com/jazzband/sorl-thumbnail) | Thumbnails for Django
*   dev-python/[southwark](https://github.com/repo-helper/southwark) | Extensions to the Dulwich Git library
*   dev-python/[spdx-tools](https://github.com/spdx/tools-python) | Python library to parse, validate and create SPDX documents
*   dev-python/[sphinx-autobuild](https://github.com/sphinx-doc/sphinx-autobuild) | Autorebuild documentation on change
*   dev-python/[sphinx-mdinclude](https://github.com/omnilib/sphinx-mdinclude) | Markdown extension for Sphinx
*   dev-python/[sphinxcontrib-httpdomain](https://github.com/sphinx-contrib/httpdomain) | Documenting RESTful HTTP APIs
*   dev-python/[sphinxcontrib-openapi](https://github.com/sphinx-contrib/openapi) | Sphinx extension to generate APIs docs from OpenAPI
*   dev-python/[sqlmodel](https://github.com/fastapi/sqlmodel) | SQL databases in Python
*   dev-python/[sse-starlette](https://github.com/sysid/sse-starlette) | SSE plugin for Starlette
*   dev-python/[ssh2-python](https://github.com/ParallelSSH/ssh2-python) | Super fast SSH2 protocol library, Python bindings for libssh2
*   dev-python/[standard-mailcap](https://github.com/youknowone/python-deadlib) | Standard library mailcap redistribution
*   dev-python/[stone](https://github.com/dropbox/stone) | The Official Api Spec Language for Dropbox
*   dev-python/[strawberry-graphql](https://github.com/strawberry-graphql/strawberry) | A library for creating GraphQL APIs
*   dev-python/[strawberry-graphql-django](https://github.com/strawberry-graphql/strawberry-django) | Strawberry GraphQL Django extension
*   dev-python/[syrupy](https://github.com/syrupy-project/syrupy) | Pytest Snapshot Test Utility
*   dev-python/[tablib](https://github.com/jazzband/tablib) | Format-agnostic tabular dataset library
*   dev-python/[testinfra](https://github.com/pytest-dev/pytest-testinfra) | Testinfra test your infrastructures
*   dev-python/[text-unidecode](https://github.com/kmike/text-unidecode) | The most basic Text::Unidecode port
*   dev-python/[thingy](https://github.com/Refty/thingy) | Dictionary as an object, that can have different views
*   dev-python/[timecop](https://github.com/bluekelp/pytimecop) | A port of TimeCop Ruby Gem for Python
*   dev-python/[toml](https://github.com/uiri/toml) | Python Library for TOML
*   dev-python/[tracerite](https://github.com/sanic-org/tracerite) | Human-readable HTML tracebacks for Python exceptions
*   dev-python/[tree-format](https://github.com/jml/tree-format) | Python library for printing trees on the console
*   dev-python/[txmongo](https://github.com/twisted/txmongo) | Asynchronous Python driver for MongoDB
*   dev-python/[types-awscrt](https://github.com/youtype/types-awscrt) | Type annotations and code completion for awscrt
*   dev-python/[types-s3transfer](https://github.com/youtype/types-s3transfer) | Type annotations and code completion for s3transfer
*   dev-python/[ua-parser](https://github.com/ua-parser/uap-python) | A python implementation of the UA Parser
*   dev-python/[ujson](https://github.com/esnme/ultrajson) | Ultra fast JSON encoder and decoder for Python
*   dev-python/[ukpostcodeparser](https://github.com/hamstah/ukpostcodeparser) | UK postcode parser library
*   dev-python/[umalqurra](https://github.com/tytkal/python-hijiri-ummalqura) | Date Api that support Hijri Umalqurra calendar
*   dev-python/[umongo](https://github.com/Scille/umongo) | Sync/async MongoDB ODM
*   dev-python/[unicrypto](https://github.com/skelsec/unicrypto) | Unified interface for cryptographic libraries
*   dev-python/[unittest-xml-reporting](https://github.com/xmlrunner/unittest-xml-reporting) | unittest-based test runner with Ant/JUnit like XML reporting
*   dev-python/[update-checker](https://github.com/bboe/update_checker) | A python module that will check for package updates
*   dev-python/[user-agents](https://github.com/selwin/python-user-agents) | A library to identify devices by parsing user agent strings
*   dev-python/[uuid-utils](https://github.com/aminalaee/uuid-utils) | Python bindings to Rust UUID
*   dev-python/[validate-email](https://github.com/syrusakbary/validate_email) | Python email validation library
*   dev-python/[validators](https://github.com/kvesteri/validators) | Python data validation library
*   dev-python/[valkey](https://github.com/valkey-io/valkey-py) | The Python interface to the Valkey key-value store
*   dev-python/[vcd-api-schemas-type](https://github.com/vmware/vcd-api-schemas) | VMware vCloud Director Python API Schemas Type
*   dev-python/[versionfinder](https://github.com/jantman/versionfinder) | Find version of python package, installed via pip, setuptools, git
*   dev-python/[vsphere-guest-run](https://github.com/vmware/vsphere-guest-run) | Python library for guest operations
*   dev-python/[w3lib](https://github.com/scrapy/w3lib) | Library of web-related functions
*   dev-python/[winacl](https://github.com/skelsec/winacl) | ACL/ACE/Security Descriptor manipulation library
*   dev-python/[whey](https://github.com/repo-helper/whey) | A simple Python wheel builder for simple projects
*   dev-python/[whey-conda](https://github.com/repo-helper/whey-conda) | Whey extension for creating Conda packages
*   dev-python/[whey-pth](https://github.com/repo-helper/whey-pth) | Extension to whey to support .pth files
*   dev-python/[zstd](https://github.com/sergey-dryabzhinsky/python-zstd) | Simple python bindings to Yann Collet ZSTD compression library
*   dev-util/[abnfgen](https://www.quut.com/abnfgen/) | ABNF-grammar based test case generator
*   dev-util/[actionlint](https://github.com/rhysd/actionlint) | Static checker for GitHub Actions workflow files
*   dev-util/[ansible-molecule](https://github.com/ansible/molecule) | Automated testing for Ansible roles
*   dev-util/[asio_wrapper](https://github.com/compwizk/asio_wrapper) | ASIO standalone CMake installer
*   dev-util/[aws-config-rdk](https://github.com/awslabs/aws-config-rdk) | AWS Config Rules Development Kit
*   dev-util/[aws-config-rdklib](https://github.com/awslabs/aws-config-rdklib) | Rule Development Kit Library for AWS Config
*   dev-util/[bats-assert](https://github.com/bats-core/bats-assert) | Common assertions for Bats
*   dev-util/[bats-detik](https://github.com/bats-core/bats-detik) | A library to ease e2e tests of applications in K8s environments
*   dev-util/[bats-file](https://github.com/bats-core/bats-file) | Common filesystem assertions for Bats
*   dev-util/[bats-support](https://github.com/bats-core/bats-support) | Supporting library for Bats test helpers
*   dev-util/[bcunit](https://gitlab.linphone.org/BC/public/bcunit) | BC Unit Test Framework
*   dev-util/[beekeeper-studio-bin](https://www.beekeeperstudio.io) | SQL client for MySQL, Postgres, SQLite, SQL Server, and more
*   dev-util/[binaryen](https://github.com/WebAssembly/binaryen) | Optimizer and compiler/toolchain library for WebAssembly
*   dev-util/[cfn-guard](https://github.com/aws-cloudformation/cloudformation-guard) | AWS CloudFormation Guard
*   dev-util/[cfn-template-flip](https://github.com/awslabs/aws-cfn-template-flip) | AWS CloudFormation Template Flip
*   dev-util/[cfripper](https://github.com/Skyscanner/cfripper) | Analysing CloudFormation templates for security compliance
*   dev-util/[checkov](https://github.com/bridgecrewio/checkov) | Static code analysis tool for infrastructure-as-code
*   dev-util/[cli](https://www.codesynthesis.com/projects/cli/) | Command Line Interface compiler for C++
*   dev-util/[cloud-utils](https://github.com/canonical/cloud-utils) | Utilities for interacting with a cloud
*   dev-util/[cloudsplaining](https://github.com/salesforce/cloudsplaining) | AWS IAM Security Assessment tool
*   dev-util/[codex](https://github.com/openai/codex) | Lightweight coding agent that runs in your terminal
*   dev-util/[config-file-validator](https://github.com/Boeing/config-file-validator) | Cross Platform tool to validate configuration files
*   dev-util/[crudini](https://github.com/pixelb/crudini) | A utility for manipulating ini files
*   dev-util/[css-html-js-minify](https://github.com/juancarlospaco/css-html-js-minify) | StandAlone Async cross-platform Minifier for the Web
*   dev-util/[cupt](https://github.com/jackyf/cupt) | Package manager for Debian
*   dev-util/[dbt-core](https://github.com/dbt-labs/dbt-core) | With dbt, build analytics the way engineers build applications
*   dev-util/[dbt-extractor](https://github.com/dbt-labs/dbt-extractor) | Analyze and extract information from Jinja used in dbt projects
*   dev-util/[desed](https://github.com/SoptikHa2/desed) | Debugger for Sed
*   dev-util/[detect-secrets](https://github.com/Yelp/detect-secrets) | An enterprise friendly way of detecting and preventing secrets
*   dev-util/[diff-cover](https://github.com/Bachmann1234/diff-cover) | Find diff lines that do not have test coverage
*   dev-util/[dropwatch](https://github.com/nhorman/dropwatch) | Monitor for dropped network packets
*   dev-util/[dtm](https://github.com/dtm-labs/dtm) | Distributed transaction framework
*   dev-util/[duplicate-code-detection-tool](https://github.com/platisd/duplicate-code-detection-tool) | A tool to detect similarities between files within a repository
*   dev-util/[gibberish-detector](https://github.com/domanchi/gibberish-detector) | Train a model, and detect gibberish strings with it
*   dev-util/[gh](https://github.com/cli/cli) | The GitHub CLI
*   dev-util/[gitlab-runner](https://gitlab.com/gitlab-org/gitlab-runner) | GitLab Runner
*   dev-util/[hadolint](https://github.com/hadolint/hadolint) | Dockerfile linter, validate inline bash
*   dev-util/[hadolint-bin](https://github.com/hadolint/hadolint) | Dockerfile linter, validate inline bash
*   dev-util/[hotspot](https://github.com/KDAB/hotspot) | Linux perf GUI for performance analysis
*   dev-util/[insomnia-bin](https://insomnia.rest) | HTTP and GraphQL client for developers
*   dev-util/[jwt_tool](https://github.com/ticarpi/jwt_tool) | A toolkit for testing, tweaking and cracking JSON Web Tokens
*   dev-util/[lazygit](https://github.com/jesseduffield/lazygit) | Simple terminal UI for git commands
*   dev-util/[mmdbconvert](https://github.com/maxmind/mmdbconvert) | A command-line tool to merge multiple MaxMind MMDB databases
*   dev-util/[mmdbctl](https://github.com/ipinfo/mmdbctl) | An MMDB file management CLI
*   dev-util/[mmdbinspect](https://github.com/maxmind/mmdbinspect) | Look up records for one or more IPs/networks in one or more .mmdb databases
*   dev-util/[mmdbverify](https://github.com/maxmind/mmdbverify) | Verifier for the MaxMind DB format
*   dev-util/[ovftool](https://developer.broadcom.com/tools/open-virtualization-format-ovf-tool/latest) | VMware Open Virtualization Format tool
*   dev-util/[policy-sentry](https://github.com/salesforce/policy_sentry) | AWS IAM Least Privilege Policy Generator
*   dev-util/[postman](https://www.postman.com) | Build, test, and document your APIs faster
*   dev-util/[revdiff](https://github.com/umputun/revdiff) | TUI for reviewing diffs, files, and documents with inline annotations
*   dev-util/[rpmlint](https://github.com/rpm-software-management/rpmlint) | Tool for checking common errors in RPM packages
*   dev-util/[semgrep](https://github.com/semgrep/semgrep) | Code scanning at ludicrous speed
*   dev-util/[shfmt](https://github.com/mvdan/sh) | A shell parser, formatter, and interpreter with bash support
*   dev-util/[sqlfluff](https://github.com/sqlfluff/sqlfluff) | A SQL linter and auto-formatter
*   dev-util/[swapusage](https://codeberg.org/hhoffstaette/swapusage) | Amount of swapped memory for running processes
*   dev-util/[taskcat](https://github.com/aws-ia/taskcat) | An OpenSource Cloudformation Deployment Framework
*   dev-util/[tflint](https://github.com/terraform-linters/tflint) | A Pluggable Terraform Linter
*   dev-util/[tflint-ruleset-dave-says](https://github.com/skwashd/tflint-ruleset-dave-says) | TFLint plugin to make sure you follow the rules
*   dev-util/[tflint-ruleset-elements-of-style](https://github.com/tfctl/tflint-ruleset-elements-of-style) | TFLint Ruleset: Elements of Style
*   dev-util/[tflint-ruleset-myklst](https://github.com/myklst/tflint-ruleset-myklst) | TFLint Ruleset for ST Terraform Standrds
*   dev-util/[tflint-ruleset-terraform](https://github.com/terraform-linters/tflint-ruleset-terraform) | TFLint Ruleset for Terraform Language
*   dev-util/[tflint-ruleset-terraform-style](https://github.com/Heldroe/tflint-ruleset-terraform-style) | TFLint Ruleset for Terraform coding style
*   dev-util/[tflint-ruleset-sort](https://github.com/thespags/tflint-ruleset-sort) | TFLint Ruleset Sort
*   dev-util/[tickgit](https://github.com/augmentable-dev/tickgit) | Manage your repository's TODOs as config in your codebase
*   dev-util/[wasmtime](https://github.com/bytecodealliance/wasmtime) | A lightweight WebAssembly runtime
*   dev-util/[xxd](https://github.com/vim/vim) | Hexdump utility from vim
*   dev-vcs/[blackbox](https://github.com/StackExchange/blackbox) | Safely store secrets in Git/Mercurial/Subversion
*   dev-vcs/[commitizen](https://github.com/commitizen-tools/commitizen) | Python commitizen client tool
*   dev-vcs/[gitaly](https://gitlab.com/gitlab-org/gitaly) | Git RPC service for handling GitLab git calls
*   dev-vcs/[gitlint](https://github.com/jorisroovers/gitlint) | Git commit message linter
*   dev-vcs/[mercurial-extension_utils](https://foss.heptapod.net/mercurial/mercurial-extension_utils) | Mercurial Extension Utils
*   dev-vcs/[mercurial_keyring](https://foss.heptapod.net/mercurial/mercurial_keyring) | Mercurial Keyring Extension
*   dev-vcs/[pre-commit](https://github.com/pre-commit/pre-commit) | A framework for multi-language pre-commit hooks
*   gui-apps/[waywallen](https://github.com/waywallen/waywallen) | Dynamic wallpaper manager for Linux
*   gui-libs/[waywallen-display](https://github.com/waywallen/waywallen-display) | Desktop integration for waywallen
*   kde-misc/[KDE-Rounded-Corners](https://github.com/matinlotfali/KDE-Rounded-Corners) | Rounds the corners of your windows in KDE Plasma 5 and 6
*   kde-misc/[SensWidget](https://github.com/Brov3r/SensWidget) | Compact system sensors monitor for the panel
*   kde-misc/[advanced-weather-widget](https://github.com/pnedyalkov91/advanced-weather-widget) | Advanced Weather Widget for KDE Plasma 6
*   kde-misc/[appfolder](https://github.com/IsseyShiitake/App-Folder) | App folder widgets for KDE Plasma panels
*   kde-misc/[applet-latte-separator](https://github.com/doncsugar/applet-latte-separator) | Plasma applet that acts as a separator between applets
*   kde-misc/[applet-window-buttons6](https://github.com/moodyhunter/applet-window-buttons6) | Plasma 6 applet in order to show window buttons in your panels
*   kde-misc/[applet-window-title6](https://github.com/moodyhunter/applet-window-title6) | Plasma 6 applet shows window title and icon in your panels
*   kde-misc/[chatai](https://github.com/DenysMb/ChatAI-Plasmoid) | Chatbots as Plasmoid for KDE Plasma
*   kde-misc/[cpu-power-monitor](https://github.com/kphanipavan/cpu-power-monitor) | KDE Plasma widget to monitor the CPU power consumption
*   kde-misc/[Burn-My-Windows](https://github.com/Schneegans/Burn-My-Windows) | Disintegrate your windows with style
*   kde-misc/[darkly](https://github.com/Bali10050/Darkly) | A modern style for qt applications
*   kde-misc/[inputactions-ctl](https://github.com/InputActions/ctl) | The control tool for InputActions
*   kde-misc/[inputactions-kwin](https://github.com/InputActions/kwin) | Mouse and touchpad gestures for Plasma 6 Wayland
*   kde-misc/[qCheckGMail](https://github.com/butonche/qCheckGMail) | qCheckGmail is a Qt/C++ multiple gmail account checker
*   kde-misc/[kde-translator-widget](https://github.com/y4my4my4m/kde-translator-widget) | KDE Translator Widget
*   kde-misc/[lightly](https://github.com/Luwx/Lightly) | KDE theme style with aim to be visually modern and minimalistic
*   kde-misc/[lightly](https://github.com/xuzhao9/Lightly) | KDE theme style with aim to be visually modern and minimalistic
*   kde-misc/[lyrics-on-panel](https://github.com/KangweiZhu/lyrics-on-panel) | Lyrics for currently playing song in Plasma 6
*   kde-misc/[kde-gitpulse](https://github.com/Muddyblack/kde-gitpulse) | Plasma 6 System Tray widget for GitHub
*   kde-misc/[kde-mymemory-translator](https://github.com/zayronxio/Kde.mymemory.translator) | Plasmoid for translation using the mymemory translated api
*   kde-misc/[keep-above-outline](https://github.com/Powermayer/keep-above-outline) | Colored outline around any window that has the Keep Above property
*   kde-misc/[kvitals](https://github.com/yassine20011/kvitals) | Plasma 6 panel widget displays live system vitals
*   kde-misc/[kwin-effects-ba-click-fx](https://github.com/floating142/kwin-effects-ba-click-fx) | Blue Archive Unity click effect and cursor trail for KDE Plasma
*   kde-misc/[kwin-sliding-notifications](https://github.com/RussH/kwin-sliding-notifications) | Plasma 6 Sliding animation for notification windows
*   kde-misc/[kwin-snow](https://github.com/joepadmiraal/kwin-snow) | KDE snow effect
*   kde-misc/[paneltransparencybutton](https://github.com/TheEssem/paneltransparencybutton) | Enable/disable transparency for specific plasma panels
*   kde-misc/[plasma-6-power-usage-widget](https://github.com/magillos/Plasma-6-power-usage-widget) | Plasma 6 compatibile widget showing power usage
*   kde-misc/[plasma-applet-ambientnoise](https://github.com/m-pilia/plasma-applet-ambientnoise) | Plasma widget for play ambient noise
*   kde-misc/[plasma-applet-eventcalendar](https://github.com/ALikesToCode/plasma-applet-eventcalendar) | Plasmoid for a calendar and agenda with weather
*   kde-misc/[plasma-applet-grammarly](https://github.com/kevinbburns/com.kevinbburns.grammarly) | KDE Plasma6 Panel Widget for a Webview to Grammarly Editor
*   kde-misc/[plasma-panel-spacer-extended](https://github.com/luisbocanegra/plasma-panel-spacer-extended) | Spacer with Mouse gestures for the KDE Plasma Panel
*   kde-misc/[plasma-pass](https://www.dvratil.cz/2018/05/plasma-pass/) | Plasma applet to access password from pass
*   kde-misc/[plasma5-wallpapers-dynamic](https://github.com/zzag/plasma5-wallpapers-dynamic) | Dynamic wallpaper plugin for KDE Plasma
*   kde-misc/[plasmoid-wunderground](https://github.com/k-donn/plasmoid-wunderground) | Plasma 5/6 widget for showing data from Wunderground PWS
*   kde-misc/[plasmusic-toolbar](https://github.com/ccatterina/plasmusic-toolbar) | Currently playing song and playback controls in Plasma 6
*   kde-misc/[pminhibition](https://github.com/popov895/pminhibition) | Plasma applet shows information about power management inhibition
*   kde-misc/[radioglobe](https://github.com/rcspam/radioglobe) | Explore live radio stations on a rotatable globe
*   kde-misc/[translator](https://github.com/rcspam/org.kde.plasma.translator) | Translator - KDE Plasma 6 Widget
*   kde-misc/[windtrail](https://github.com/wesleyyach/windtrail) | A smooth, customizable animated mouse cursor trail effect
*   media-gfx/[butteraugli](https://github.com/google/butteraugli) | A tool for measuring perceived differences between images
*   media-gfx/[colorpick](https://github.com/qtilities/colorpick) | Color picker and contrast checker
*   media-gfx/[depix](https://github.com/beurtschipper/Depix) | A tool for recovering passwords from pixelized screenshots
*   media-gfx/[dssim](https://github.com/kornelski/dssim) | Image similarity comparison simulating human perception
*   media-gfx/[guetzli](https://github.com/google/guetzli) | Perceptual JPEG encoder
*   media-gfx/[lsix](https://github.com/hackerb9/lsix) | Image viewer for terminal that use sixel graphics
*   media-gfx/[qview](https://interversehq.com/qview/) | Practical and minimal image viewer
*   media-gfx/[open-wallpaper-engine](https://github.com/waywallen/open-wallpaper-engine) | Open source implementation of Wallpaper Engine for Linux
*   media-gfx/[pineapple-pictures](https://github.com/BLumia/pineapple-pictures) | A homebrew lightweight image viewer
*   media-gfx/[pingo-bin](https://css-ig.net/pingo) | Fast web image optimizer
*   media-gfx/[screencloud](https://screencloud.net) | Screenshot capturing and sharing tool over various services
*   media-libs/[bcmatroska2](https://gitlab.linphone.org/BC/public/bcmatroska2) | Matroska media container support
*   media-libs/[bv16-floatingpoint](https://gitlab.linphone.org/BC/public/external/bv16-floatingpoint) | BroadVoice 16 kbs codec
*   media-libs/[libqpsd](https://github.com/roniemartinez/libqpsd) | PSD & PSB Plugin for Qt/C++
*   media-libs/[jbigkit](https://www.cl.cam.ac.uk/~mgk25/jbigkit/) | data compression algorithm for bi-level high-resolution images
*   media-libs/[mediastreamer2](https://gitlab.linphone.org/BC/public/mediastreamer2) | Mediastreaming library for telephony application
*   media-libs/[qt-heif](https://github.com/jakar/qt-heif-image-plugin) | Qt plugin for HEIF images
*   media-libs/[shine](https://github.com/toots/shine) | Fixed-point mp3 encoding library
*   media-libs/[QtApng](https://github.com/jurplel/QtApng) | An apng image plugin for Qt to support animated PNGs
*   media-plugins/[mpv-mpris](https://github.com/hoyon/mpv-mpris) | MPRIS plugin for mpv
*   media-sound/[cider](https://cider.sh) | A new cross-platform Apple Music experience based on Electron
*   media-sound/[cozy](https://github.com/geigi/cozy) | Modern audiobook player
*   media-sound/[finetune](https://flavio.tordini.org/finetune) | Automatic music tagger
*   media-sound/[mpz](https://mpz-player.org) | Music player for big local collections
*   media-sound/[musique](https://github.com/flaviotordini/musique) | A finely crafted music player
*   media-sound/[noisetorch](https://github.com/noisetorch/NoiseTorch) | Real-time microphone noise suppression on Linux
*   media-sound/[plexamp](https://plexamp.com) | Music focused client for Plex
*   media-sound/[sayonara](https://sayonara-player.com) | Small, clear and fast Qt-based audio player
*   media-sound/[spotifast](https://github.com/crmne/spotifast) | Native Spotify client
*   media-sound/[spotifyd](https://github.com/Spotifyd/spotifyd) | A spotify daemon
*   media-sound/[spotify-qt](https://github.com/kraxarn/spotify-qt) | Lightweight Spotify client using Qt
*   media-sound/[spotify-soloist](https://developer.spotify.com/documentation/soloist) | Headless Spotify Connect receiver and command-line client
*   media-radio/[krudio](https://github.com/alexyalinc/krudio) | Radio tray for linux on QT
*   media-radio/[liquidsoap](https://github.com/savonet/liquidsoap) | A swiss-army knife for multimedia streaming, used for netradios
*   media-video/[kooha](https://github.com/SeaDve/Kooha) | GTK4 screen recorder for Wayland
*   media-video/[mediamtx](https://github.com/bluenviron/mediamtx) | SRT / WebRTC / RTSP / RTMP / LL-HLS / MPEG-TS / RTP media server
*   net-analyzer/[dnsdiag](https://github.com/farrokhi/dnsdiag) | DNS Measurement, Troubleshooting and Security Auditing Toolset
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/goaccess.svg?header=)](https://repology.org/project/goaccess/versions) net-analyzer/[goaccess](https://goaccess.io) | A real-time web log analyzer and interactive viewer in a terminal
*   net-analyzer/[gping](https://github.com/orf/gping) | Ping, but with a graph
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/nuttcp.svg?header=)](https://repology.org/project/nuttcp/versions) net-analyzer/[nuttcp](https://www.nuttcp.net) | Network performance measurement tool
*   net-analyzer/[ooklaserver](https://www.ookla.com) | Server software for testing internet bandwidth using speedtest.net
*   net-analyzer/[passivedns](https://github.com/gamelinux/passivedns) | Network sniffer that logs all DNS server replies
*   net-analyzer/[cymruwhois](https://github.com/JustinAzoff/python-cymruwhois) | Python client for the whois.cymru.com service
*   net-analyzer/[ripe-atlas-probe](https://github.com/RIPE-NCC/ripe-atlas-software-probe) | RIPE Atlas Software Probe
*   net-analyzer/[smtpping](https://github.com/halon/smtpping) | Simple, portable tool for measuring SMTP server delay
*   net-analyzer/[sx](https://github.com/v-byte-cpu/sx) | Fast, modern, easy-to-use network scanner
*   net-analyzer/[wtraf-bin](https://sourceforge.net/projects/wtraf/) | SNMP traffic monitor in realtime
*   net-dns/[ddns-route53](https://github.com/crazy-max/ddns-route53) | Dynamic DNS for Amazon Route 53 on a time-based schedule
*   net-dialup/[tio](https://github.com/tio/tio) | A simple serial device I/O tool
*   net-dns/[flares](https://github.com/lfaoro/flares) | CloudFlare DNS backup tool
*   net-dns/[inadyn-mt](https://sourceforge.net/projects/inadyn-mt/) | A simple dynamic DNS client
*   net-dns/[massdns](https://github.com/blechschmidt/massdns) | A high-performance DNS stub resolver
*   net-dns/[nsping](https://github.com/vovcat/nsping) | Measure reachability and latency of DNS nameservers
*   net-firewall/[ipt-ratelimit](https://github.com/aabc/ipt-ratelimit) | Ratelimit iptables module
*   net-firewall/[xt_dns](https://github.com/oskar456/xt_dns) | Netfilter extension to match various DNS atributes
*   net-firewall/[xt_anat](https://forum.nag.ru/index.php?/topic/195398-anat-advanced-asymmetric-cg-nat-xt_anat-module-yadra-dlya-linux) | Assimetric NAT module for Linux xtables
*   net-firewall/[xt_nat](https://github.com/gonarh/xt_NAT_with_netflow_v9) | Full Cone NAT module for Linux iptables
*   net-ftp/[weex](https://sourceforge.net/projects/weex/) | A non-interactive FTP client for updating web pages
*   net-im/[communi-desktop](https://github.com/communi/communi-desktop) | A cross-platform IRC framework written with Qt
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/slack.svg?header=)](https://repology.org/project/slack/versions) net-im/[slack](https://slack.com) | Team collaboration tool
*   net-im/[teams-for-linux](https://github.com/IsmaelMartinez/teams-for-linux) | Unofficial Microsoft Teams for Linux client
*   net-im/[viber](https://www.viber.com/en/) | Free text and calls
*   net-im/[zapfast](https://github.com/crmne/zapfast) | Native WhatsApp client
*   net-libs/[bctoolbox](https://gitlab.linphone.org/BC/public/bctoolbox) | Utilities library used by Belledonne Communications softwares
*   net-libs/[bzrtp](https://gitlab.linphone.org/BC/public/bzrtp) | Media Path Key Agreement for Unicast Secure RTP
*   net-libs/[ortp](https://gitlab.linphone.org/BC/public/ortp) | Open Real-time Transport Protocol (RTP, RFC3550) stack
*   net-mail/[mailcheck](https://mailcheck.sourceforge.net) | Check multiple mailboxes/maildirs for mail from the command line
*   net-misc/[AdGuardHome-bin](https://github.com/AdguardTeam/AdGuardHome) | Network-wide ads & trackers blocking DNS server
*   net-misc/[amazon-workspaces-bin](https://clients.amazonworkspaces.com) | Amazon Workspace Client
*   net-misc/[awscurl](https://github.com/okigan/awscurl) | Make signed requests to AWS API
*   net-misc/[bngblaster](https://github.com/rtbrick/bngblaster) | A tool to simulate thousands of PPPoE or IPoE subscribers
*   net-misc/[comcast](https://github.com/tylertreat/Comcast) | Network problems simulator
*   net-misc/[curlie](https://github.com/rs/curlie) | The power of curl, the ease of use of httpie
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/dhcdrop.svg?header=)](https://repology.org/project/dhcdrop/versions) net-misc/[dhcdrop](http://www.netpatch.ru/devel/dhcdrop/) | Effectively suppresses illegal DHCP servers on the LAN
*   net-misc/[dns-flood](https://github.com/hawell/dns-flood) | Use raw sockets to generate DNS flood attack
*   net-misc/[droplet-agent](https://github.com/digitalocean/droplet-agent) | DigitalOcean Droplet Agent
*   net-misc/[ec2-instance-connect](https://github.com/aws/aws-ec2-instance-connect-config) | AWS EC2 Instance Connect Configuration
*   net-misc/[ec2-instance-connect-cli](https://github.com/aws/aws-ec2-instance-connect-cli) | Python client for accessing EC2 instances via EC2 Instance Connect
*   [![Gentoo Bug](https://img.shields.io/badge/Bug-536148-red.svg)](https://bugs.gentoo.org/show_bug.cgi?id=536148) net-misc/[fiche](https://github.com/solusipse/fiche) | Command line pastebin server
*   net-misc/[gsutil](https://github.com/GoogleCloudPlatform/gsutil) | A command line tool for interacting with cloud storage services
*   net-misc/[inverting-proxy](https://github.com/google/inverting-proxy) | Reverse proxy that inverts the direction of traffic
*   net-misc/[ipinfo](https://github.com/ipinfo/cli) | Look up IP details in bulk or one-by-one
*   net-misc/[kafkactl](https://github.com/deviceinsight/kafkactl) | A command-line interface for interaction with Apache Kafka
*   net-misc/[kcat](https://github.com/edenhill/kcat) | Generic command line non-JVM Apache Kafka producer and consumer
*   net-misc/[kcl](https://github.com/twmb/kcl) | Your one stop shop to do anything with Kafka
*   net-misc/[lychee](https://github.com/lycheeverse/lychee) | Fast, async, stream-based link checker
*   net-misc/[mpssh](https://github.com/ndenev/mpssh) | Mass parallel ssh
*   net-misc/[ngrok-bin](https://ngrok.com/) | Secure introspected tunnels to localhost
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/pingu-routng-daemon.svg?header=)](https://repology.org/project/pingu-routng-daemon/versions) net-misc/[pingu](https://github.com/ncopa/pingu) | Policy routing daemon with failover and load-balancing
*   net-misc/[qfreerdp](https://github.com/zrax/qfreerdp) | Qt launcher GUI for XFreeRDP
*   net-misc/[qia](https://stg.codes) | Authorization tool for Stargazer Billing System written in Qt
*   net-misc/[msd](https://github.com/rozhuk-im/msd) | Program for IP TV streaming on the network via HTTP
*   net-misc/[ntriprelay](https://github.com/madf/ntriprelay) | NTRIP Relay
*   net-misc/[ntripserver](https://github.com/nunojpg/ntripserver) | Ntrip Version 2.0 Command Line Server
*   net-misc/[opendrop](https://github.com/seemoo-lab/opendrop) | an Open Source AirDrop Implementation
*   net-misc/[openvpn-update-resolv-conf](https://github.com/alfredopalhares/openvpn-update-resolv-conf) | Updates DNS settings are pushed by the OpenVPN server
*   net-misc/[postgrest](https://github.com/PostgREST/postgrest) | REST API for any Postgres database
*   net-misc/[redir](https://github.com/troglobit/redir) | TCP port redirector
*   net-misc/[rstatd](https://rstatd.sourceforge.net/) | Client-server linux performance statistics
*   net-misc/[s5cmd](https://github.com/peak/s5cmd) | Parallel S3 and local filesystem execution tool
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/samplicator.svg?header=)](https://repology.org/project/samplicator/versions) net-misc/[samplicator](https://github.com/sleinen/samplicator) | UDP packets forwarder and duplicator
*   net-misc/[slowhttptest](https://github.com/shekyan/slowhttptest) | Application Layer DoS attack simulator
*   net-misc/[sping](https://github.com/benjojo/sping) | Split ping, shows direction the loss or latency is on
*   net-misc/[spoofer](https://www.caida.org/projects/spoofer/) | A tool to assess of deployment of source address validation
*   net-misc/[ssmd](https://stg.codes/projects/ssmd) | SNMP Switch Management Daemon
*   net-misc/[stargazer](https://stg.net.ua) | Billing system for small home and office networks
*   net-misc/[topola](https://topola.unity.net) | Customer accounting system, services and statistics collection management
*   net-misc/[uredir](https://github.com/troglobit/uredir) | UDP port redirector
*   net-misc/[virtualhere-usb](https://virtualhere.com) | Share USB devices over the network
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/x11-ssh-askpass.svg?header=)](https://repology.org/project/x11-ssh-askpass/versions) net-misc/[x11-ssh-askpass](https://github.com/sigmavirus24/x11-ssh-askpass) | X11-based passphrase dialog for use with OpenSSH
*   net-misc/[xh](https://github.com/ducaale/xh) | Friendly and fast tool for sending HTTP requests
*   net-misc/[wuzz](https://github.com/asciimoo/wuzz) | Interactive cli tool for HTTP inspection
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/automatic.svg?header=)](https://repology.org/project/automatic/versions) net-p2p/[automatic](https://github.com/1100101/Automatic) | RSS downloader for Tranmission
*   net-p2p/[tremotesf](https://github.com/equeim/tremotesf2) | A remote GUI for transmission
*   [![Gentoo Bug](https://img.shields.io/badge/Bug-214969-red.svg)](https://bugs.gentoo.org/show_bug.cgi?id=214969) net-p2p/[opentracker](https://github.com/flygoast/opentracker) | High-performance bittorrent tracker
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/resilio-sync.svg?header=)](https://repology.org/project/resilio-sync/versions) net-p2p/[resilio-sync](https://www.resilio.com) | Resilient, fast and scalable file synchronization tool
*   net-voip/[linphone-desktop](https://gitlab.linphone.org/BC/public/linphone-desktop) | A free VoIP and video softphone based on the SIP protocol
*   net-vpn/[awsvpnclient](https://aws.amazon.com/vpn/) | AWS VPN Client
*   net-vpn/[cloudflared](https://github.com/cloudflare/cloudflared) | Argo Tunnel client
*   net-vpn/[innernet](https://github.com/tonarino/innernet) | A private network system that uses WireGuard
*   net-vpn/[forticlient](https://www.fortinet.com/products/endpoint-security/forticlient) | Fortinet VPN client
*   net-vpn/[openiked](https://github.com/openiked/openiked-portable) | Internet Key Exchange version 2 (IKEv2) daemon
*   net-vpn/[openvpn-aws](https://openvpn.net) | Patched OpenVPN with SAML support for AWS Client VPN
*   [![Gentoo Bug](https://img.shields.io/badge/Bug-498844-red.svg)](https://bugs.gentoo.org/show_bug.cgi?id=498844) net-vpn/[softether](https://www.softether.org) | Multi-protocol VPN software
*   net-wireless/[librepods](https://github.com/kavishdevar/librepods) | AirPods libreated from Apple's ecosystem
*   sci-visualization/[visidata](https://github.com/saulpw/visidata) | Terminal spreadsheet multitool for discovering and arranging data
*   sys-apps/[aptly](https://github.com/aptly-dev/aptly) | A swiss army knife for Debian repository management
*   sys-apps/[choose](https://github.com/theryangeary/choose) | Fast alternative to cut and awk
*   sys-apps/[direnv](https://github.com/direnv/direnv) | Environment variable manager for shell
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/ethq.svg?header=)](https://repology.org/project/ethq/versions) sys-apps/[ethq](https://github.com/isc-projects/ethq) | Ethernet NIC Queue stats viewer
*   sys-apps/[evhz](https://git.sr.ht/~iank/evhz) | Mouse refresh rate under evdev
*   sys-apps/[jless](https://github.com/PaulJuliusMartinez/jless) | Command-line JSON viewer
*   sys-apps/[nocache](https://github.com/Feh/nocache) | Minimize caching effects for applications
*   sys-apps/[psi-notify](https://github.com/cdown/psi-notify) | Minimalistic PSI notifier using libnotify
*   sys-apps/[sampler](https://github.com/sqshq/sampler) | Visualization for any shell command
*   sys-apps/[sd](https://github.com/chmln/sd) | An intuitive find and replace tool
*   sys-apps/[swapspace](https://github.com/Tookmund/Swapspace) | A dynamic swap space manager
*   sys-auth/[fprintd](https://gitlab.freedesktop.org/libfprint/fprintd) | D-Bus service to access fingerprint readers
*   sys-auth/[libfprint-tod](https://gitlab.freedesktop.org/3v1n0/libfprint/-/tree/tod/) | libfprint for Touch OEM Drivers
*   sys-auth/[libfprint-tod-goodix](https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix) | Goodix driver module for libfprint-2 Touch OEM Driver
*   sys-fs/[adhocify](https://github.com/quitesimpleorg/adhocify) | Tool which monitors for inotify events and executes script
*   sys-fs/[duf](https://github.com/muesli/duf) | Disk Usage/Free Utility
*   sys-fs/[xfs_undelete](https://github.com/ianka/xfs_undelete) | An undelete tool for the XFS filesystem
*   sys-power/[freqtop](https://github.com/stolk/freqtop) | Monitor for the CPU Frequency Scaling under Linux
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/powerstat.svg?header=)](https://repology.org/project/powerstat/versions) sys-power/[powerstat](https://launchpad.net/ubuntu/+source/powerstat) | Laptop power measuring tool
*   sys-process/[falco-bin](https://falco.org) | Cloud-Native runtime security
*   sys-process/[nq](https://github.com/leahneukirchen/nq) | Unix command line queue utility
*   www-apps/[adminerevo](https://github.com/adminerevo/adminerevo) | Database management in a single PHP file
*   www-apps/[draw-io](https://github.com/jgraph/drawio) | Online diagramming web application
*   www-apps/[keeweb](https://github.com/keeweb/keeweb) | Cross-platform password manager compatible with KeePass
*   www-apps/[LookingGlass](https://github.com/ramnode/LookingGlass) | A Python-backed Looking Glass
*   www-apps/[lookingglass](https://github.com/hybula/lookingglass) | Modern, simple and fresh looking glass based on Bootstrap 5 and PHP 8
*   www-apps/[netbox](https://github.com/netbox-community/netbox) | IP address and data center infrastructure management tool
*   www-apps/[tinyfilemanager](https://github.com/prasathmani/tinyfilemanager) | Single-file PHP file manager
*   www-apps/[webui-aria2](https://github.com/ziahamza/webui-aria2) | The worlds best and hottest interface to interact with aria2
*   www-misc/[httraqt](https://httraqt.sourceforge.net) | Graphical user interface for HTTrack library, developed in C++ and based on Qt
*   www-plugins/[bypass-paywalls](https://gitflic.ru/project/magnolia1234/bypass-paywalls-chrome-clean) | Bypass Paywalls browser extension
*   www-plugins/[chrome-token-signing](https://github.com/open-eid/chrome-token-signing) | Native client and extension for signing with your eID on the web
*   www-plugins/[eusw](https://iit.com.ua) | IIT End User CA-1 browser extension
*   www-plugins/[vdhcoapp-bin](https://github.com/aclap-dev/vdhcoapp) | Companion application for Video DownloadHelper browser add-on
*   www-servers/[angie](https://github.com/webserver-llc/angie) | Efficient, powerful and scalable reverse proxy and web server
*   www-servers/[freeunit](https://github.com/freeunitorg/freeunit) | Dynamic web and application server
*   www-servers/[gitlab-workhorse](https://gitlab.com/gitlab-org/gitlab-workhorse) | GitLab reverse proxy
*   www-servers/[imgproxy](https://github.com/imgproxy/imgproxy) | Server for resizing and converting remote images
*   www-servers/[weblist](https://github.com/umputun/weblist) | A modern, elegant file browser for the web
*   x11-libs/[libvdpau-va-gl](https://github.com/i-rinat/libvdpau-va-gl) | VDPAU driver with OpenGL/VAAPI backend
*   [![Gentoo package](https://repology.org/badge/version-for-repo/gentoo/libinput-gestures.svg?header=)](https://repology.org/project/libinput-gestures/versions) x11-misc/[libinput-gestures](https://github.com/bulletmark/libinput-gestures) | Actions gestures on your touchpad using libinput
*   x11-misc/[logkeys](https://github.com/kernc/logkeys) | A Linux keylogger
*   x11-misc/[touchegg](https://github.com/JoseExposito/touchegg) | Linux multi-touch gesture recognizer
*   x11-terms/[cool-retro-term](https://github.com/Swordfish90/cool-retro-term) | A terminal emulator which mimics the old cathode display
*   x11-themes/[dashboard-icons](https://github.com/homarr-labs/dashboard-icons) | SVG icons for popular brands
*   x11-themes/[simple-icons](https://github.com/simple-icons/simple-icons) | SVG icons for popular brands
*   x11-themes/[Vimix-cursors](https://github.com/vinceliuice/Vimix-cursors) | Vimix-cursors for linux desktop
*   x11-themes/[WhiteSur-icon-theme](https://github.com/vinceliuice/WhiteSur-icon-theme) | comes in both light and dark variants

</details>
