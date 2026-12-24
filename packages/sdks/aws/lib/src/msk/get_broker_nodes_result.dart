// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_broker_nodes_node_info_list.dart';

/// Result data returned by getBrokerNodes.
class const GetBrokerNodesResult({
  final String? clusterArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of MSK Broker Nodes, sorted by broker ID in ascending order. See `nodeInfoList` Block for details.
  final List<GetBrokerNodesNodeInfoList>? nodeInfoLists,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': ?clusterArn,
      'id': ?id,
      'nodeInfoLists': ?switch (nodeInfoLists) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBrokerNodesNodeInfoList,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeOptional(map['clusterArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nodeInfoLists: pulumi.decodeOptional(
        map['nodeInfoLists'],
        (value) =>
            pulumi.decodeObjectList(value, GetBrokerNodesNodeInfoList.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
