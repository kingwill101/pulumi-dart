// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_upsolver_s3_output_format_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolver({
  required final pulumi.Input<String> bucketName,
  final pulumi.Input<String?>? bucketPrefix,

  /// Configuration that determines how Amazon AppFlow formats the flow output data when Upsolver is used as the destination. See the `destination_flow_config.destination_connector_properties.upsolver.s3_output_format_config` Block for details.
  required final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolverS3OutputFormatConfig
  >
  s3OutputFormatConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': ?bucketPrefix,
      's3OutputFormatConfig':
          pulumi.Input.mapInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolverS3OutputFormatConfig,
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
      s3OutputFormatConfig: pulumi.decodeObjectInput(
        map['s3OutputFormatConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolverS3OutputFormatConfig
            .fromMap,
      ),
    );
  }
}
