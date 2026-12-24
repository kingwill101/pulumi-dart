// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getLinkedServer.
class const GetLinkedServerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unchanging DNS name which will always point to current geo-primary cache among the linked redis caches for seamless Geo Failover experience.
  final String? geoReplicatedPrimaryHostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Fully qualified resourceId of the linked redis cache.
  final String? linkedRedisCacheId,

  /// Location of the linked redis cache.
  final String? linkedRedisCacheLocation,

  /// The name of the resource
  final String? name,

  /// The changing DNS name that resolves to the current geo-primary cache among the linked redis caches before or after the Geo Failover.
  final String? primaryHostName,

  /// Terminal state of the link between primary and secondary redis cache.
  final String? provisioningState,

  /// Role of the linked server.
  final String? serverRole,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'geoReplicatedPrimaryHostName': ?geoReplicatedPrimaryHostName,
      'id': ?id,
      'linkedRedisCacheId': ?linkedRedisCacheId,
      'linkedRedisCacheLocation': ?linkedRedisCacheLocation,
      'name': ?name,
      'primaryHostName': ?primaryHostName,
      'provisioningState': ?provisioningState,
      'serverRole': ?serverRole,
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
      geoReplicatedPrimaryHostName: pulumi.decodeOptional(
        map['geoReplicatedPrimaryHostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkedRedisCacheId: pulumi.decodeOptional(
        map['linkedRedisCacheId'],
        pulumi.decodeString,
      ),
      linkedRedisCacheLocation: pulumi.decodeOptional(
        map['linkedRedisCacheLocation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryHostName: pulumi.decodeOptional(
        map['primaryHostName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeOptional(map['serverRole'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
