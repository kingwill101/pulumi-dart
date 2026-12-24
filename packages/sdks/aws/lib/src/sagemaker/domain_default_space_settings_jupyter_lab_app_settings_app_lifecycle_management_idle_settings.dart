// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultSpaceSettingsJupyterLabAppSettingsAppLifecycleManagementIdleSettings({
  /// The time that SageMaker AI waits after the application becomes idle before shutting it down. Valid values are between `60` and `525600`.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// Indicates whether idle shutdown is activated for the application type. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? lifecycleManagement,

  /// The maximum value in minutes that custom idle shutdown can be set to by the user. Valid values are between `60` and `525600`.
  final pulumi.Input<int?>? maxIdleTimeoutInMinutes,

  /// The minimum value in minutes that custom idle shutdown can be set to by the user. Valid values are between `60` and `525600`.
  final pulumi.Input<int?>? minIdleTimeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'lifecycleManagement': ?lifecycleManagement,
      'maxIdleTimeoutInMinutes': ?maxIdleTimeoutInMinutes,
      'minIdleTimeoutInMinutes': ?minIdleTimeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      lifecycleManagement: pulumi.decodeOptionalInput(
        map['lifecycleManagement'],
        pulumi.decodeString,
      ),
      maxIdleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['maxIdleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      minIdleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['minIdleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
