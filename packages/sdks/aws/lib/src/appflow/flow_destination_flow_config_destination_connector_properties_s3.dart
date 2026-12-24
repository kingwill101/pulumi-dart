// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_s3_s3_output_format_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesS3({
  required final pulumi.Input<String> bucketName,
  final pulumi.Input<String?>? bucketPrefix,

  /// Configuration that determines how Amazon AppFlow formats the flow output data when Upsolver is used as the destination. See the `destination_flow_config.destination_connector_properties.upsolver.s3_output_format_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfig?
  >?
  s3OutputFormatConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': ?bucketPrefix,
      's3OutputFormatConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfig,
            Map<String, dynamic>
          >(s3OutputFormatConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      s3OutputFormatConfig: pulumi.decodeOptionalObjectInput(
        map['s3OutputFormatConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfig
            .fromMap,
      ),
    );
  }
}
