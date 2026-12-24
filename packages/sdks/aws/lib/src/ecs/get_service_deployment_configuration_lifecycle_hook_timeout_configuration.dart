// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDeploymentConfigurationLifecycleHookTimeoutConfiguration({
  /// Action ECS takes when the pause hook times out (`CONTINUE` or `ROLLBACK`)
  required final pulumi.Input<String> action,

  /// Time until ECS executes the timeout action
  required final pulumi.Input<String> timeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'timeoutInMinutes': timeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      timeoutInMinutes: pulumi.decodeInput(
        map['timeoutInMinutes'],
        pulumi.decodeString,
      ),
    );
  }
}
