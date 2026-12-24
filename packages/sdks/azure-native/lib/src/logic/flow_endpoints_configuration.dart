// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_endpoints.dart';

/// The endpoints configuration.
class const FlowEndpointsConfiguration({
  /// The connector endpoints.
  final pulumi.Input<FlowEndpoints?>? connector,

  /// The workflow endpoints.
  final pulumi.Input<FlowEndpoints?>? workflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connector':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpoints,
            Map<String, dynamic>
          >(connector, (value) => value.toMap()),
      'workflow':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpoints,
            Map<String, dynamic>
          >(workflow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connector: pulumi.decodeOptionalObjectInput(
        map['connector'],
        FlowEndpoints.fromMap,
      ),
      workflow: pulumi.decodeOptionalObjectInput(
        map['workflow'],
        FlowEndpoints.fromMap,
      ),
    );
  }
}
