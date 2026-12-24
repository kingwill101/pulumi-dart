// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_selector_term_response.dart';

/// ClusterSelector
class const ClusterSelectorResponse({
  /// ClusterSelectorTerms is a list of cluster selector terms. The terms are `ORed`.
  required final pulumi.Input<List<ClusterSelectorTermResponse>>
  clusterSelectorTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelectorTerms':
          pulumi.Input.mapInputValue<
            List<ClusterSelectorTermResponse>,
            List<Map<String, dynamic>>
          >(
            clusterSelectorTerms,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterSelectorTermResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelectorTerms: pulumi.decodeInput(
        map['clusterSelectorTerms'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterSelectorTermResponse.fromMap),
      ),
    );
  }
}
