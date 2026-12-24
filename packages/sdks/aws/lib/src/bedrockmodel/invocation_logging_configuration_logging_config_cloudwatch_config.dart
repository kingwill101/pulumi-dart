// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_logging_configuration_logging_config_cloudwatch_config_large_data_delivery_s3_config.dart';

class const InvocationLoggingConfigurationLoggingConfigCloudwatchConfig({
  /// S3 configuration for delivering a large amount of data. See `largeDataDeliveryS3Config` Block for details.
  final pulumi.Input<
    InvocationLoggingConfigurationLoggingConfigCloudwatchConfigLargeDataDeliveryS3Config?
  >?
  largeDataDeliveryS3Config,

  /// Log group name.
  required final pulumi.Input<String> logGroupName,

  /// Role ARN.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'largeDataDeliveryS3Config':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationLoggingConfigurationLoggingConfigCloudwatchConfigLargeDataDeliveryS3Config,
            Map<String, dynamic>
          >(largeDataDeliveryS3Config, (value) => value.toMap()),
      'logGroupName': logGroupName,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      largeDataDeliveryS3Config: pulumi.decodeOptionalObjectInput(
        map['largeDataDeliveryS3Config'],
        InvocationLoggingConfigurationLoggingConfigCloudwatchConfigLargeDataDeliveryS3Config
            .fromMap,
      ),
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
