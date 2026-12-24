// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWorkspaceManagerMember.
class const GetWorkspaceManagerMemberResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Etag.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Fully qualified resource ID of the target Sentinel workspace joining the given Sentinel workspace manager
  final String? targetWorkspaceResourceId,

  /// Tenant id of the target Sentinel workspace joining the given Sentinel workspace manager
  final String? targetWorkspaceTenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'targetWorkspaceResourceId': ?targetWorkspaceResourceId,
      'targetWorkspaceTenantId': ?targetWorkspaceTenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetWorkspaceResourceId: pulumi.decodeOptional(
        map['targetWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      targetWorkspaceTenantId: pulumi.decodeOptional(
        map['targetWorkspaceTenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
