// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pod_affinity_term.dart';

/// The weights of all of the matched WeightedPodAffinityTerm fields are added per-node to find the most preferred node(s)
class const WeightedPodAffinityTerm({
  /// Required. A pod affinity term, associated with the corresponding weight.
  required final pulumi.Input<PodAffinityTerm> podAffinityTerm,

  /// weight associated with matching the corresponding podAffinityTerm, in the range 1-100.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podAffinityTerm':
          pulumi.Input.mapInputValue<PodAffinityTerm, Map<String, dynamic>>(
            podAffinityTerm,
            (value) => value.toMap(),
          ),
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podAffinityTerm: pulumi.decodeObjectInput(
        map['podAffinityTerm'],
        PodAffinityTerm.fromMap,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
