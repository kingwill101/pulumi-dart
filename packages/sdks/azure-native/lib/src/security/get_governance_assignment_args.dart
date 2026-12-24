// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_governance_assignment_args_doc}
/// Arguments for getGovernanceAssignment.
/// {@endtemplate}
/// {@macro pulumi_security_get_governance_assignment_args_doc}
class const GetGovernanceAssignmentArgs({
  /// The assessment key of the governance assignment.
  required final pulumi.Input<String> assessmentName,

  /// The governance assignment key.
  required final pulumi.Input<String> assignmentKey,

  /// The scope of the governance assignment.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': assessmentName,
      'assignmentKey': assignmentKey,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      assignmentKey: pulumi.decodeInput(
        map['assignmentKey'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
