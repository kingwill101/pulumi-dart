// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_nodes_response.dart';

/// Job endpoint definition
class const JobServiceResponse({
  /// Url for endpoint.
  final pulumi.Input<String?>? endpoint,

  /// Any error in the service.
  required final pulumi.Input<String> errorMessage,

  /// Endpoint type.
  final pulumi.Input<String?>? jobServiceType,

  /// Nodes that user would like to start the service on.
  /// If Nodes is not set or set to null, the service will only be started on leader node.
  final pulumi.Input<AllNodesResponse?>? nodes,

  /// Port for endpoint.
  final pulumi.Input<int?>? port,

  /// Additional properties to set on the endpoint.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Status of endpoint.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'errorMessage': errorMessage,
      'jobServiceType': ?jobServiceType,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            AllNodesResponse,
            Map<String, dynamic>
          >(nodes, (value) => value.toMap()),
      'port': ?port,
      'properties': ?properties,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      jobServiceType: pulumi.decodeOptionalInput(
        map['jobServiceType'],
        pulumi.decodeString,
      ),
      nodes: pulumi.decodeOptionalObjectInput(
        map['nodes'],
        AllNodesResponse.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
