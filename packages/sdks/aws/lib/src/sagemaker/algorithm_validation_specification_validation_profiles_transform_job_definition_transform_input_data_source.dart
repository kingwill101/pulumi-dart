// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_transform_job_definition_transform_input_data_source_s3_data_source.dart';

class const AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSource({
  /// S3-backed training data source. See Training S3 Data Source.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSourceS3DataSource
  >
  s3DataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3DataSource':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSourceS3DataSource,
            Map<String, dynamic>
          >(s3DataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3DataSource: pulumi.decodeObjectInput(
        map['s3DataSource'],
        AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInputDataSourceS3DataSource
            .fromMap,
      ),
    );
  }
}
