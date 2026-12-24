// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResourcesClusterConfig({
  /// Number of ML compute instances to use in the model monitoring job.
  required final pulumi.Input<int> instanceCount,

  /// ML compute instance type for the processing job.
  required final pulumi.Input<String> instanceType,

  /// AWS KMS key that Amazon SageMaker AI uses to encrypt data on the storage volume attached to the ML compute instance(s) that run the model monitoring job.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// size of the ML storage volume, in gigabytes, to provision.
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
