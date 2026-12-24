// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkWatcherFlowLogRetentionPolicy({
  /// The number of days to retain flow log records.
  required final pulumi.Input<int> days,

  /// Boolean flag to enable/disable retention.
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
