# main.tf

# Terraform 설정
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
  # 상태 파일을 로컬에 저장합니다. (간단한 실습용)
  # 실제 운영에서는 Azure Blob Storage 백엔드를 사용해야 합니다.
}

# AzureRM 프로바이더 설정
provider "azurerm" {
  features {}
}

# 'simple-resource-group' 모듈 호출
# source에 GitHub URL과 태그를 사용하여 특정 버전 모듈을 참조합니다.
# TODO: YOUR_GITHUB_USERNAME을 실제 GitHub 사용자 이름으로 변경하세요.
#       git@github.com:YOUR_GITHUB_USERNAME/terraform-modules.git
#       또는 https://github.com/YOUR_GITHUB_USERNAME/terraform-modules.git
module "my_app_resource_group" {
  #source = "git::ssh://git@github.com:YOUR_GITHUB_USERNAME/terraform-modules.git//modules/simple-resource-group?ref=v1.0.0"
  # HTTPS 방식 (공개 저장소 또는 PAT 사용 시):
  source = "git::https://github.com/qpsaone2/terraform-modules.git//modules/simple-resource-group?ref=v1.0.1"

  # 모듈의 입력 변수에 값 전달
  resource_group_name = var.app_rg_name
  location            = var.app_rg_location
  module_version      = "v1.0.1" # 모듈 버전을 명시적으로 전달 (모듈 태그와 일치)
}


# --- 새로 추가할 'single-vm' 모듈 호출 (v1.0.2) ---
module "my_single_vm" {
  source = "git::https://github.com/qpsaone2/terraform-modules.git//modules/virtual-machine?ref=v1.0.2"

  # 모듈의 입력 변수에 값 전달
  # VM은 기존 리소스 그룹 모듈이 생성한 RG 안에 생성됩니다.
  resource_group_name = module.my_app_resource_group.created_resource_group_name # 기존 RG 이름 사용
  location            = module.my_app_resource_group.created_resource_group_location # 기존 RG 위치 사용
  vm_name             = var.vm_name
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  public_ssh_key_path = var.public_ssh_key_path
  web_server_port     = var.web_server_port
  environment         = var.environment
  module_version      = "v1.0.2" # 모듈 버전을 명시적으로 전달
}


# 모듈의 출력 값을 루트 모듈의 출력으로 다시 공개
output "app_resource_group_id" {
  description = "애플리케이션 리소스 그룹의 ID"
  value       = module.my_app_resource_group.created_resource_group_id
}

output "app_resource_group_name" {
  description = "애플리케이션 리소스 그룹의 이름"
  value       = module.my_app_resource_group.created_resource_group_name
}

output "single_vm_public_ip" {
  description = "배포된 단일 VM의 Public IP 주소"
  value       = module.my_single_vm.vm_public_ip_address
}