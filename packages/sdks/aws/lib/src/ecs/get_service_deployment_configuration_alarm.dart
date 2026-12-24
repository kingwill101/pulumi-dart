// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDeploymentConfigurationAlarm({
  /// List of CloudWatch alarm names
  required final pulumi.Input<List<String>> alarmNames,

  /// Whether circuit breaker is enabled
  required final pulumi.Input<bool> enable,

  /// Whether to rollback on failure
  required final pulumi.Input<bool> rollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmNames': alarmNames,
      'enable': enable,
      'rollback': rollback,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmNames: pulumi.decodeInput(
        map['alarmNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      rollback: pulumi.decodeInput(map['rollback'], pulumi.decodeBool),
    );
  }
}
