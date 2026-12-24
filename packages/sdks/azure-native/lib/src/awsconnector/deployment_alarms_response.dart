// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DeploymentAlarms
class const DeploymentAlarmsResponse({
  /// One or more CloudWatch alarm names. Use a ',' to separate the alarms.
  final pulumi.Input<List<String>?>? alarmNames,

  /// Determines whether to use the CloudWatch alarm option in the service deployment process.
  final pulumi.Input<bool?>? enable,

  /// Determines whether to configure Amazon ECS to roll back the service if a service deployment fails. If rollback is used, when a service deployment fails, the service is rolled back to the last deployment that completed successfully.
  final pulumi.Input<bool?>? rollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmNames': ?alarmNames,
      'enable': ?enable,
      'rollback': ?rollback,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmNames: pulumi.decodeOptionalInput(
        map['alarmNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      rollback: pulumi.decodeOptionalInput(map['rollback'], pulumi.decodeBool),
    );
  }
}
