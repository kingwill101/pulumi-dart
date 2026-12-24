// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_job_definition_data_quality_job_output_config_monitoring_outputs_s3_output.dart';

class const DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputs({
  /// The Amazon S3 storage location where the results of a monitoring job are saved. Fields are documented below.
  required final pulumi.Input<
    DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputsS3Output
  >
  s3Output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Output':
          pulumi.Input.mapInputValue<
            DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputsS3Output,
            Map<String, dynamic>
          >(s3Output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Output: pulumi.decodeObjectInput(
        map['s3Output'],
        DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputsS3Output
            .fromMap,
      ),
    );
  }
}
