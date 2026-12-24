// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchDeploymentRolloutDisruptionBudget({
  /// Specifies a fixed value.
  final pulumi.Input<int?>? fixed,

  /// Specifies the relative value defined as a percentage, which will be multiplied by a reference value.
  final pulumi.Input<int?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixed': ?fixed, 'percentage': ?percentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixed: pulumi.decodeOptionalInput(map['fixed'], pulumi.decodeInt),
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
