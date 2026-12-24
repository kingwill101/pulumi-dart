// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_source_flow_config_source_connector_properties_s3_s3_input_format_config.dart';

class const FlowSourceFlowConfigSourceConnectorPropertiesS3({
  required final pulumi.Input<String> bucketName,
  required final pulumi.Input<String> bucketPrefix,

  /// When you use Amazon S3 as the source, configuration format that you provide for the flow input data. See the `source_flow_config.source_connector_properties.s3.s3_input_format_config` Block for details.
  final pulumi.Input<
    FlowSourceFlowConfigSourceConnectorPropertiesS3S3InputFormatConfig?
  >?
  s3InputFormatConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': bucketPrefix,
      's3InputFormatConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesS3S3InputFormatConfig,
            Map<String, dynamic>
          >(s3InputFormatConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      s3InputFormatConfig: pulumi.decodeOptionalObjectInput(
        map['s3InputFormatConfig'],
        FlowSourceFlowConfigSourceConnectorPropertiesS3S3InputFormatConfig
            .fromMap,
      ),
    );
  }
}
