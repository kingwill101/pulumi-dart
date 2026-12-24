// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobLoadTimePartitioning({
  /// Number of milliseconds for which to keep the storage for a partition. A wrapper is used here because 0 is an invalid value.
  final pulumi.Input<String?>? expirationMs,

  /// If not set, the table is partitioned by pseudo column '_PARTITIONTIME'; if set, the table is partitioned by this field.
  /// The field must be a top-level TIMESTAMP or DATE field. Its mode must be NULLABLE or REQUIRED.
  /// A wrapper is used here because an empty string is an invalid value.
  final pulumi.Input<String?>? field,

  /// The only type supported is DAY, which will generate one partition per day. Providing an empty string used to cause an error,
  /// but in OnePlatform the field will be treated as unset.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationMs': ?expirationMs,
      'field': ?field,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationMs: pulumi.decodeOptionalInput(
        map['expirationMs'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
