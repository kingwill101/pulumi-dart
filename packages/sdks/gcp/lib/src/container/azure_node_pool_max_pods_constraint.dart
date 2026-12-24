// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureNodePoolMaxPodsConstraint({
  /// The maximum number of pods to schedule on a single node.
  ///
  /// - - -
  required final pulumi.Input<int> maxPodsPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxPodsPerNode': maxPodsPerNode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPodsPerNode: pulumi.decodeInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
    );
  }
}
