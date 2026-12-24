// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_job_definition_data_quality_job_output_config_monitoring_outputs.dart';

class const DataQualityJobDefinitionDataQualityJobOutputConfig({
  /// KMS key that Amazon SageMaker AI uses to encrypt the model artifacts at rest using Amazon S3 server-side encryption.
  final pulumi.Input<String?>? kmsKeyId,

  /// Monitoring outputs for monitoring jobs. This is where the output of the periodic monitoring jobs is uploaded. Fields are documented below.
  required final pulumi.Input<
    DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputs
  >
  monitoringOutputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'monitoringOutputs':
          pulumi.Input.mapInputValue<
            DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputs,
            Map<String, dynamic>
          >(monitoringOutputs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      monitoringOutputs: pulumi.decodeObjectInput(
        map['monitoringOutputs'],
        DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputs
            .fromMap,
      ),
    );
  }
}
