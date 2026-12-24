// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server specific audit configuration.
class const SqlServerAuditConfigSqladminV1beta4({
  /// The name of the destination bucket (e.g., gs://mybucket).
  final pulumi.Input<String?>? bucket,

  /// This is always sql#sqlServerAuditConfig
  final pulumi.Input<String?>? kind,

  /// How long to keep generated audit files.
  final pulumi.Input<String?>? retentionInterval,

  /// How often to upload generated audit files.
  final pulumi.Input<String?>? uploadInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'kind': ?kind,
      'retentionInterval': ?retentionInterval,
      'uploadInterval': ?uploadInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      retentionInterval: pulumi.decodeOptionalInput(
        map['retentionInterval'],
        pulumi.decodeString,
      ),
      uploadInterval: pulumi.decodeOptionalInput(
        map['uploadInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
