// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogCatalogPropertiesIcebergOptimizationProperties({
  /// Map of key-value pairs for compaction settings.
  final pulumi.Input<Map<String, String>?>? compaction,

  /// Map of key-value pairs for orphan file deletion settings.
  final pulumi.Input<Map<String, String>?>? orphanFileDeletion,

  /// Map of key-value pairs for retention settings.
  final pulumi.Input<Map<String, String>?>? retention,

  /// ARN of the IAM role for Iceberg optimization.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compaction': ?compaction,
      'orphanFileDeletion': ?orphanFileDeletion,
      'retention': ?retention,
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compaction: pulumi.decodeOptionalInput(
        map['compaction'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      orphanFileDeletion: pulumi.decodeOptionalInput(
        map['orphanFileDeletion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      retention: pulumi.decodeOptionalInput(
        map['retention'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
