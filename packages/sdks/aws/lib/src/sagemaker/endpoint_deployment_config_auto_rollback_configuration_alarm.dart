// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointDeploymentConfigAutoRollbackConfigurationAlarm({
  /// The name of a CloudWatch alarm in your account.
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
