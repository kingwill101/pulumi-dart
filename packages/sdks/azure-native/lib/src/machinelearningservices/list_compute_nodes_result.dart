// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_compute_node_information_response.dart';

/// Result data returned by listComputeNodes.
class const ListComputeNodesResult({
  /// The continuation token.
  final String? nextLink,

  /// The collection of returned AmlCompute nodes details.
  final List<AmlComputeNodeInformationResponse>? nodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'nodes': ?switch (nodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AmlComputeNodeInformationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      nodes: pulumi.decodeOptional(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          AmlComputeNodeInformationResponse.fromMap,
        ),
      ),
    );
  }
}
