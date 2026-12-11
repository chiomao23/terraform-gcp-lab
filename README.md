# terraform-gcp-lab
# Terraform on Google Cloud

A small Google Cloud environment built entirely with Terraform. It creates a private network, firewall rules, a Linux virtual machine, a storage bucket and a CPU alert, all from code. Everything was verified in the Google Cloud console after deployment.

## What it builds

Running `terraform apply` creates 12 resources:

- **A private network** (`lab-vpc`) with one subnet, `lab-subnet`, using the range `10.0.1.0/24`
- **Two firewall rules**
  - `allow-ssh-my-ip` allows SSH (port 22) only from my own IP address
  - `allow-http` allows web traffic on port 80
- **A Linux VM** (Debian 12, `e2-micro`), created from an instance template and kept running by a managed instance group, so a failed VM is replaced automatically
- **A Cloud Storage bucket** with uniform access, so individual files can't be made public by accident
- **A CPU alert** in Cloud Monitoring that fires if the VM stays above 80% CPU for five minutes
- **The required Google APIs** (Compute, Storage, Monitoring), switched on by Terraform
- **A short random ID** that keeps the bucket name unique

## How the files are organised

| File | What's in it |
|---|---|
| `providers.tf` | tells Terraform to use Google Cloud |
| `variables.tf` | project, region, number of VMs, machine type and allowed IP |
| `main.tf` | the random ID and the APIs |
| `networking.tf` | the network, subnet and firewall rules |
| `compute.tf` | the VM template and the instance group |
| `storage_monitoring.tf` | the bucket and the CPU alert |

## Security choices

- **SSH is limited to one IP address** (`/32`) instead of being open to the whole internet.
- **The bucket uses uniform access**, so permissions are set once for the whole bucket rather than file by file.
- **No credentials are stored in the code**, and the `.gitignore` keeps Terraform's state files out of the repository.

## How to run it

You'll need Terraform and the Google Cloud CLI, or you can use Google Cloud Shell.

1. In `variables.tf`, set `project_id` to your own project ID and `my_ip` to your public IP followed by `/32`.
2. Run:

   ```
   terraform init
   terraform plan
   terraform apply
   ```

3. Check the results in the Google Cloud console: VPC networks, Firewall, VM instances and Cloud Storage.
4. To change the number of VMs, edit `vm_count` in `variables.tf` and run `terraform apply` again.
5. When you're done:

   ```
   terraform destroy
   ```
