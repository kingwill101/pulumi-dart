// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CanaryArtifactConfigS3Encryption({
  /// The encryption method to use for artifacts created by this canary. Valid values are: `SSE_S3` and `SSE_KMS`.
  final pulumi.Input<String?>? encryptionMode,

  /// The ARN of the customer-managed KMS key to use, if you specify `SSE_KMS` for `encryptionMode`.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionMode': ?encryptionMode,
      'kmsKeyArn': ?kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionMode: pulumi.decodeOptionalInput(
        map['encryptionMode'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
