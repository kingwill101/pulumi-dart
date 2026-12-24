// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pod_affinity_term_patch.dart';

/// The weights of all of the matched WeightedPodAffinityTerm fields are added per-node to find the most preferred node(s)
class const WeightedPodAffinityTermPatch({
  /// Required. A pod affinity term, associated with the corresponding weight.
  final pulumi.Input<PodAffinityTermPatch?>? podAffinityTerm,

  /// weight associated with matching the corresponding podAffinityTerm, in the range 1-100.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podAffinityTerm':
          ?pulumi.Input.mapOptionalInputValue<
            PodAffinityTermPatch,
            Map<String, dynamic>
          >(podAffinityTerm, (value) => value.toMap()),
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podAffinityTerm: pulumi.decodeOptionalObjectInput(
        map['podAffinityTerm'],
        PodAffinityTermPatch.fromMap,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
