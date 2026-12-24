// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FhirStoreStreamConfigBigqueryDestinationSchemaConfigLastUpdatedPartitionConfig({
  /// Number of milliseconds for which to keep the storage for a partition.
  final pulumi.Input<String?>? expirationMs,

  /// Type of partitioning.
  /// Possible values are: `PARTITION_TYPE_UNSPECIFIED`, `HOUR`, `DAY`, `MONTH`, `YEAR`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expirationMs': ?expirationMs, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationMs: pulumi.decodeOptionalInput(
        map['expirationMs'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
