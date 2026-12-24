// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_labeling_job_algorithms_config_labeling_job_resource_config_vpc_config.dart';

class const LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfig({
  /// ID of the key that Amazon SageMaker uses to encrypt data on the storage volume attached to the ML compute instance(s) that run the training and inference jobs used for automated data labeling.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// VPC that SageMaker jobs, hosted models, and compute resources have access to. Fields are documented below.
  final pulumi.Input<
    LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfigVpcConfig?
  >?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'volumeKmsKeyId': ?volumeKmsKeyId,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfigVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      volumeKmsKeyId: pulumi.decodeOptionalInput(
        map['volumeKmsKeyId'],
        pulumi.decodeString,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        LabelingJobLabelingJobAlgorithmsConfigLabelingJobResourceConfigVpcConfig
            .fromMap,
      ),
    );
  }
}
