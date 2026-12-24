// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolverS3OutputFormatConfigAggregationConfig({
  /// Whether Amazon AppFlow aggregates the flow records into a single file, or leaves them unaggregated. Valid values are `None` and `SingleFile`.
  final pulumi.Input<String?>? aggregationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aggregationType': ?aggregationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationType: pulumi.decodeOptionalInput(
        map['aggregationType'],
        pulumi.decodeString,
      ),
    );
  }
}
