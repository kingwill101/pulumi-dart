// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration({
  /// Action ECS takes when the pause hook times out. Valid values: `ROLLBACK`, `CONTINUE`. Default: `ROLLBACK`.
  final pulumi.Input<String?>? action,

  /// Number of minutes to wait before executing the timeout action. Valid range: 1-20160 minutes. Default: `1440` (24 hours).
  final pulumi.Input<String?>? timeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'timeoutInMinutes': ?timeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      timeoutInMinutes: pulumi.decodeOptionalInput(
        map['timeoutInMinutes'],
        pulumi.decodeString,
      ),
    );
  }
}
