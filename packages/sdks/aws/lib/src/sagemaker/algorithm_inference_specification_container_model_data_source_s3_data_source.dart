// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_inference_specification_container_model_data_source_s3_data_source_hub_access_config.dart';
import 'algorithm_inference_specification_container_model_data_source_s3_data_source_model_access_config.dart';

class const AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSource({
  required final pulumi.Input<String> compressionType,
  final pulumi.Input<String?>? etag,
  final pulumi.Input<
    AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSourceHubAccessConfig?
  >?
  hubAccessConfig,

  /// ETag of the manifest file.
  final pulumi.Input<String?>? manifestEtag,

  /// S3 or HTTPS URI of the manifest file.
  final pulumi.Input<String?>? manifestS3Uri,
  final pulumi.Input<
    AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSourceModelAccessConfig?
  >?
  modelAccessConfig,
  required final pulumi.Input<String> s3DataType,
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionType': compressionType,
      'etag': ?etag,
      'hubAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSourceHubAccessConfig,
            Map<String, dynamic>
          >(hubAccessConfig, (value) => value.toMap()),
      'manifestEtag': ?manifestEtag,
      'manifestS3Uri': ?manifestS3Uri,
      'modelAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSourceModelAccessConfig,
            Map<String, dynamic>
          >(modelAccessConfig, (value) => value.toMap()),
      's3DataType': s3DataType,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionType: pulumi.decodeInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      hubAccessConfig: pulumi.decodeOptionalObjectInput(
        map['hubAccessConfig'],
        AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSourceHubAccessConfig
            .fromMap,
      ),
      manifestEtag: pulumi.decodeOptionalInput(
        map['manifestEtag'],
        pulumi.decodeString,
      ),
      manifestS3Uri: pulumi.decodeOptionalInput(
        map['manifestS3Uri'],
        pulumi.decodeString,
      ),
      modelAccessConfig: pulumi.decodeOptionalObjectInput(
        map['modelAccessConfig'],
        AlgorithmInferenceSpecificationContainerModelDataSourceS3DataSourceModelAccessConfig
            .fromMap,
      ),
      s3DataType: pulumi.decodeInput(map['s3DataType'], pulumi.decodeString),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
