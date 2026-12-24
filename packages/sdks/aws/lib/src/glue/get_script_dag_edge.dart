// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetScriptDagEdge({
  /// ID of the node at which the edge starts.
  required final pulumi.Input<String> source,

  /// ID of the node at which the edge ends.
  required final pulumi.Input<String> target,

  /// Target of the edge.
  final pulumi.Input<String?>? targetParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source': source,
      'target': target,
      'targetParameter': ?targetParameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      targetParameter: pulumi.decodeOptionalInput(
        map['targetParameter'],
        pulumi.decodeString,
      ),
    );
  }
}
