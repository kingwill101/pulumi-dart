// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the retention policy for the log.
class const MicrosoftCommonRetentionPolicy({
  /// the number of days for the retention in days. A value of 0 will retain the events indefinitely.
  required final pulumi.Input<int> days,

  /// a value indicating whether the retention policy is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': days, 'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeInput(map['days'], pulumi.decodeInt),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
