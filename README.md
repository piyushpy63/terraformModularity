Modular Multi-Environment AWS Infrastructure with Terraform

~~~
Directory Structure
terraformmodules/          ← ROOT MODULE
├── main.tf
├── providers.tf           ✅ correct in root
├── terraform.tf
├── awskeypair
├── awskeypair.pub
│
├── infra-modules/          ← CHILD MODULE
│   ├── ec2.tf
│   ├── vpc.tf
│   ├── s3.tf
│   ├── dynamodb.tf
│   ├── variables.tf
│   └── outputs.tf
~~~

🚀 Project Impact – Multi-Environment Enablement
1. Enabled multi-environment deployments (dev, stg, prd) using a single Terraform codebase by parameterizing configuration through variables and reusable modules.
2. Eliminated environment-specific code duplication by dynamically controlling resource behavior (instance count, sizing, tags, naming) via environment variables.
3. Improved deployment consistency across environments by reusing the same Terraform modules, reducing configuration drift between development, staging, and production.
4. Simplified environment provisioning and teardown, allowing complete environments to be created or destroyed with minimal configuration changes.
5. Demonstrated real-world Terraform patterns, including environment isolation, variable-driven configuration, and module reusability used in production cloud teams.

















