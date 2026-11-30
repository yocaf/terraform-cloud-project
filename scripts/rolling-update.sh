#!/usr/bin/env bash
# Remplace les instances une par une (instance refresh refuse par AWS Academy)
set -euo pipefail
REGION=us-east-1
ASG=${1:-cloud5-dev-asg}
TG=$(aws elbv2 describe-target-groups --region $REGION --names "${ASG%-asg}-tg" --query 'TargetGroups[0].TargetGroupArn' --output text)
OLD=$(aws autoscaling describe-auto-scaling-groups --region $REGION --auto-scaling-group-names "$ASG" --query 'AutoScalingGroups[0].Instances[].InstanceId' --output text)

for ID in $OLD; do
  echo "$(date +%T) Remplacement de $ID"
  aws ec2 terminate-instances --region $REGION --instance-ids "$ID" >/dev/null
  sleep 60
  while true; do
    WANT=$(aws autoscaling describe-auto-scaling-groups --region $REGION --auto-scaling-group-names "$ASG" --query 'AutoScalingGroups[0].DesiredCapacity' --output text)
    OK=$(aws elbv2 describe-target-health --region $REGION --target-group-arn "$TG" --query "length(TargetHealthDescriptions[?TargetHealth.State=='healthy'])" --output text)
    echo "$(date +%T) saines : $OK / $WANT"
    [ "$OK" -ge "$WANT" ] && break
    sleep 20
  done
done
echo "Mise a jour terminee"
