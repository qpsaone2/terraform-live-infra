# variables.tf

variable "app_rg_name" {
  description = "생성할 애플리케이션 리소스 그룹의 이름"
  type        = string
  default     = "my-versioned-app-rg-stage"
}

variable "app_rg_location" {
  description = "애플리케이션 리소스 그룹이 배포될 Azure 지역"
  type        = string
  default     = "koreacentral"
}

variable "vm_name" {
  description = "생성할 VM의 이름"
  type        = string
  default     = "my-vm"
}

variable "vm_size" {
  description = "VM의 크기"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "VM 관리자 사용자 이름"
  type        = string
  default     = "cheol"
}

variable "public_ssh_key_path" {
  description = "VM에 주입할 SSH 공개 키 파일의 로컬 경로"
  type        = string
  # TODO: 실제 SSH 공개 키 파일의 WSL 경로로 변경하세요!
  default     = "/mnt/c/code/terraform_code/id_rsa/id_rsa.pub"
}

variable "web_server_port" {
  description = "웹 서버가 리스닝할 포트"
  type        = number
  default     = 80
}

variable "environment" {
  description = "VM 배포 환경"
  type        = string
  default     = "stage"
}