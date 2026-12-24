// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformResources({
  /// Number of transform instances.
  required final pulumi.Input<int> instanceCount,

  /// Transform instance type.
  required final pulumi.Input<String> instanceType,

  /// Transform AMI version.
  final pulumi.Input<String?>? transformAmiVersion,

  /// KMS key ID used to encrypt the transform volume.
  final pulumi.Input<String?>? volumeKmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'instanceType': instanceType,
      'transformAmiVersion': ?transformAmiVersion,
      'volumeKmsKeyId': ?volumeKmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      transformAmiVersion: pulumi.decodeOptionalInput(
        map['transformAmiVersion'],
        pulumi.decodeString,
      ),
      volumeKmsKeyId: pulumi.decodeOptionalInput(
        map['volumeKmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
