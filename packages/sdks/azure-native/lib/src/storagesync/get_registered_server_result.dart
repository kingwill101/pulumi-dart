// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getRegisteredServer.
class const GetRegisteredServerResult({
  /// Server auth type.
  final String? activeAuthType,

  /// Registered Server Agent Version
  final String? agentVersion,

  /// Registered Server Agent Version Expiration Date
  final String? agentVersionExpirationDate,

  /// Registered Server Agent Version Status
  final String? agentVersionStatus,

  /// Server Application Id
  final String? applicationId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Registered Server clusterId
  final String? clusterId,

  /// Registered Server clusterName
  final String? clusterName,

  /// Resource discoveryEndpointUri
  final String? discoveryEndpointUri,

  /// Friendly Name
  final String? friendlyName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Apply server with newly discovered ApplicationId if available.
  final bool? identity,

  /// Registered Server last heart beat
  final String? lastHeartBeat,

  /// Resource Last Operation Name
  final String? lastOperationName,

  /// Registered Server lastWorkflowId
  final String? lastWorkflowId,

  /// Latest Server Application Id discovered from the server. It is not yet applied.
  final String? latestApplicationId,

  /// Management Endpoint Uri
  final String? managementEndpointUri,

  /// Monitoring Configuration
  final String? monitoringConfiguration,

  /// Telemetry Endpoint Uri
  final String? monitoringEndpointUri,

  /// The name of the resource
  final String? name,

  /// Registered Server Provisioning State
  final String? provisioningState,

  /// Resource Location
  final String? resourceLocation,

  /// Registered Server Certificate
  final String? serverCertificate,

  /// Registered Server serverId
  final String? serverId,

  /// Registered Server Management Error Code
  final int? serverManagementErrorCode,

  /// Server name
  final String? serverName,

  /// Registered Server OS Version
  final String? serverOSVersion,

  /// Registered Server serverRole
  final String? serverRole,

  /// Service Location
  final String? serviceLocation,

  /// Registered Server storageSyncServiceUid
  final String? storageSyncServiceUid,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeAuthType': ?activeAuthType,
      'agentVersion': ?agentVersion,
      'agentVersionExpirationDate': ?agentVersionExpirationDate,
      'agentVersionStatus': ?agentVersionStatus,
      'applicationId': ?applicationId,
      'azureApiVersion': ?azureApiVersion,
      'clusterId': ?clusterId,
      'clusterName': ?clusterName,
      'discoveryEndpointUri': ?discoveryEndpointUri,
      'friendlyName': ?friendlyName,
      'id': ?id,
      'identity': ?identity,
      'lastHeartBeat': ?lastHeartBeat,
      'lastOperationName': ?lastOperationName,
      'lastWorkflowId': ?lastWorkflowId,
      'latestApplicationId': ?latestApplicationId,
      'managementEndpointUri': ?managementEndpointUri,
      'monitoringConfiguration': ?monitoringConfiguration,
      'monitoringEndpointUri': ?monitoringEndpointUri,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceLocation': ?resourceLocation,
      'serverCertificate': ?serverCertificate,
      'serverId': ?serverId,
      'serverManagementErrorCode': ?serverManagementErrorCode,
      'serverName': ?serverName,
      'serverOSVersion': ?serverOSVersion,
      'serverRole': ?serverRole,
      'serviceLocation': ?serviceLocation,
      'storageSyncServiceUid': ?storageSyncServiceUid,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeAuthType: pulumi.decodeOptional(
        map['activeAuthType'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      agentVersionExpirationDate: pulumi.decodeOptional(
        map['agentVersionExpirationDate'],
        pulumi.decodeString,
      ),
      agentVersionStatus: pulumi.decodeOptional(
        map['agentVersionStatus'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeOptional(
        map['applicationId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      discoveryEndpointUri: pulumi.decodeOptional(
        map['discoveryEndpointUri'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptional(map['identity'], pulumi.decodeBool),
      lastHeartBeat: pulumi.decodeOptional(
        map['lastHeartBeat'],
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
      latestApplicationId: pulumi.decodeOptional(
        map['latestApplicationId'],
        pulumi.decodeString,
      ),
      managementEndpointUri: pulumi.decodeOptional(
        map['managementEndpointUri'],
        pulumi.decodeString,
      ),
      monitoringConfiguration: pulumi.decodeOptional(
        map['monitoringConfiguration'],
        pulumi.decodeString,
      ),
      monitoringEndpointUri: pulumi.decodeOptional(
        map['monitoringEndpointUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceLocation: pulumi.decodeOptional(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
      serverCertificate: pulumi.decodeOptional(
        map['serverCertificate'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeString),
      serverManagementErrorCode: pulumi.decodeOptional(
        map['serverManagementErrorCode'],
        pulumi.decodeInt,
      ),
      serverName: pulumi.decodeOptional(map['serverName'], pulumi.decodeString),
      serverOSVersion: pulumi.decodeOptional(
        map['serverOSVersion'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeOptional(map['serverRole'], pulumi.decodeString),
      serviceLocation: pulumi.decodeOptional(
        map['serviceLocation'],
        pulumi.decodeString,
      ),
      storageSyncServiceUid: pulumi.decodeOptional(
        map['storageSyncServiceUid'],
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
