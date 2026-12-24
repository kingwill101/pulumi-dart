// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getRoleAssignment.
class GetRoleAssignmentResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The conditions on the role assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  final String? condition;

  /// Version of the condition. Currently the only accepted value is '2.0'
  final String? conditionVersion;

  /// Id of the user who created the assignment
  final String? createdBy;

  /// Time it was created
  final String? createdOn;

  /// Id of the delegated managed identity resource
  final String? delegatedManagedIdentityResourceId;

  /// Description of role assignment
  final String? description;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The name of the resource
  final String? name;

  /// The principal ID.
  final String? principalId;

  /// The principal type of the assigned principal ID.
  final String? principalType;

  /// The role definition ID.
  final String? roleDefinitionId;

  /// The role assignment scope.
  final String? scope;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Id of the user who updated the assignment
  final String? updatedBy;

  /// Time it was updated
  final String? updatedOn;

  /// Creates a new [GetRoleAssignmentResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [condition] The conditions on the role assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  /// [conditionVersion] Version of the condition. Currently the only accepted value is '2.0'
  /// [createdBy] Id of the user who created the assignment
  /// [createdOn] Time it was created
  /// [delegatedManagedIdentityResourceId] Id of the delegated managed identity resource
  /// [description] Description of role assignment
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [name] The name of the resource
  /// [principalId] The principal ID.
  /// [principalType] The principal type of the assigned principal ID.
  /// [roleDefinitionId] The role definition ID.
  /// [scope] The role assignment scope.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [updatedBy] Id of the user who updated the assignment
  /// [updatedOn] Time it was updated
  new({
    this.azureApiVersion,
    this.condition,
    this.conditionVersion,
    this.createdBy,
    this.createdOn,
    this.delegatedManagedIdentityResourceId,
    this.description,
    this.id,
    this.name,
    this.principalId,
    String? principalType,
    this.roleDefinitionId,
    this.scope,
    this.systemData,
    this.type,
    this.updatedBy,
    this.updatedOn,
  }) : principalType = principalType ?? 'User';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'createdBy': ?createdBy,
      'createdOn': ?createdOn,
      'delegatedManagedIdentityResourceId': ?delegatedManagedIdentityResourceId,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'principalId': ?principalId,
      'principalType': ?principalType,
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedBy': ?updatedBy,
      'updatedOn': ?updatedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeOptional(map['condition'], pulumi.decodeString),
      conditionVersion: pulumi.decodeOptional(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      delegatedManagedIdentityResourceId: pulumi.decodeOptional(
        map['delegatedManagedIdentityResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptional(
        map['principalType'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedBy: pulumi.decodeOptional(map['updatedBy'], pulumi.decodeString),
      updatedOn: pulumi.decodeOptional(map['updatedOn'], pulumi.decodeString),
    );
  }
}
