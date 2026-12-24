// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_script_dag_edge.dart';
import 'get_script_dag_node.dart';

/// {@template pulumi_glue_get_script_get_script_args_doc}
/// Arguments for getScript.
/// {@endtemplate}
/// {@macro pulumi_glue_get_script_get_script_args_doc}
class const GetScriptArgs({
  /// List of the edges in the DAG. Defined below.
  required final pulumi.Input<List<GetScriptDagEdge>> dagEdges,

  /// List of the nodes in the DAG. Defined below.
  required final pulumi.Input<List<GetScriptDagNode>> dagNodes,

  /// Programming language of the resulting code from the DAG. Defaults to `PYTHON`. Valid values are `PYTHON` and `SCALA`.
  final pulumi.Input<String?>? language,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dagEdges':
          pulumi.Input.mapInputValue<
            List<GetScriptDagEdge>,
            List<Map<String, dynamic>>
          >(
            dagEdges,
            (value) =>
                pulumi.Input.encodeList<GetScriptDagEdge, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dagNodes':
          pulumi.Input.mapInputValue<
            List<GetScriptDagNode>,
            List<Map<String, dynamic>>
          >(
            dagNodes,
            (value) =>
                pulumi.Input.encodeList<GetScriptDagNode, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'language': ?language,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dagEdges: pulumi.decodeInput(
        map['dagEdges'],
        (value) => pulumi.decodeObjectList(value, GetScriptDagEdge.fromMap),
      ),
      dagNodes: pulumi.decodeInput(
        map['dagNodes'],
        (value) => pulumi.decodeObjectList(value, GetScriptDagNode.fromMap),
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
