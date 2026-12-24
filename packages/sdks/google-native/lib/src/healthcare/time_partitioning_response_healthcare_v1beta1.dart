// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for FHIR BigQuery time-partitioned tables.
class const TimePartitioningResponseHealthcareV1beta1({
  /// Number of milliseconds for which to keep the storage for a partition.
  required final pulumi.Input<String> expirationMs,

  /// Type of partitioning.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expirationMs': expirationMs, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationMs: pulumi.decodeInput(
        map['expirationMs'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
