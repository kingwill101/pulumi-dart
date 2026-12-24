// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource({
  /// The name of the resource (e.g., `cpu`, `memory`, `nvidia.com/gpu`).
  final pulumi.Input<String?>? name,

  /// The weight assigned to the resource for scoring. Must be between `1` and `100`.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'weight': ?weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
