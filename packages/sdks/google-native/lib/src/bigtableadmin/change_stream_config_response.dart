// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Change stream configuration.
class const ChangeStreamConfigResponse({
  /// How long the change stream should be retained. Change stream data older than the retention period will not be returned when reading the change stream from the table. Values must be at least 1 day and at most 7 days, and will be truncated to microsecond granularity.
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
