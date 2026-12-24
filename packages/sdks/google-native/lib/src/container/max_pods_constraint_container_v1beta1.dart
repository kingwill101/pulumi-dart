// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Constraints applied to pods.
class const MaxPodsConstraintContainerV1beta1({
  /// Constraint enforced on the max num of pods per node.
  final pulumi.Input<String?>? maxPodsPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxPodsPerNode': ?maxPodsPerNode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPodsPerNode: pulumi.decodeOptionalInput(
        map['maxPodsPerNode'],
        pulumi.decodeString,
      ),
    );
  }
}
