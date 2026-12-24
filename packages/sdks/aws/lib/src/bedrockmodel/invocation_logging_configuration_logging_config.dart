// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_logging_configuration_logging_config_cloudwatch_config.dart';
import 'invocation_logging_configuration_logging_config_s3_config.dart';

class const InvocationLoggingConfigurationLoggingConfig({
  /// CloudWatch logging configuration. See `cloudwatchConfig` Block for details.
  final pulumi.Input<
    InvocationLoggingConfigurationLoggingConfigCloudwatchConfig?
  >?
  cloudwatchConfig,

  /// Whether to include embeddings data in the log delivery. Defaults to `true`.
  final pulumi.Input<bool?>? embeddingDataDeliveryEnabled,

  /// Whether to include image data in the log delivery. Defaults to `true`.
  final pulumi.Input<bool?>? imageDataDeliveryEnabled,

  /// S3 configuration for storing log data. See `s3Config` Block for details.
  final pulumi.Input<InvocationLoggingConfigurationLoggingConfigS3Config?>?
  s3Config,

  /// Whether to include text data in the log delivery. Defaults to `true`.
  final pulumi.Input<bool?>? textDataDeliveryEnabled,

  /// Whether to include video data in the log delivery. Defaults to `true`.
  final pulumi.Input<bool?>? videoDataDeliveryEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationLoggingConfigurationLoggingConfigCloudwatchConfig,
            Map<String, dynamic>
          >(cloudwatchConfig, (value) => value.toMap()),
      'embeddingDataDeliveryEnabled': ?embeddingDataDeliveryEnabled,
      'imageDataDeliveryEnabled': ?imageDataDeliveryEnabled,
      's3Config':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationLoggingConfigurationLoggingConfigS3Config,
            Map<String, dynamic>
          >(s3Config, (value) => value.toMap()),
      'textDataDeliveryEnabled': ?textDataDeliveryEnabled,
      'videoDataDeliveryEnabled': ?videoDataDeliveryEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchConfig: pulumi.decodeOptionalObjectInput(
        map['cloudwatchConfig'],
        InvocationLoggingConfigurationLoggingConfigCloudwatchConfig.fromMap,
      ),
      embeddingDataDeliveryEnabled: pulumi.decodeOptionalInput(
        map['embeddingDataDeliveryEnabled'],
        pulumi.decodeBool,
      ),
      imageDataDeliveryEnabled: pulumi.decodeOptionalInput(
        map['imageDataDeliveryEnabled'],
        pulumi.decodeBool,
      ),
      s3Config: pulumi.decodeOptionalObjectInput(
        map['s3Config'],
        InvocationLoggingConfigurationLoggingConfigS3Config.fromMap,
      ),
      textDataDeliveryEnabled: pulumi.decodeOptionalInput(
        map['textDataDeliveryEnabled'],
        pulumi.decodeBool,
      ),
      videoDataDeliveryEnabled: pulumi.decodeOptionalInput(
        map['videoDataDeliveryEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
