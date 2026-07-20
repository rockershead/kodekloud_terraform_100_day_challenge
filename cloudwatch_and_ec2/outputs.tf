output "KKE_instance_name" {

    value = aws_instance.ec2_main.tags["Name"]
}


output "KKE_alarm_name" {

    value = aws_cloudwatch_metric_alarm.ec2.alarm_name
}
