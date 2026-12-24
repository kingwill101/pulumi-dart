// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_script_dag_node_arg.dart';

class const GetScriptDagNode({
  /// Nested configuration an argument or property of a node. Defined below.
  required final pulumi.Input<List<GetScriptDagNodeArg>> args,

  /// Node identifier that is unique within the node's graph.
  required final pulumi.Input<String> id,

  /// Line number of the node.
  final pulumi.Input<int?>? lineNumber,

  /// Type of node this is.
  required final pulumi.Input<String> nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          pulumi.Input.mapInputValue<
            List<GetScriptDagNodeArg>,
            List<Map<String, dynamic>>
          >(
            args,
            (value) =>
                pulumi.Input.encodeList<
                  GetScriptDagNodeArg,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'lineNumber': ?lineNumber,
      'nodeType': nodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeObjectList(value, GetScriptDagNodeArg.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lineNumber: pulumi.decodeOptionalInput(
        map['lineNumber'],
        pulumi.decodeInt,
      ),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
    );
  }
}
