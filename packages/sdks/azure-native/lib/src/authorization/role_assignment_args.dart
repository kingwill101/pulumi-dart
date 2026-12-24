// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_role_assignment_args_doc}
/// The set of arguments for RoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_role_assignment_args_doc}
class RoleAssignmentArgs {
  /// The conditions on the role assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  final pulumi.Input<String?>? condition;

  /// Version of the condition. Currently the only accepted value is '2.0'
  final pulumi.Input<String?>? conditionVersion;

  /// Id of the delegated managed identity resource
  final pulumi.Input<String?>? delegatedManagedIdentityResourceId;

  /// Description of role assignment
  final pulumi.Input<String?>? description;

  /// The principal ID.
  final pulumi.Input<String> principalId;

  /// The principal type of the assigned principal ID.
  final pulumi.Input<dynamic>? principalType;

  /// The name of the role assignment. It can be any valid GUID.
  final pulumi.Input<String?>? roleAssignmentName;

  /// The role definition ID.
  final pulumi.Input<String> roleDefinitionId;

  /// The fully qualified Azure Resource manager identifier of the resource.
  final pulumi.Input<String> scope;

  /// Creates a new [RoleAssignmentArgs].
  /// [condition] The conditions on the role assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  /// [conditionVersion] Version of the condition. Currently the only accepted value is '2.0'
  /// [delegatedManagedIdentityResourceId] Id of the delegated managed identity resource
  /// [description] Description of role assignment
  /// [principalId] The principal ID.
  /// [principalType] The principal type of the assigned principal ID.
  /// [roleAssignmentName] The name of the role assignment. It can be any valid GUID.
  /// [roleDefinitionId] The role definition ID.
  /// [scope] The fully qualified Azure Resource manager identifier of the resource.
  new({
    this.condition,
    this.conditionVersion,
    this.delegatedManagedIdentityResourceId,
    this.description,
    required this.principalId,
    pulumi.Input<dynamic>? principalType,
    this.roleAssignmentName,
    required this.roleDefinitionId,
    required this.scope,
  }) : principalType = principalType ?? pulumi.Input.fromValue('User');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'delegatedManagedIdentityResourceId': ?delegatedManagedIdentityResourceId,
      'description': ?description,
      'principalId': principalId,
      'principalType': ?principalType,
      'roleAssignmentName': ?roleAssignmentName,
      'roleDefinitionId': roleDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      conditionVersion: pulumi.decodeOptionalInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      delegatedManagedIdentityResourceId: pulumi.decodeOptionalInput(
        map['delegatedManagedIdentityResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        (value) => value,
      ),
      roleAssignmentName: pulumi.decodeOptionalInput(
        map['roleAssignmentName'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
