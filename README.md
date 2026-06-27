# 🚀 Terraform + Ansible: Automated DigitalOcean Infrastructure Deployment

![Terraform](https://img.shields.io/badge/Terraform-v1.x-7B42BC?logo=terraform)
![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?logo=ansible)
![DigitalOcean](https://img.shields.io/badge/DigitalOcean-Cloud-0080FF?logo=digitalocean)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04-E95420?logo=ubuntu)
![Nginx](https://img.shields.io/badge/Nginx-Web%20Server-009639?logo=nginx)
![License](https://img.shields.io/badge/License-MIT-green)

## 📖 Overview

This project demonstrates a complete **Infrastructure as Code (IaC)** workflow using **Terraform** and **Ansible**.

Terraform provisions a DigitalOcean Droplet, while Ansible automatically configures the server by installing required packages, configuring SSH access, installing Nginx, enabling Fail2Ban, and deploying a static website from GitHub.

This project was completed as part of the **roadmap.sh DevOps Projects**.

---

# 🏗 Architecture

```text
                    Local Machine
                  (Ubuntu + Terraform)
                           │
                           │
                  terraform apply
                           │
                           ▼
                 DigitalOcean Provider
                           │
                           ▼
                Create Ubuntu Droplet
                           │
                           ▼
                 Public IP + SSH Access
                           │
                           ▼
                 Terraform Output
                           │
                           ▼
              Generate Ansible Inventory
                           │
                           ▼
                 Ansible Playbook
                           │
         ┌─────────────────┼──────────────────┐
         │                 │                  │
         ▼                 ▼                  ▼
     Base Role         SSH Role         Nginx Role
         │                                   │
         └───────────────┬───────────────────┘
                         ▼
                    App Role
                         │
                         ▼
             Clone Website from GitHub
                         │
                         ▼
               Deploy to /var/www/html
                         │
                         ▼
                Website Accessible Publicly
```

---

# 📂 Repository Structure

```text
terraform-digitalocean/
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory.ini
│   ├── setup.yml
│   ├── group_vars/
│   │   └── all.yml
│   └── roles/
│       ├── base/
│       ├── nginx/
│       ├── ssh/
│       └── app/
│
|
│
├── provider.tf
├── versions.tf
├── variables.tf
├── terraform.tfvars.example
├── main.tf
├── outputs.tf
├── .gitignore
├── README.md
└── .terraform.lock.hcl
```

---

# ⚙ Technologies Used

* Terraform
* Ansible
* DigitalOcean
* Ubuntu Server
* Nginx
* Git
* GitHub
* Linux

---

# ✨ Features

* Infrastructure provisioning with Terraform
* DigitalOcean Droplet creation
* SSH key authentication
* Ansible configuration management
* Nginx installation and configuration
* Fail2Ban installation
* Git installation
* Static website deployment from GitHub
* Role-based Ansible project
* Infrastructure as Code
* Idempotent deployments

---

# 📋 Prerequisites

* Ubuntu/Linux
* Terraform
* Ansible
* Git
* DigitalOcean Account
* DigitalOcean API Token
* SSH Key

---

# 🚀 Deployment

## Clone Repository

```bash
git clone https://github.com/sumit0920/terraform-digitalocean.git

cd terraform-digitalocean
```

---

## Configure Variables

Create

```text
terraform.tfvars
```

Example:

```hcl
do_token = "YOUR_DIGITALOCEAN_API_TOKEN"

droplet_name = "terraform-demo"

ssh_key_name = "your-ssh-key"
```

---

## Initialize Terraform

```bash
terraform init
```

---

## Validate

```bash
terraform validate
```

---

## Preview Infrastructure

```bash
terraform plan
```

---

## Create Infrastructure

```bash
terraform apply
```

Type

```text
yes
```

---

## Verify Outputs

```bash
terraform output
```

Example

```text
droplet_ip = "142.xxx.xxx.xxx"
```

---

# 🖥 Configure Server

Test connectivity

```bash
cd ansible

ansible all -m ping
```

Run playbook

```bash
ansible-playbook setup.yml
```

---

# 🌐 Verify Website

Open

```text
http://<Droplet_Public_IP>
```

Your deployed website should be displayed.

---

# 📦 Ansible Roles

## Base

* Update packages
* Install utilities
* Install Git
* Install Fail2Ban

## SSH

* Configure authorized SSH keys

## Nginx

* Install Nginx
* Enable service
* Start service

## App

* Remove default website
* Clone GitHub repository
* Set file ownership
* Deploy application

---

# 📷 Screenshots

## Terraform Apply


<img width="1117" height="570" alt="Screenshot 2026-06-28 033112" src="https://github.com/user-attachments/assets/11642791-55a0-44ba-b201-4e40daeddbc3"/>


<img width="946" height="970" alt="Screenshot 2026-06-28 032422" src="https://github.com/user-attachments/assets/04f1f65a-76d9-4f22-ae27-ad31fac7d531"/>


## Ansible Playbook


<img width="1621" height="367" alt="Screenshot 2026-06-28 033345" src="https://github.com/user-attachments/assets/168b2675-0d6e-467e-9425-7df3753c6a2d" />


## Website

<img width="1668" height="958" alt="Screenshot 2026-06-28 031958" src="https://github.com/user-attachments/assets/63628288-d414-4287-8112-a372a2cf3b94"/>


## DigitalOcean Dashboard

<img width="1854" height="978" alt="Screenshot 2026-06-28 032009" src="https://github.com/user-attachments/assets/51b2b1f0-113c-41ef-a2c9-2873819a81c8"/>

---

# 📊 Verification Commands

Verify Nginx

```bash
systemctl status nginx
```

Verify Fail2Ban

```bash
systemctl status fail2ban
```

Verify Git

```bash
git --version
```

Verify Website Files

```bash
ls -la /var/www/html
```

---

# 🧹 Destroy Infrastructure

When finished:

```bash
terraform destroy
```

Type

```text
yes
```

Terraform will delete all cloud resources.

---

# 🔮 Future Improvements

* Automatic inventory generation using Terraform
* Automatic Ansible execution after Terraform provisioning
* HTTPS using Let's Encrypt
* Domain configuration
* Dockerize the application
* GitHub Actions CI/CD
* Kubernetes deployment
* Monitoring with Prometheus & Grafana

---

# 🎯 Learning Outcomes

Through this project I learned:

* Infrastructure as Code (IaC)
* Terraform fundamentals
* DigitalOcean cloud provisioning
* Terraform providers
* Variables and outputs
* Terraform state management
* Ansible roles
* Configuration management
* SSH automation
* Linux server provisioning
* Nginx deployment
* Git-based deployments

---

# 📚 roadmap.sh Project

This project is based on the roadmap.sh DevOps learning path.

Projects completed: https://roadmap.sh/projects/iac-digitalocean

* ✅ Ansible Web Server
* ✅ Terraform DigitalOcean Provisioning
* ✅ Terraform + Ansible Integration

---

# 🤝 Contributing

Contributions are welcome.

1. Fork the repository
2. Create your feature branch

```bash
git checkout -b feature/new-feature
```

3. Commit your changes

```bash
git commit -m "Add new feature"
```

4. Push your branch

```bash
git push origin feature/new-feature
```

5. Open a Pull Request

---

# 👨‍💻 Author

**Sumit Sharma**

GitHub: https://github.com/sumit0920

---

# 📄 License

This project is licensed under the MIT License.

---

# ⭐ Support

If you found this project useful, please consider giving it a ⭐ on GitHub.

It motivates me to build more DevOps and Cloud projects.

---

<p align="center">

Made with ❤️ by **Sumit Sharma**

</p>
