// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDestinationFlowConfigDestinationConnectorPropertiesS3S3OutputFormatConfigAggregationConfig({
  /// Whether Amazon AppFlow aggregates the flow records into a single file, or leaves them unaggregated. Valid values are `None` and `SingleFile`.
  final pulumi.Input<String?>? aggregationType,

  /// Desired file size, in MB, for each output file that Amazon AppFlow writes to the flow destination.
  final pulumi.Input<int?>? targetFileSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationType': ?aggregationType,
      'targetFileSize': ?targetFileSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationType: pulumi.decodeOptionalInput(
        map['aggregationType'],
        pulumi.decodeString,
      ),
      targetFileSize: pulumi.decodeOptionalInput(
        map['targetFileSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
