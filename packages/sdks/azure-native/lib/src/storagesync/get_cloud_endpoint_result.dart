// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_endpoint_change_enumeration_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCloudEndpoint.
class const GetCloudEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure file share name
  final String? azureFileShareName,

  /// Backup Enabled
  final String? backupEnabled,

  /// Cloud endpoint change enumeration status
  final CloudEndpointChangeEnumerationStatusResponse? changeEnumerationStatus,

  /// Friendly Name
  final String? friendlyName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Resource Last Operation Name
  final String? lastOperationName,

  /// CloudEndpoint lastWorkflowId
  final String? lastWorkflowId,

  /// The name of the resource
  final String? name,

  /// Partnership Id
  final String? partnershipId,

  /// CloudEndpoint Provisioning State
  final String? provisioningState,

  /// Storage Account Resource Id
  final String? storageAccountResourceId,

  /// Storage Account Tenant Id
  final String? storageAccountTenantId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureFileShareName': ?azureFileShareName,
      'backupEnabled': ?backupEnabled,
      'changeEnumerationStatus': ?changeEnumerationStatus?.toMap(),
      'friendlyName': ?friendlyName,
      'id': ?id,
      'lastOperationName': ?lastOperationName,
      'lastWorkflowId': ?lastWorkflowId,
      'name': ?name,
      'partnershipId': ?partnershipId,
      'provisioningState': ?provisioningState,
      'storageAccountResourceId': ?storageAccountResourceId,
      'storageAccountTenantId': ?storageAccountTenantId,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureFileShareName: pulumi.decodeOptional(
        map['azureFileShareName'],
        pulumi.decodeString,
      ),
      backupEnabled: pulumi.decodeOptional(
        map['backupEnabled'],
        pulumi.decodeString,
      ),
      changeEnumerationStatus: pulumi.decodeNullableObject(
        map['changeEnumerationStatus'],
        CloudEndpointChangeEnumerationStatusResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastOperationName: pulumi.decodeOptional(
        map['lastOperationName'],
        pulumi.decodeString,
      ),
      lastWorkflowId: pulumi.decodeOptional(
        map['lastWorkflowId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnershipId: pulumi.decodeOptional(
        map['partnershipId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptional(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
      storageAccountTenantId: pulumi.decodeOptional(
        map['storageAccountTenantId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
