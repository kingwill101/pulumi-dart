// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportGroupExportConfigS3Destination({
  /// The name of the S3 bucket where the raw data of a report are exported.
  required final pulumi.Input<String> bucket,

  /// A boolean value that specifies if the results of a report are encrypted.
  /// **Note: the API does not currently allow setting encryption as disabled**
  final pulumi.Input<bool?>? encryptionDisabled,

  /// The encryption key for the report's encrypted raw data. The KMS key ARN.
  required final pulumi.Input<String> encryptionKey,

  /// The type of build output artifact to create. Valid values are: `NONE` (default) and `ZIP`.
  final pulumi.Input<String?>? packaging,

  /// The path to the exported report's raw data results.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'encryptionDisabled': ?encryptionDisabled,
      'encryptionKey': encryptionKey,
      'packaging': ?packaging,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      encryptionDisabled: pulumi.decodeOptionalInput(
        map['encryptionDisabled'],
        pulumi.decodeBool,
      ),
      encryptionKey: pulumi.decodeInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      packaging: pulumi.decodeOptionalInput(
        map['packaging'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
