resource "aws_ecr_repository" "event_api" {
  name = "event-api-service"
}

resource "aws_ecr_repository" "event_processor" {
  name = "event-processor-service"
}

resource "aws_ecr_repository" "notification_service" {
  name = "notification-service"
}