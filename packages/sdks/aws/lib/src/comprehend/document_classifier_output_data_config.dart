// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DocumentClassifierOutputDataConfig({
  /// KMS Key used to encrypt the output documents.
  /// Can be a KMS Key ID, a KMS Key ARN, a KMS Alias name, or a KMS Alias ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// Full path for the output documents.
  final pulumi.Input<String?>? outputS3Uri,

  /// Destination path for the output documents.
  /// The full path to the output file will be returned in `outputS3Uri`.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'outputS3Uri': ?outputS3Uri,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      outputS3Uri: pulumi.decodeOptionalInput(
        map['outputS3Uri'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
