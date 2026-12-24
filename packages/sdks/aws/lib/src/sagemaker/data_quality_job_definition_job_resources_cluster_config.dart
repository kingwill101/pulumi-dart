// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataQualityJobDefinitionJobResourcesClusterConfig({
  /// The number of ML compute instances to use in the model monitoring job. For distributed processing jobs, specify a value greater than 1.
  required final pulumi.Input<int> instanceCount,

  /// The ML compute instance type for the processing job.
  required final pulumi.Input<String> instanceType,

  /// KMS key that Amazon SageMaker AI uses to encrypt data on the storage volume attached to the ML compute instance(s) that run the model monitoring job.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// The size of the ML storage volume, in gigabytes, that you want to provision. You must specify sufficient ML storage for your scenario.
  required final pulumi.Input<int> volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'instanceType': instanceType,
      'volumeKmsKeyId': ?volumeKmsKeyId,
      'volumeSizeInGb': volumeSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      volumeKmsKeyId: pulumi.decodeOptionalInput(
        map['volumeKmsKeyId'],
        pulumi.decodeString,
      ),
      volumeSizeInGb: pulumi.decodeInput(
        map['volumeSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
