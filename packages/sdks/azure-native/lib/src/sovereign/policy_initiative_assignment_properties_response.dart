// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of assigned policy initiatives.
class const PolicyInitiativeAssignmentPropertiesResponse({
  /// The parameters of the assigned policy initiative.
  required final pulumi.Input<dynamic> assignmentParameters,

  /// The fully qualified id of the policy initiative.
  required final pulumi.Input<String> policyInitiativeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentParameters': assignmentParameters,
      'policyInitiativeId': policyInitiativeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentParameters: pulumi.decodeInput(
        map['assignmentParameters'],
        (value) => value,
      ),
      policyInitiativeId: pulumi.decodeInput(
        map['policyInitiativeId'],
        pulumi.decodeString,
      ),
    );
  }
}
