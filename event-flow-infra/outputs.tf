output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "event_api_repo" {
  value = aws_ecr_repository.event_api.repository_url
}

output "event_processor_repo" {
  value = aws_ecr_repository.event_processor.repository_url
}

output "notification_repo" {
  value = aws_ecr_repository.notification_service.repository_url
}