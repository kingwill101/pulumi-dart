// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_selector_term.dart';

/// A node selector represents the union of the results of one or more label queries over a set of nodes; that is, it represents the OR of the selectors represented by the node selector terms.
class const NodeSelector({
  /// Required. A list of node selector terms. The terms are ORed.
  required final pulumi.Input<List<NodeSelectorTerm>> nodeSelectorTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSelectorTerms':
          pulumi.Input.mapInputValue<
            List<NodeSelectorTerm>,
            List<Map<String, dynamic>>
          >(
            nodeSelectorTerms,
            (value) =>
                pulumi.Input.encodeList<NodeSelectorTerm, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSelectorTerms: pulumi.decodeInput(
        map['nodeSelectorTerms'],
        (value) => pulumi.decodeObjectList(value, NodeSelectorTerm.fromMap),
      ),
    );
  }
}
