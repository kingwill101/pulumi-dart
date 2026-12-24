// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_script_dag_edge.dart';
import 'get_script_dag_node.dart';

/// Result data returned by getScript.
class const GetScriptResult({
  final List<GetScriptDagEdge>? dagEdges,
  final List<GetScriptDagNode>? dagNodes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? language,

  /// Python script generated from the DAG when the `language` argument is set to `PYTHON`.
  final String? pythonScript,
  final String? region,

  /// Scala code generated from the DAG when the `language` argument is set to `SCALA`.
  final String? scalaCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dagEdges': ?switch (dagEdges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetScriptDagEdge, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dagNodes': ?switch (dagNodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetScriptDagNode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'language': ?language,
      'pythonScript': ?pythonScript,
      'region': ?region,
      'scalaCode': ?scalaCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dagEdges: pulumi.decodeOptional(
        map['dagEdges'],
        (value) => pulumi.decodeObjectList(value, GetScriptDagEdge.fromMap),
      ),
      dagNodes: pulumi.decodeOptional(
        map['dagNodes'],
        (value) => pulumi.decodeObjectList(value, GetScriptDagNode.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      language: pulumi.decodeOptional(map['language'], pulumi.decodeString),
      pythonScript: pulumi.decodeOptional(
        map['pythonScript'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      scalaCode: pulumi.decodeOptional(map['scalaCode'], pulumi.decodeString),
    );
  }
}
