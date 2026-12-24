// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_job_definition_data_quality_job_input_batch_transform_input.dart';
import 'data_quality_job_definition_data_quality_job_input_endpoint_input.dart';

class const DataQualityJobDefinitionDataQualityJobInput({
  /// Input object for the batch transform job. Fields are documented below.
  final pulumi.Input<
    DataQualityJobDefinitionDataQualityJobInputBatchTransformInput?
  >?
  batchTransformInput,

  /// Input object for the endpoint. Fields are documented below.
  final pulumi.Input<DataQualityJobDefinitionDataQualityJobInputEndpointInput?>?
  endpointInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchTransformInput':
          ?pulumi.Input.mapOptionalInputValue<
            DataQualityJobDefinitionDataQualityJobInputBatchTransformInput,
            Map<String, dynamic>
          >(batchTransformInput, (value) => value.toMap()),
      'endpointInput':
          ?pulumi.Input.mapOptionalInputValue<
            DataQualityJobDefinitionDataQualityJobInputEndpointInput,
            Map<String, dynamic>
          >(endpointInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchTransformInput: pulumi.decodeOptionalObjectInput(
        map['batchTransformInput'],
        DataQualityJobDefinitionDataQualityJobInputBatchTransformInput.fromMap,
      ),
      endpointInput: pulumi.decodeOptionalObjectInput(
        map['endpointInput'],
        DataQualityJobDefinitionDataQualityJobInputEndpointInput.fromMap,
      ),
    );
  }
}
