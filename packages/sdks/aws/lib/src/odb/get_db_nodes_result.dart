// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_nodes_db_node.dart';

/// Result data returned by getDbNodes.
class const GetDbNodesResult({
  final String? cloudVmClusterId,

  /// List of DB nodes along with their properties.
  final List<GetDbNodesDbNode>? dbNodes,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudVmClusterId': ?cloudVmClusterId,
      'dbNodes': ?switch (dbNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDbNodesDbNode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudVmClusterId: pulumi.decodeOptional(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
      dbNodes: pulumi.decodeOptional(
        map['dbNodes'],
        (value) => pulumi.decodeObjectList(value, GetDbNodesDbNode.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
