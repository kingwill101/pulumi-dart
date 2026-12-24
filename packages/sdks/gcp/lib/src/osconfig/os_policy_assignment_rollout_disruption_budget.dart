// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OsPolicyAssignmentRolloutDisruptionBudget({
  /// Specifies a fixed value.
  final pulumi.Input<int?>? fixed,

  /// Specifies the relative value defined as a percentage,
  /// which will be multiplied by a reference value.
  ///
  /// --------------------------------------------------------------------------------
  final pulumi.Input<int?>? percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixed': ?fixed, 'percent': ?percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixed: pulumi.decodeOptionalInput(map['fixed'], pulumi.decodeInt),
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
    );
  }
}
