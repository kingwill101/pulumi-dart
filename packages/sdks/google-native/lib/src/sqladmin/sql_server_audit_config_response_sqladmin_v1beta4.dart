// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server specific audit configuration.
class const SqlServerAuditConfigResponseSqladminV1beta4({
  /// The name of the destination bucket (e.g., gs://mybucket).
  required final pulumi.Input<String> bucket,

  /// This is always sql#sqlServerAuditConfig
  required final pulumi.Input<String> kind,

  /// How long to keep generated audit files.
  required final pulumi.Input<String> retentionInterval,

  /// How often to upload generated audit files.
  required final pulumi.Input<String> uploadInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'kind': kind,
      'retentionInterval': retentionInterval,
      'uploadInterval': uploadInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      retentionInterval: pulumi.decodeInput(
        map['retentionInterval'],
        pulumi.decodeString,
      ),
      uploadInterval: pulumi.decodeInput(
        map['uploadInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
