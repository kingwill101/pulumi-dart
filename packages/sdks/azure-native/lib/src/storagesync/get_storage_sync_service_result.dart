// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStorageSyncService.
class const GetStorageSyncServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// Incoming Traffic Policy
  final String? incomingTrafficPolicy,

  /// Resource Last Operation Name
  final String? lastOperationName,

  /// StorageSyncService lastWorkflowId
  final String? lastWorkflowId,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// List of private endpoint connection associated with the specified storage sync service
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// StorageSyncService Provisioning State
  final String? provisioningState,

  /// Storage Sync service status.
  final int? storageSyncServiceStatus,

  /// Storage Sync service Uid
  final String? storageSyncServiceUid,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Use Identity authorization when customer have finished setup RBAC permissions.
  final bool? useIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'incomingTrafficPolicy': ?incomingTrafficPolicy,
      'lastOperationName': ?lastOperationName,
      'lastWorkflowId': ?lastWorkflowId,
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'storageSyncServiceStatus': ?storageSyncServiceStatus,
      'storageSyncServiceUid': ?storageSyncServiceUid,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'useIdentity': ?useIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      incomingTrafficPolicy: pulumi.decodeOptional(
        map['incomingTrafficPolicy'],
        pulumi.decodeString,
      ),
      lastOperationName: pulumi.decodeOptional(
        map['lastOperationName'],
        pulumi.decodeString,
      ),
      lastWorkflowId: pulumi.decodeOptional(
        map['lastWorkflowId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageSyncServiceStatus: pulumi.decodeOptional(
        map['storageSyncServiceStatus'],
        pulumi.decodeInt,
      ),
      storageSyncServiceUid: pulumi.decodeOptional(
        map['storageSyncServiceUid'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useIdentity: pulumi.decodeOptional(map['useIdentity'], pulumi.decodeBool),
    );
  }
}
