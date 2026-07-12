# Hcl

A PowerShell module for working with [HashiCorp Configuration Language (HCL)](https://github.com/hashicorp/hcl), as used in
[Terraform](https://www.terraform.io/), [OpenTofu](https://opentofu.org/), and other infrastructure-as-code tools. It parses `.tf`
configuration files, `.tfvars` variable files, and `locals {}` blocks into PowerShell objects, and converts PowerShell objects back to HCL.

## Installation

Install the module from the PowerShell Gallery:

```powershell
Install-PSResource -Name Hcl
Import-Module -Name Hcl
```

## Usage

### Example: Parse a Terraform locals block

```powershell
$hcl = @'
locals {
  environment = "production"
  region      = "us-east-1"
  tags = {
    project = "myapp"
    team    = "platform"
  }
}
'@
$result = ConvertFrom-Hcl -InputObject $hcl
$result.locals.environment  # production
$result.locals.tags.project # myapp
```

### Example: Parse a .tfvars file

```powershell
$tfvars = Get-Content -Path 'terraform.tfvars' -Raw
$variables = ConvertFrom-Hcl -InputObject $tfvars
$variables.region  # us-east-1
```

### Example: Convert a PowerShell object to HCL

```powershell
$config = [ordered]@{
    resource = [ordered]@{
        aws_instance = [ordered]@{
            example = [ordered]@{
                ami           = 'ami-0c55b159cbfafe1f0'
                instance_type = 't2.micro'
            }
        }
    }
}
ConvertTo-Hcl -InputObject $config
```

## Documentation

Documentation is published at [psmodule.io/Hcl](https://psmodule.io/Hcl/).

To discover the commands and their examples from your session:

```powershell
Get-Command -Module Hcl
Get-Help -Name ConvertFrom-Hcl -Examples
Get-Help -Name ConvertTo-Hcl -Examples
```
