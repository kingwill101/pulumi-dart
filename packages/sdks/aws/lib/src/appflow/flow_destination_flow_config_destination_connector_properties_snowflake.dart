// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_snowflake_error_handling_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflake({
  final pulumi.Input<String?>? bucketPrefix,

  /// Settings that determine how Amazon AppFlow handles an error when placing data in the destination. See the `destination_flow_config.destination_connector_properties.zendesk.error_handling_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflakeErrorHandlingConfig?
  >?
  errorHandlingConfig,

  /// Intermediate bucket that Amazon AppFlow uses when moving data into Amazon Snowflake.
  required final pulumi.Input<String> intermediateBucketName,
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketPrefix': ?bucketPrefix,
      'errorHandlingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflakeErrorHandlingConfig,
            Map<String, dynamic>
          >(errorHandlingConfig, (value) => value.toMap()),
      'intermediateBucketName': intermediateBucketName,
      'object': object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      errorHandlingConfig: pulumi.decodeOptionalObjectInput(
        map['errorHandlingConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflakeErrorHandlingConfig
            .fromMap,
      ),
      intermediateBucketName: pulumi.decodeInput(
        map['intermediateBucketName'],
        pulumi.decodeString,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
