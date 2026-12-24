// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_transform_job_definition_transform_input_data_source.dart';

class const AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInput({
  /// Compression type of the input data. Allowed values are: `None` and `Gzip`.
  final pulumi.Input<String?>? compressionType,

  /// MIME type of the input data.
  final pulumi.Input<String?>? contentType,

  /// Data source for the transform job. See Transform Job Data Source.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSource
  >
  dataSource,

  /// Method used to split the transform input. Allowed values are: `None`, `Line`, `RecordIO`, and `TFRecord`.
  final pulumi.Input<String?>? splitType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionType': ?compressionType,
      'contentType': ?contentType,
      'dataSource':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSource,
            Map<String, dynamic>
          >(dataSource, (value) => value.toMap()),
      'splitType': ?splitType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeObjectInput(
        map['dataSource'],
        AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSource
            .fromMap,
      ),
      splitType: pulumi.decodeOptionalInput(
        map['splitType'],
        pulumi.decodeString,
      ),
    );
  }
}
