// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsSqlServerAuditConfig({
  /// The name of the destination bucket (e.g., gs://mybucket).
  final pulumi.Input<String?>? bucket,

  /// How long to keep generated audit files. A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? retentionInterval,

  /// How often to upload generated audit files. A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? uploadInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'retentionInterval': ?retentionInterval,
      'uploadInterval': ?uploadInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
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
