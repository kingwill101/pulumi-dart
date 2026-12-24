// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_nodes_db_node.dart';

/// Result data returned by getDbNodes.
class const GetDbNodesResult({
  final String? cloudVmCluster,
  final List<GetDbNodesDbNode>? dbNodes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudVmCluster': ?cloudVmCluster,
      'dbNodes': ?switch (dbNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDbNodesDbNode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudVmCluster: pulumi.decodeOptional(
        map['cloudVmCluster'],
        pulumi.decodeString,
      ),
      dbNodes: pulumi.decodeOptional(
        map['dbNodes'],
        (value) => pulumi.decodeObjectList(value, GetDbNodesDbNode.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
