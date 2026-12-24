// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_container_indexing_policy_composite_index_index.dart';

class const SqlContainerIndexingPolicyCompositeIndex({
  /// One or more `index` blocks as defined below.
  required final pulumi.Input<
    List<SqlContainerIndexingPolicyCompositeIndexIndex>
  >
  indices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indices':
          pulumi.Input.mapInputValue<
            List<SqlContainerIndexingPolicyCompositeIndexIndex>,
            List<Map<String, dynamic>>
          >(
            indices,
            (value) =>
                pulumi.Input.encodeList<
                  SqlContainerIndexingPolicyCompositeIndexIndex,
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
          SqlContainerIndexingPolicyCompositeIndexIndex.fromMap,
        ),
      ),
    );
  }
}
