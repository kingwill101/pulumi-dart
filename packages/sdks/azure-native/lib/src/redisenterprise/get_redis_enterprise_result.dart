// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_properties_response_encryption.dart';
import 'managed_service_identity_response.dart';
import 'private_endpoint_connection_response.dart';
import 'sku_response.dart';

/// Result data returned by getRedisEnterprise.
class const GetRedisEnterpriseResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Encryption-at-rest configuration for the cluster.
  final ClusterPropertiesResponseEncryption? encryption,

  /// Enabled by default. If highAvailability is disabled, the data set is not replicated. This affects the availability SLA, and increases the risk of data loss.
  final String? highAvailability,

  /// DNS name of the cluster endpoint
  final String? hostName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the resource.
  final ManagedServiceIdentityResponse? identity,

  /// Distinguishes the kind of cluster. Read-only.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The minimum TLS version for the cluster to support, e.g. '1.2'. Newer versions can be added in the future. Note that TLS 1.0 and TLS 1.1 are now completely obsolete -- you cannot use them. They are mentioned only for the sake of consistency with old API versions.
  final String? minimumTlsVersion,

  /// The name of the resource
  final String? name,

  /// List of private endpoint connections associated with the specified Redis Enterprise cluster
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Current provisioning status of the cluster
  final String? provisioningState,

  /// Whether or not public network traffic can access the Redis cluster. Only 'Enabled' or 'Disabled' can be set. null is returned only for clusters created using an old API version which do not have this property and cannot be set.
  final String? publicNetworkAccess,

  /// Version of redis the cluster supports, e.g. '6'
  final String? redisVersion,

  /// Explains the current redundancy strategy of the cluster, which affects the expected SLA.
  final String? redundancyMode,

  /// Current resource status of the cluster
  final String? resourceState,

  /// The SKU to create, which affects price, performance, and features.
  final SkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The Availability Zones where this cluster will be deployed.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'encryption': ?encryption?.toMap(),
      'highAvailability': ?highAvailability,
      'hostName': ?hostName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'minimumTlsVersion': ?minimumTlsVersion,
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
      'publicNetworkAccess': ?publicNetworkAccess,
      'redisVersion': ?redisVersion,
      'redundancyMode': ?redundancyMode,
      'resourceState': ?resourceState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        ClusterPropertiesResponseEncryption.fromMap,
      ),
      highAvailability: pulumi.decodeOptional(
        map['highAvailability'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimumTlsVersion: pulumi.decodeOptional(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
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
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      redisVersion: pulumi.decodeOptional(
        map['redisVersion'],
        pulumi.decodeString,
      ),
      redundancyMode: pulumi.decodeOptional(
        map['redundancyMode'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
