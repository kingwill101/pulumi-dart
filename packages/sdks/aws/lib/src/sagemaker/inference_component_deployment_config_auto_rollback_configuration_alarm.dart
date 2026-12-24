// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentDeploymentConfigAutoRollbackConfigurationAlarm({
  /// Name of a CloudWatch alarm.
  required final pulumi.Input<String> alarmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alarmName': alarmName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmName: pulumi.decodeInput(map['alarmName'], pulumi.decodeString),
    );
  }
}
