// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeviceFleetOutputConfig({
  /// KMS key that Amazon SageMaker AI uses to encrypt data on the storage volume after compilation job. If you don't provide a KMS key ID, Amazon SageMaker AI uses the default KMS key for Amazon S3 for your role's account.
  final pulumi.Input<String?>? kmsKeyId,

  /// The Amazon Simple Storage (S3) bucker URI.
  required final pulumi.Input<String> s3OutputLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      's3OutputLocation': s3OutputLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      s3OutputLocation: pulumi.decodeInput(
        map['s3OutputLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
