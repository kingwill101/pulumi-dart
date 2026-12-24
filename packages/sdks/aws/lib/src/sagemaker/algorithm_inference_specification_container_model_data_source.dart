// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_inference_specification_container_model_data_source_s3_data_source.dart';

class const AlgorithmInferenceSpecificationContainerModelDataSource({
  /// S3-backed model data source. See Model Data Source S3 Data Source.
  final pulumi.Input<
    AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSource?
  >?
  s3DataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3DataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSource,
            Map<String, dynamic>
          >(s3DataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3DataSource: pulumi.decodeOptionalObjectInput(
        map['s3DataSource'],
        AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSource
            .fromMap,
      ),
    );
  }
}
