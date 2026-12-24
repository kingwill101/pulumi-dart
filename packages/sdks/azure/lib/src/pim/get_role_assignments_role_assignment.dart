// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoleAssignmentsRoleAssignment({
  /// The condition that limits the resource the role can be assigned to.
  required final pulumi.Input<String> condition,

  /// The version of the condition.
  required final pulumi.Input<String> conditionVersion,

  /// The ID of the delegated managed identity resource.
  required final pulumi.Input<String> delegatedManagedIdentityResourceId,

  /// The description for this Role Assignment.
  required final pulumi.Input<String> description,

  /// The principal ID to filter the list of Role Assignments against.
  required final pulumi.Input<String> principalId,

  /// The type of the `principalId`.
  required final pulumi.Input<String> principalType,

  /// The ID of the Role Assignment.
  required final pulumi.Input<String> roleAssignmentId,

  /// The name of the Role Assignment.
  required final pulumi.Input<String> roleAssignmentName,

  /// The scope of the Role Assignment.
  required final pulumi.Input<String> roleAssignmentScope,

  /// The ID of the Role Definition.
  required final pulumi.Input<String> roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
      'conditionVersion': conditionVersion,
      'delegatedManagedIdentityResourceId': delegatedManagedIdentityResourceId,
      'description': description,
      'principalId': principalId,
      'principalType': principalType,
      'roleAssignmentId': roleAssignmentId,
      'roleAssignmentName': roleAssignmentName,
      'roleAssignmentScope': roleAssignmentScope,
      'roleDefinitionId': roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      conditionVersion: pulumi.decodeInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      delegatedManagedIdentityResourceId: pulumi.decodeInput(
        map['delegatedManagedIdentityResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      roleAssignmentId: pulumi.decodeInput(
        map['roleAssignmentId'],
        pulumi.decodeString,
      ),
      roleAssignmentName: pulumi.decodeInput(
        map['roleAssignmentName'],
        pulumi.decodeString,
      ),
      roleAssignmentScope: pulumi.decodeInput(
        map['roleAssignmentScope'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
