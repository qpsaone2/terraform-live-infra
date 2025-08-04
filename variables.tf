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