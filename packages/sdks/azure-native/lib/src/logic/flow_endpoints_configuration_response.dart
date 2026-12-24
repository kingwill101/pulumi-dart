// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_endpoints_response.dart';

/// The endpoints configuration.
class const FlowEndpointsConfigurationResponse({
  /// The connector endpoints.
  final pulumi.Input<FlowEndpointsResponse?>? connector,

  /// The workflow endpoints.
  final pulumi.Input<FlowEndpointsResponse?>? workflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connector':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpointsResponse,
            Map<String, dynamic>
          >(connector, (value) => value.toMap()),
      'workflow':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpointsResponse,
            Map<String, dynamic>
          >(workflow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connector: pulumi.decodeOptionalObjectInput(
        map['connector'],
        FlowEndpointsResponse.fromMap,
      ),
      workflow: pulumi.decodeOptionalObjectInput(
        map['workflow'],
        FlowEndpointsResponse.fromMap,
      ),
    );
  }
}
