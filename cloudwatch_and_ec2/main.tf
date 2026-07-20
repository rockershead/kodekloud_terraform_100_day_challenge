resource "aws_sns_topic" "sns_topic" {
  name = "datacenter-sns-topic"
}

##create ec2
resource "aws_instance" "ec2_main"{
  ami           = "ami-0c02fb55956c7d316" 
  instance_type = "t2.micro"
  

  tags = {
    Name = "datacenter-ec2"
  }
 
}

resource "aws_cloudwatch_metric_alarm" "ec2" {
  alarm_name          = "datacenter-alarm"
  evaluation_periods  = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 90

  

  alarm_description = "This metric monitors ec2 cpu utilization"
  alarm_actions     = [aws_sns_topic.sns_topic.arn]
}
