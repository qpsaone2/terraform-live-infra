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
  source = "git::https://github.com/qpsaone2/terraform-modules.git//modules/simple-resource-group?ref=v1.0.0"

  # 모듈의 입력 변수에 값 전달
  resource_group_name = var.app_rg_name
  location            = var.app_rg_location
  module_version      = "v1.0.0" # 모듈 버전을 명시적으로 전달 (모듈 태그와 일치)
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