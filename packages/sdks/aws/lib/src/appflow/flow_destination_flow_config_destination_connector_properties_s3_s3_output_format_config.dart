// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_s3_s3_output_format_config_aggregation_config.dart';
import 'flow_destination_flow_config_destination_connector_properties_s3_s3_output_format_config_prefix_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfig({
  /// Aggregation settings that you can use to customize the output format of your flow data. See the `destination_flow_config.destination_connector_properties.upsolver.s3_output_format_config.aggregation_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigAggregationConfig?
  >?
  aggregationConfig,

  /// File type that Amazon AppFlow places in the Upsolver Amazon S3 bucket. Valid values are `CSV`, `JSON`, and `PARQUET`.
  final pulumi.Input<String?>? fileType,

  /// Prefix that Amazon AppFlow applies to the folder name in the Amazon S3 bucket. See the `destination_flow_config.destination_connector_properties.upsolver.s3_output_format_config.prefix_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigPrefixConfig?
  >?
  prefixConfig,

  /// Whether to preserve the data types from the source system. Only valid for the `PARQUET` file type.
  final pulumi.Input<bool?>? preserveSourceDataTyping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigAggregationConfig,
            Map<String, dynamic>
          >(aggregationConfig, (value) => value.toMap()),
      'fileType': ?fileType,
      'prefixConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigPrefixConfig,
            Map<String, dynamic>
          >(prefixConfig, (value) => value.toMap()),
      'preserveSourceDataTyping': ?preserveSourceDataTyping,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationConfig: pulumi.decodeOptionalObjectInput(
        map['aggregationConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigAggregationConfig
            .fromMap,
      ),
      fileType: pulumi.decodeOptionalInput(
        map['fileType'],
        pulumi.decodeString,
      ),
      prefixConfig: pulumi.decodeOptionalObjectInput(
        map['prefixConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigPrefixConfig
            .fromMap,
      ),
      preserveSourceDataTyping: pulumi.decodeOptionalInput(
        map['preserveSourceDataTyping'],
        pulumi.decodeBool,
      ),
    );
  }
}
