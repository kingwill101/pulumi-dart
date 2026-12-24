// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Evaluations of restrictions applied to parent group on this membership.
class const RestrictionEvaluationsCloudidentityV1beta1({
  /// Evaluation of the member restriction applied to this membership. Empty if the user lacks permission to view the restriction evaluation.
  final pulumi.Input<Map<String, dynamic>?>? memberRestrictionEvaluation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberRestrictionEvaluation': ?memberRestrictionEvaluation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberRestrictionEvaluation: pulumi.decodeOptionalInput(
        map['memberRestrictionEvaluation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
