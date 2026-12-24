// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAlarms({
  /// One or more CloudWatch alarm names.
  required final pulumi.Input<List<String>> alarmNames,

  /// Whether to use the CloudWatch alarm option in the service deployment process.
  required final pulumi.Input<bool> enable,

  /// Whether to configure Amazon ECS to roll back the service if a service deployment fails. If rollback is used, when a service deployment fails, the service is rolled back to the last deployment that completed successfully.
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
