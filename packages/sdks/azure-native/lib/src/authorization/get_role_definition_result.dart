// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoleDefinition.
class const GetRoleDefinitionResult({
  /// Role definition assignable scopes.
  final List<String>? assignableScopes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Id of the user who created the assignment
  final String? createdBy,

  /// Time it was created
  final String? createdOn,

  /// The role definition description.
  final String? description,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Role definition permissions.
  final List<PermissionResponse>? permissions,

  /// The role name.
  final String? roleName,

  /// The role type.
  final String? roleType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Id of the user who updated the assignment
  final String? updatedBy,

  /// Time it was updated
  final String? updatedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignableScopes': ?assignableScopes,
      'azureApiVersion': ?azureApiVersion,
      'createdBy': ?createdBy,
      'createdOn': ?createdOn,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PermissionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'roleName': ?roleName,
      'roleType': ?roleType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedBy': ?updatedBy,
      'updatedOn': ?updatedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignableScopes: pulumi.decodeOptional(
        map['assignableScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, PermissionResponse.fromMap),
      ),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
      roleType: pulumi.decodeOptional(map['roleType'], pulumi.decodeString),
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
