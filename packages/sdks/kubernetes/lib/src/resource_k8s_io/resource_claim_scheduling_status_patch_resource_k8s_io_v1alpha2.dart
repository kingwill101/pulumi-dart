// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceClaimSchedulingStatus contains information about one particular ResourceClaim with "WaitForFirstConsumer" allocation mode.
class const ResourceClaimSchedulingStatusPatchResourceK8sIoV1alpha2({
  /// Name matches the pod.spec.resourceClaims[*].Name field.
  final pulumi.Input<String?>? name,

  /// UnsuitableNodes lists nodes that the ResourceClaim cannot be allocated for.
  ///
  /// The size of this field is limited to 128, the same as for PodSchedulingSpec.PotentialNodes. This may get increased in the future, but not reduced.
  final pulumi.Input<List<String>?>? unsuitableNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'unsuitableNodes': ?unsuitableNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      unsuitableNodes: pulumi.decodeOptionalInput(
        map['unsuitableNodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
