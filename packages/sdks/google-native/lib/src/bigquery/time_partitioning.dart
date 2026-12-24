// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TimePartitioning({
  /// [Optional] Number of milliseconds for which to keep the storage for partitions in the table. The storage in a partition will have an expiration time of its partition time plus this value.
  final pulumi.Input<String?>? expirationMs,

  /// [Beta] [Optional] If not set, the table is partitioned by pseudo column, referenced via either '_PARTITIONTIME' as TIMESTAMP type, or '_PARTITIONDATE' as DATE type. If field is specified, the table is instead partitioned by this field. The field must be a top-level TIMESTAMP or DATE field. Its mode must be NULLABLE or REQUIRED.
  final pulumi.Input<String?>? field,
  final pulumi.Input<bool?>? requirePartitionFilter,

  /// [Required] The supported types are DAY, HOUR, MONTH, and YEAR, which will generate one partition per day, hour, month, and year, respectively. When the type is not specified, the default behavior is DAY.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationMs': ?expirationMs,
      'field': ?field,
      'requirePartitionFilter': ?requirePartitionFilter,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationMs: pulumi.decodeOptionalInput(
        map['expirationMs'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      requirePartitionFilter: pulumi.decodeOptionalInput(
        map['requirePartitionFilter'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
