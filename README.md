# aws-cloud-automation-mini-project
Terraform + Ansible + Jenkins + Python project for AWS automation and monitoring

# Automated Web App Deployment on AWS

## 📌 Overview
This project demonstrates end-to-end cloud automation using **Terraform, Ansible, Jenkins, Python, and AWS services**.  
It provisions infrastructure, configures servers, deploys a sample web app, and monitors system health.

---

## 🛠️ Tech Stack
- **Terraform** → Infrastructure as Code (AWS EC2, VPC, Security Groups)
- **Ansible** → Server configuration (Nginx, app deployment)
- **Jenkins** → CI/CD pipeline orchestration
- **Python (Boto3)** → Custom automation and monitoring
- **AWS Services** → EC2, S3, IAM, VPC, CloudWatch, Lambda (optional)

---

## 🚀 Project Workflow
1. **Terraform** provisions AWS infrastructure (EC2, VPC, SG).
2. **Ansible** configures EC2 with Nginx and deploys a sample app.
3. **Jenkins** automates pipeline: checkout → infra → config → deploy.
4. **Python script** monitors EC2 health and CloudWatch metrics.
5. **AWS services** provide compute, storage, identity, and monitoring.

---

## 📂 Project Structure


## Resources Used

In this project, I provisioned an **AWS EC2 instance** using Terraform.  
For detailed options and parameters, refer to the official Terraform AWS provider docs:

👉 [Terraform AWS Instance Resource](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance.html)

