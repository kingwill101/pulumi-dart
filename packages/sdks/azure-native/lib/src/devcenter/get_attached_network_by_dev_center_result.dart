// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAttachedNetworkByDevCenter.
class const GetAttachedNetworkByDevCenterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// AAD Join type of the network. This is populated based on the referenced Network Connection.
  final String? domainJoinType,

  /// Health check status values
  final String? healthCheckStatus,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource ID of the NetworkConnection you want to attach.
  final String? networkConnectionId,

  /// The geo-location where the NetworkConnection resource specified in 'networkConnectionResourceId' property lives.
  final String? networkConnectionLocation,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'domainJoinType': ?domainJoinType,
      'healthCheckStatus': ?healthCheckStatus,
      'id': ?id,
      'name': ?name,
      'networkConnectionId': ?networkConnectionId,
      'networkConnectionLocation': ?networkConnectionLocation,
      'provisioningState': ?provisioningState,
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
      domainJoinType: pulumi.decodeOptional(
        map['domainJoinType'],
        pulumi.decodeString,
      ),
      healthCheckStatus: pulumi.decodeOptional(
        map['healthCheckStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConnectionId: pulumi.decodeOptional(
        map['networkConnectionId'],
        pulumi.decodeString,
      ),
      networkConnectionLocation: pulumi.decodeOptional(
        map['networkConnectionLocation'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
