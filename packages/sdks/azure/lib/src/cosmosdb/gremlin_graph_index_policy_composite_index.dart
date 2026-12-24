// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gremlin_graph_index_policy_composite_index_index.dart';

class const GremlinGraphIndexPolicyCompositeIndex({
  /// One or more `index` blocks as defined below.
  required final pulumi.Input<List<GremlinGraphIndexPolicyCompositeIndexIndex>>
  indices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indices':
          pulumi.Input.mapInputValue<
            List<GremlinGraphIndexPolicyCompositeIndexIndex>,
            List<Map<String, dynamic>>
          >(
            indices,
            (value) =>
                pulumi.Input.encodeList<
                  GremlinGraphIndexPolicyCompositeIndexIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indices: pulumi.decodeInput(
        map['indices'],
        (value) => pulumi.decodeObjectList(
          value,
          GremlinGraphIndexPolicyCompositeIndexIndex.fromMap,
        ),
      ),
    );
  }
}
