// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentGroupTriggerConfiguration({
  /// The event type or types for which notifications are triggered. Some values that are supported: `DeploymentStart`, `DeploymentSuccess`, `DeploymentFailure`, `DeploymentStop`, `DeploymentRollback`, `InstanceStart`, `InstanceSuccess`, `InstanceFailure`.  See [the CodeDeploy documentation](http://docs.aws.amazon.com/codedeploy/latest/userguide/monitoring-sns-event-notifications-create-trigger.html) for all possible values.
  required final pulumi.Input<List<String>> triggerEvents,

  /// The name of the notification trigger.
  required final pulumi.Input<String> triggerName,

  /// The ARN of the SNS topic through which notifications are sent.
  required final pulumi.Input<String> triggerTargetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'triggerEvents': triggerEvents,
      'triggerName': triggerName,
      'triggerTargetArn': triggerTargetArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      triggerEvents: pulumi.decodeInput(
        map['triggerEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
      triggerTargetArn: pulumi.decodeInput(
        map['triggerTargetArn'],
        pulumi.decodeString,
      ),
    );
  }
}
