// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getKustoPoolDatabasePrincipalAssignment.
class const GetKustoPoolDatabasePrincipalAssignmentResult({
  /// The service principal object id in AAD (Azure active directory)
  final String? aadObjectId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The principal ID assigned to the database principal. It can be a user email, application ID, or security group name.
  final String? principalId,

  /// The principal name
  final String? principalName,

  /// Principal type.
  final String? principalType,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// Database principal role.
  final String? role,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tenant id of the principal
  final String? tenantId,

  /// The tenant name of the principal
  final String? tenantName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadObjectId': ?aadObjectId,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'principalId': ?principalId,
      'principalName': ?principalName,
      'principalType': ?principalType,
      'provisioningState': ?provisioningState,
      'role': ?role,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'tenantName': ?tenantName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadObjectId: pulumi.decodeOptional(
        map['aadObjectId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalName: pulumi.decodeOptional(
        map['principalName'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptional(
        map['principalType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      tenantName: pulumi.decodeOptional(map['tenantName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
