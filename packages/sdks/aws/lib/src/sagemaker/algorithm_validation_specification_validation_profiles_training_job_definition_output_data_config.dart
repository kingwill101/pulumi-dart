// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionOutputDataConfig({
  /// Compression type for the output data. Allowed values are: `None` and `GZIP`.
  final pulumi.Input<String?>? compressionType,

  /// KMS key ID used to encrypt output data.
  final pulumi.Input<String?>? kmsKeyId,

  /// S3 or HTTPS URI where output data is stored.
  required final pulumi.Input<String> s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionType': ?compressionType,
      'kmsKeyId': ?kmsKeyId,
      's3OutputPath': s3OutputPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      s3OutputPath: pulumi.decodeInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
    );
  }
}
