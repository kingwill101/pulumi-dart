// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCassandraResourceCassandraRoleDefinition.
class const GetCassandraResourceCassandraRoleDefinitionResult({
  /// A set of fully qualified Scopes at or below which Cassandra Role Assignments may be created using this Role Definition. This will allow application of this Role Definition on the entire database account or any underlying Database / Collection. Must have at least one element. Scopes higher than Database account are not enforceable as assignable Scopes. Note that resources referenced in assignable Scopes need not exist.
  final List<String>? assignableScopes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The set of operations allowed through this Role Definition.
  final List<PermissionResponse>? permissions,

  /// A user-friendly name for the Role Definition. Must be unique for the database account.
  final String? roleName,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignableScopes': ?assignableScopes,
      'azureApiVersion': ?azureApiVersion,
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
      'systemData': ?systemData?.toMap(),
      'type': ?type,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, PermissionResponse.fromMap),
      ),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
