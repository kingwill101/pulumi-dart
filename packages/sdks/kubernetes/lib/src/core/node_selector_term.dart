// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_selector_requirement.dart';

/// A null or empty node selector term matches no objects. The requirements of them are ANDed. The TopologySelectorTerm type implements a subset of the NodeSelectorTerm.
class const NodeSelectorTerm({
  /// A list of node selector requirements by node's labels.
  final pulumi.Input<List<NodeSelectorRequirement>?>? matchExpressions,

  /// A list of node selector requirements by node's fields.
  final pulumi.Input<List<NodeSelectorRequirement>?>? matchFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeSelectorRequirement>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  NodeSelectorRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeSelectorRequirement>,
            List<Map<String, dynamic>>
          >(
            matchFields,
            (value) =>
                pulumi.Input.encodeList<
                  NodeSelectorRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchExpressions: pulumi.decodeOptionalInput(
        map['matchExpressions'],
        (value) =>
            pulumi.decodeObjectList(value, NodeSelectorRequirement.fromMap),
      ),
      matchFields: pulumi.decodeOptionalInput(
        map['matchFields'],
        (value) =>
            pulumi.decodeObjectList(value, NodeSelectorRequirement.fromMap),
      ),
    );
  }
}
