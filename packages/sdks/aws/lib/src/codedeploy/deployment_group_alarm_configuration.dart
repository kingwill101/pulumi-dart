// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentGroupAlarmConfiguration({
  /// A list of alarms configured for the deployment group.
  final pulumi.Input<List<String>?>? alarms,

  /// Indicates whether the alarm configuration is enabled. This option is useful when you want to temporarily deactivate alarm monitoring for a deployment group without having to add the same alarms again later.
  final pulumi.Input<bool?>? enabled,

  /// Indicates whether a deployment should continue if information about the current state of alarms cannot be retrieved from CloudWatch. The default value is `false`.
  final pulumi.Input<bool?>? ignorePollAlarmFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarms': ?alarms,
      'enabled': ?enabled,
      'ignorePollAlarmFailure': ?ignorePollAlarmFailure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarms: pulumi.decodeOptionalInput(
        map['alarms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      ignorePollAlarmFailure: pulumi.decodeOptionalInput(
        map['ignorePollAlarmFailure'],
        pulumi.decodeBool,
      ),
    );
  }
}
