// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_primary_container_additional_model_data_source_s3_data_source_hub_access_config.dart';
import 'model_primary_container_additional_model_data_source_s3_data_source_model_access_config.dart';

class const ModelPrimaryContainerAdditionalModelDataSourceS3DataSource({
  /// How the model data is prepared. Allowed values are: `None` and `Gzip`.
  required final pulumi.Input<String> compressionType,

  /// Configuration for deploying a model from a SageMaker JumpStart private hub. See Hub Access Config.
  final pulumi.Input<
    ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceHubAccessConfig?
  >?
  hubAccessConfig,

  /// Specifies the access configuration file for the ML model. You can explicitly accept the model end-user license agreement (EULA) within the `modelAccessConfig` configuration block. See Model Access Config.
  final pulumi.Input<
    ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceModelAccessConfig?
  >?
  modelAccessConfig,

  /// Type of model data to deploy. Allowed values are: `S3Object` and `S3Prefix`.
  required final pulumi.Input<String> s3DataType,

  /// The S3 path of model data to deploy.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionType': compressionType,
      'hubAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceHubAccessConfig,
            Map<String, dynamic>
          >(hubAccessConfig, (value) => value.toMap()),
      'modelAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceModelAccessConfig,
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
      hubAccessConfig: pulumi.decodeOptionalObjectInput(
        map['hubAccessConfig'],
        ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceHubAccessConfig
            .fromMap,
      ),
      modelAccessConfig: pulumi.decodeOptionalObjectInput(
        map['modelAccessConfig'],
        ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceModelAccessConfig
            .fromMap,
      ),
      s3DataType: pulumi.decodeInput(map['s3DataType'], pulumi.decodeString),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
