// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_v1_cluster_selector_term.dart';

/// ClusterSelector
class const PlacementV1ClusterSelector({
  /// ClusterSelectorTerms is a list of cluster selector terms. The terms are `ORed`.
  required final pulumi.Input<List<PlacementV1ClusterSelectorTerm>>
  clusterSelectorTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelectorTerms':
          pulumi.Input.mapInputValue<
            List<PlacementV1ClusterSelectorTerm>,
            List<Map<String, dynamic>>
          >(
            clusterSelectorTerms,
            (value) =>
                pulumi.Input.encodeList<
                  PlacementV1ClusterSelectorTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelectorTerms: pulumi.decodeInput(
        map['clusterSelectorTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          PlacementV1ClusterSelectorTerm.fromMap,
        ),
      ),
    );
  }
}
