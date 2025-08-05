# Onboarding Guide for Developers

Welcome to the team! This guide will help you get up and running quickly, covering access requests, tool installation, team intros, repos, docs, and more.

```
All commands in this guide require elevation. Run terminals as admin to prevent **UAC** from triggering and to skip errors in PowerShell.
```

## Content Table

- [First Steps](#first-steps)
- [Access and Permissions](#access-and-permissions)
- [Apps](#apps)
  - [Required Apps](#required-apps)
  - [Optional Apps](#optional-apps)
- [NuGet Feed Configuration](#nuget-feed-configuration)
- [Profiles](#profiles)
- [Windows Features](#windows-features)
- [WSL Apps and Profiles](#wsl-apps-and-profiles)
- [Teams & Repositories](#teams--repositories-tbd)
  - [Team Members](#team-members)
    - [Network](#network)
  - [Repositories](#repositories-tbd)
- [More Documents](#more-documents-tbd)
- [Where to Ask Questions](#where-to-ask-questions-tbd)

## First Steps
[top](#content-table)

Before continuing, complete the [Koronet Tools Guide](https://docs.google.com/document/d/1RbUfj6LjXM-mbm8528fKfISunQ3QbRP6pslal0d3fbg/edit?usp=sharing) to configure the basic services such as email, LastPass, and other company-wide tools.

## Access and Permissions
[top](#content-table)

Request permissions for the following apps and portals:

| Contact Person                  | Subject                                                      |
|---------------------------------|--------------------------------------------------------------|
| Leo Michielsen or Niels Dekkers | `Axerrio` subscription on `onaxerrio.onmicrosoft.com` domain |
| TBD                             | [Bitwarden](https://bitwarden.com) shared account            |

### Apps
[top](#content-table)

Install the necessary apps and packages to start working. Skip the ones you don't need.

```powershell
    powershell -ExecutionPolicy Bypass -File .\scripts\win.apps.ps1
```

#### Required Apps
- [.NET SDK 6](https://dotnet.microsoft.com/download/dotnet/6.0) - Cross-platform development framework for building modern applications.
- [.NET SDK 9](https://dotnet.microsoft.com/download/dotnet/9.0) - Latest .NET SDK with enhanced performance and new features.
- [Visual Studio Code](https://code.visualstudio.com/) - Lightweight code editor with rich development features.
- [Visual Studio Professional](https://visualstudio.microsoft.com/vs/professional/) - Full-featured IDE for building, debugging, and deploying applications across platforms.
- [Git](https://git-scm.com/) - Distributed version control system for tracking code changes.
- [Node.js LTS](https://nodejs.org/) - JavaScript runtime for building server-side and networking applications.  
- [make](https://gnuwin32.sourceforge.net/packages/make.htm) - Build automation tool for compiling and managing project dependencies.
- [SOPS | SecretsOPerationS](https://github.com/getsops/sops/) - Encryption tool for managing secrets in configuration files. (yaml, json, etc)
- [age](https://github.com/FiloSottile/age) - Simple, modern and secure file encryption tool, format, and library.

#### Optional Apps
- [Microsoft Edit](https://github.com/microsoft/edit) - Simple command-line text editor for Windows.
- [7zip](https://www.7-zip.org) - File archiver with high compression ratio for creating and extracting archives.
- [clipX](http://bluemars.org/clipx) - Clipboard manager that stores multiple copied items for easy access.

## NuGet Feed Configuration
[top](#content-table)

Visit [DevOps User Settings @ Tokens](https://axerrio.visualstudio.com/_usersSettings/tokens) and create a new PAT (Private Access Token) with custom scopes for `Packaging: Read & Write`, save the PAT in your LastPass account for future reference and add the following nuget source using the recently created PAT. (*username is not relevant when using a PAT*)

```bash
dotnet nuget add source \
    --name axerrio \
    --username axerrio \
    --password YOUR_PAT \
    https://axerrio.pkgs.visualstudio.com/Nuget/_packaging/axerrio.nuget/nuget/v3/index.json
```

## Profiles
[top](#content-table)

Configure your development environment with predefined profiles that set up common configuration files and settings for optimal workflow.

This will create the following configuration files:

- `.bashrc` - Bash shell configuration with aliases and environment settings
- `.gitconfig` - Git configuration with user settings and helpful aliases  
- `.wslconfig` - Windows Subsystem for Linux configuration and resource limits

Before creating your profiles, create a `.env` using `.env.sample` and put your info. It'll be used to configure profiles.

To set up your profiles, run:

```bash
./scripts/win.profiles.sh
```

If you are using github with SSH instead of HTTPS, copy the SSH public key, visit [Github @ Add SSH Key](https://github.com/settings/ssh/new) and add the key.

After creating the profile files, copy the age public key and add it to the `.sops.yaml` list: 

```yaml
    age: >-
      age1seqn...
      >YOUR AGE KEY HERE<
```

Open a PR and wait for it to be merged. Someone from the team will accept, update the keys and re-encrypt the file with the new keys. After that you'll be able to decrypt `secrets.yaml` using:

```bash
    # To print values directly on the terminal
    sops -d secrets.enc.yaml

    # To create a secrets.yaml file
    sops -d secrets.enc.yaml > secrets.yaml
```

## Windows Features
[top](#content-table)

WSL is used for local development and validation.

```powershell
# Changing PowerShell Execution Policy (if necessary)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process

# REQUIRED - Windows Subsystem for Linux (WSL)
Enable-WindowsOptionalFeature -Online -FeatureName "Microsoft-Windows-Subsystem-Linux" -All -NoRestart

# REQUIRED - Windows Virtual Machine Platform
Enable-WindowsOptionalFeature -Online -FeatureName "VirtualMachinePlatform" -All -NoRestart

# Restart the system to apply changes
Restart-Computer -Force
```

## WSL Apps and Profiles
[top](#content-table)

Installing and configuring WSL:

```bash
# Install Debian and log in to it before continuing
wsl --update && wsl --install Debian

# Installing required apps
./scripts/wsl.apps.sh

# Configuring the profiles
./scripts/wsl.profiles.sh
```

## Teams & Repositories (TBD)
[top](#content-table)

### Team Members
[top](#content-table)

#### Network
[top](#content-table)

| Role                | Name   | Contact |
|---------------------|--------|---------|
| Engineering Manager | Oz     | slack   |
| Software Engineer   | Kevin  | slack   |
| Software Engineer   | Murilo | slack   |

### Repositories (TBD)
[top](#content-table)

For more information such as pipelines, analytics, tracing and such, check the README from each service.

|  Team   |                            Repo Name                            | Description                                   |        Tech Stack         |
|:-------:|:---------------------------------------------------------------:|-----------------------------------------------|:-------------------------:|
| Network | [Accounts](https://github.com/koronet-network/axerrio-accounts) | Handles user identity, access and permissions | .NET 6, Identity Server 4 |

## More Documents (TBD)
[top](#content-table)

- [Page XPTO](https://xpto.com)

## Where to Ask Questions (TBD)
[top](#content-table)

| Topic                | Channel / Person     |
|----------------------|----------------------|
| General Questions    | #engineering         |
| CI/CD or Deployments | #devops-help         |
| Product Requirements | @product-manager     |
| Team-specific Help   | @tech-lead or @buddy |