// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy assignments created for managing services.
class const PolicyAssignmentPropertiesResponse({
  /// Policy initiative assignment ID.
  required final pulumi.Input<String> policyInitiativeAssignmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyInitiativeAssignmentId': policyInitiativeAssignmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyInitiativeAssignmentId: pulumi.decodeInput(
        map['policyInitiativeAssignmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
