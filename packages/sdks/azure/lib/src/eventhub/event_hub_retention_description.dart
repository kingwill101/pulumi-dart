// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventHubRetentionDescription({
  /// Specifies the Cleanup Policy for the EventHub. Possible values are `Delete` and `Compact`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cleanupPolicy,

  /// Specifies the number of hours to retain the events for this Event Hub. The value is only used when `cleanupPolicy` is `Delete`.
  final pulumi.Input<int?>? retentionTimeInHours,

  /// Specifies the number of hours to retain the tombstones markers of a compacted Event Hub. The value is only used when `cleanupPolicy` is `Compact`.
  final pulumi.Input<int?>? tombstoneRetentionTimeInHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPolicy': cleanupPolicy,
      'retentionTimeInHours': ?retentionTimeInHours,
      'tombstoneRetentionTimeInHours': ?tombstoneRetentionTimeInHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPolicy: pulumi.decodeInput(
        map['cleanupPolicy'],
        pulumi.decodeString,
      ),
      retentionTimeInHours: pulumi.decodeOptionalInput(
        map['retentionTimeInHours'],
        pulumi.decodeInt,
      ),
      tombstoneRetentionTimeInHours: pulumi.decodeOptionalInput(
        map['tombstoneRetentionTimeInHours'],
        pulumi.decodeInt,
      ),
    );
  }
}
