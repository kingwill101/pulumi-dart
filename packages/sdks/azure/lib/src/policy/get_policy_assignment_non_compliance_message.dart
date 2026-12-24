// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPolicyAssignmentNonComplianceMessage({
  /// The non-compliance message text.
  required final pulumi.Input<String> content,

  /// The ID of the Policy Definition that the non-compliance message applies to.
  required final pulumi.Input<String> policyDefinitionReferenceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'policyDefinitionReferenceId': policyDefinitionReferenceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      policyDefinitionReferenceId: pulumi.decodeInput(
        map['policyDefinitionReferenceId'],
        pulumi.decodeString,
      ),
    );
  }
}
