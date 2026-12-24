// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationProductionVariantCoreDumpConfig({
  /// S3 bucket to send the core dump to.
  required final pulumi.Input<String> destinationS3Uri,

  /// KMS key that SageMaker AI uses to encrypt the core dump data at rest using S3 server-side encryption.
  final pulumi.Input<String?>? kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationS3Uri': destinationS3Uri,
      'kmsKeyId': ?kmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationS3Uri: pulumi.decodeInput(
        map['destinationS3Uri'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
