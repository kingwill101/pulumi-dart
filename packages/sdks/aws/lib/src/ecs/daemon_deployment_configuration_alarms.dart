// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonDeploymentConfigurationAlarms({
  /// List of CloudWatch alarm names to monitor during deployment.
  final pulumi.Input<List<String>?>? alarmNames,

  /// Whether to enable alarm monitoring for deployments. Defaults to `false`.
  final pulumi.Input<bool?>? enable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alarmNames': ?alarmNames, 'enable': ?enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmNames: pulumi.decodeOptionalInput(
        map['alarmNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
    );
  }
}
