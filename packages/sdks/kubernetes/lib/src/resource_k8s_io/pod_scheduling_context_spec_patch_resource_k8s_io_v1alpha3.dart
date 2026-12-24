// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PodSchedulingContextSpec describes where resources for the Pod are needed.
class const PodSchedulingContextSpecPatchResourceK8sIoV1alpha3({
  /// PotentialNodes lists nodes where the Pod might be able to run.
  ///
  /// The size of this field is limited to 128. This is large enough for many clusters. Larger clusters may need more attempts to find a node that suits all pending resources. This may get increased in the future, but not reduced.
  final pulumi.Input<List<String>?>? potentialNodes,

  /// SelectedNode is the node for which allocation of ResourceClaims that are referenced by the Pod and that use "WaitForFirstConsumer" allocation is to be attempted.
  final pulumi.Input<String?>? selectedNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'potentialNodes': ?potentialNodes,
      'selectedNode': ?selectedNode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      potentialNodes: pulumi.decodeOptionalInput(
        map['potentialNodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectedNode: pulumi.decodeOptionalInput(
        map['selectedNode'],
        pulumi.decodeString,
      ),
    );
  }
}
