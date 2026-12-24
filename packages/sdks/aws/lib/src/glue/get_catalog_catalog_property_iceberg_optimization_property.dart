// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogCatalogPropertyIcebergOptimizationProperty({
  /// Map of key-value pairs for compaction settings.
  required final pulumi.Input<Map<String, String>> compaction,

  /// Map of key-value pairs for orphan file deletion settings.
  required final pulumi.Input<Map<String, String>> orphanFileDeletion,

  /// Map of key-value pairs for retention settings.
  required final pulumi.Input<Map<String, String>> retention,

  /// ARN of the IAM role for Iceberg optimization.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compaction': compaction,
      'orphanFileDeletion': orphanFileDeletion,
      'retention': retention,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compaction: pulumi.decodeInput(
        map['compaction'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      orphanFileDeletion: pulumi.decodeInput(
        map['orphanFileDeletion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      retention: pulumi.decodeInput(
        map['retention'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
