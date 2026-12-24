// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deny_assignment_permission_response.dart';
import 'deny_assignment_principal_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDenyAssignment.
class const GetDenyAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The conditions on the deny assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  final String? condition,

  /// Version of the condition.
  final String? conditionVersion,

  /// Id of the user who created the assignment
  final String? createdBy,

  /// Time it was created
  final String? createdOn,

  /// The effect of the deny assignment. 'enforced' blocks access, 'audit' logs without blocking.
  final String? denyAssignmentEffect,

  /// The display name of the deny assignment.
  final String? denyAssignmentName,

  /// The description of the deny assignment.
  final String? description,

  /// Determines if the deny assignment applies to child scopes. Default value is false.
  final bool? doNotApplyToChildScopes,

  /// Array of principals to which the deny assignment does not apply.
  final List<DenyAssignmentPrincipalResponse>? excludePrincipals,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Specifies whether this deny assignment was created by Azure and cannot be edited or deleted.
  final bool? isSystemProtected,

  /// The name of the resource
  final String? name,

  /// An array of permissions that are denied by the deny assignment.
  final List<DenyAssignmentPermissionResponse>? permissions,

  /// Array of principals to which the deny assignment applies.
  final List<DenyAssignmentPrincipalResponse>? principals,

  /// The deny assignment scope.
  final String? scope,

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
      'azureApiVersion': ?azureApiVersion,
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'createdBy': ?createdBy,
      'createdOn': ?createdOn,
      'denyAssignmentEffect': ?denyAssignmentEffect,
      'denyAssignmentName': ?denyAssignmentName,
      'description': ?description,
      'doNotApplyToChildScopes': ?doNotApplyToChildScopes,
      'excludePrincipals': ?switch (excludePrincipals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DenyAssignmentPrincipalResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'isSystemProtected': ?isSystemProtected,
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DenyAssignmentPermissionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'principals': ?switch (principals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DenyAssignmentPrincipalResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      denyAssignmentEffect: pulumi.decodeOptional(
        map['denyAssignmentEffect'],
        pulumi.decodeString,
      ),
      denyAssignmentName: pulumi.decodeOptional(
        map['denyAssignmentName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      doNotApplyToChildScopes: pulumi.decodeOptional(
        map['doNotApplyToChildScopes'],
        pulumi.decodeBool,
      ),
      excludePrincipals: pulumi.decodeOptional(
        map['excludePrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          DenyAssignmentPrincipalResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isSystemProtected: pulumi.decodeOptional(
        map['isSystemProtected'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          DenyAssignmentPermissionResponse.fromMap,
        ),
      ),
      principals: pulumi.decodeOptional(
        map['principals'],
        (value) => pulumi.decodeObjectList(
          value,
          DenyAssignmentPrincipalResponse.fromMap,
        ),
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
