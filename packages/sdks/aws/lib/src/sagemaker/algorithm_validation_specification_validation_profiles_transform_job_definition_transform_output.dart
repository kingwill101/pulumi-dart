// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformOutput({
  /// MIME type of the transform output.
  final pulumi.Input<String?>? accept,

  /// Method used to assemble the transform output. Allowed values are: `None` and `Line`.
  final pulumi.Input<String?>? assembleWith,

  /// KMS key ID used to encrypt transform output.
  final pulumi.Input<String?>? kmsKeyId,

  /// S3 or HTTPS URI where transform output is stored.
  required final pulumi.Input<String> s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accept': ?accept,
      'assembleWith': ?assembleWith,
      'kmsKeyId': ?kmsKeyId,
      's3OutputPath': s3OutputPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accept: pulumi.decodeOptionalInput(map['accept'], pulumi.decodeString),
      assembleWith: pulumi.decodeOptionalInput(
        map['assembleWith'],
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
