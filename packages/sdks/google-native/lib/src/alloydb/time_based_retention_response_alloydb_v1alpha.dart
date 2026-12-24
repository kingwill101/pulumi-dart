// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A time based retention policy specifies that all backups within a certain time period should be retained.
class const TimeBasedRetentionResponseAlloydbV1alpha({
  /// The retention period.
  required final pulumi.Input<String> retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retentionPeriod': retentionPeriod};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPeriod: pulumi.decodeInput(
        map['retentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
