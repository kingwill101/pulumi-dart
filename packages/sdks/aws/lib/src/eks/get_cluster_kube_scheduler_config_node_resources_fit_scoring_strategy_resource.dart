// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource({
  /// Name of the cluster.
  required final pulumi.Input<String> name,

  /// The weight assigned to the resource for scoring (1-100).
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'weight': weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
