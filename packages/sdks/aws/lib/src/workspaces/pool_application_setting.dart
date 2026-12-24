// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolApplicationSetting({
  /// Name of the settings group for the application settings.
  required final pulumi.Input<String> settingsGroup,

  /// Status of the application settings. Valid values are `ENABLED` and `DISABLED`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'settingsGroup': settingsGroup, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settingsGroup: pulumi.decodeInput(
        map['settingsGroup'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
