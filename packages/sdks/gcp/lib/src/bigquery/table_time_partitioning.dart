// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableTimePartitioning({
  /// Number of milliseconds for which to keep the
  /// storage for a partition.
  final pulumi.Input<int?>? expirationMs,

  /// The field used to determine how to create a time-based
  /// partition. If time-based partitioning is enabled without this value, the
  /// table is partitioned based on the load time.
  final pulumi.Input<String?>? field,

  /// If set to true, queries over this table
  /// require a partition filter that can be used for partition elimination to be
  /// specified. `requirePartitionFilter` is deprecated and will be removed in
  /// a future major release. Use the top level field with the same name instead.
  final pulumi.Input<bool?>? requirePartitionFilter,

  /// The supported types are DAY, HOUR, MONTH, and YEAR,
  /// which will generate one partition per day, hour, month, and year, respectively.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationMs': ?expirationMs,
      'field': ?field,
      'requirePartitionFilter': ?requirePartitionFilter,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationMs: pulumi.decodeOptionalInput(
        map['expirationMs'],
        pulumi.decodeInt,
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      requirePartitionFilter: pulumi.decodeOptionalInput(
        map['requirePartitionFilter'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
