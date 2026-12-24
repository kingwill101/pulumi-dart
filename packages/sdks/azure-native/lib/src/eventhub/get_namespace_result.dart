// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_response.dart';
import 'identity_response.dart';
import 'private_endpoint_connection_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespace.
class GetNamespaceResult {
  /// Alternate name specified when alias and namespace names are same.
  final String? alternateName;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Cluster ARM ID of the Namespace.
  final String? clusterArmId;

  /// The time the Namespace was created.
  final String? createdAt;

  /// This property disables SAS authentication for the Event Hubs namespace.
  final bool? disableLocalAuth;

  /// Properties of BYOK Encryption description
  final EncryptionResponse? encryption;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Properties of BYOK Identity description
  final IdentityResponse? identity;

  /// Value that indicates whether AutoInflate is enabled for eventhub namespace.
  final bool? isAutoInflateEnabled;

  /// Value that indicates whether Kafka is enabled for eventhub namespace.
  final bool? kafkaEnabled;

  /// Resource location.
  final String? location;

  /// Upper limit of throughput units when AutoInflate is enabled, value should be within 0 to 20 throughput units. ( '0' if AutoInflateEnabled = true)
  final int? maximumThroughputUnits;

  /// Identifier for Azure Insights metrics.
  final String? metricId;

  /// The minimum TLS version for the cluster to support, e.g. '1.2'
  final String? minimumTlsVersion;

  /// The name of the resource
  final String? name;

  /// List of private endpoint connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Provisioning state of the Namespace.
  final String? provisioningState;

  /// This determines if traffic is allowed over public network. By default it is enabled.
  final String? publicNetworkAccess;

  /// Endpoint you can use to perform Service Bus operations.
  final String? serviceBusEndpoint;

  /// Properties of sku resource
  final SkuResponse? sku;

  /// Status of the Namespace.
  final String? status;

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The time the Namespace was updated.
  final String? updatedAt;

  /// Enabling this property creates a Standard Event Hubs Namespace in regions supported availability zones.
  final bool? zoneRedundant;

  /// Creates a new [GetNamespaceResult].
  /// [alternateName] Alternate name specified when alias and namespace names are same.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [clusterArmId] Cluster ARM ID of the Namespace.
  /// [createdAt] The time the Namespace was created.
  /// [disableLocalAuth] This property disables SAS authentication for the Event Hubs namespace.
  /// [encryption] Properties of BYOK Encryption description
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] Properties of BYOK Identity description
  /// [isAutoInflateEnabled] Value that indicates whether AutoInflate is enabled for eventhub namespace.
  /// [kafkaEnabled] Value that indicates whether Kafka is enabled for eventhub namespace.
  /// [location] Resource location.
  /// [maximumThroughputUnits] Upper limit of throughput units when AutoInflate is enabled, value should be within 0 to 20 throughput units. ( '0' if AutoInflateEnabled = true)
  /// [metricId] Identifier for Azure Insights metrics.
  /// [minimumTlsVersion] The minimum TLS version for the cluster to support, e.g. '1.2'
  /// [name] The name of the resource
  /// [privateEndpointConnections] List of private endpoint connections.
  /// [provisioningState] Provisioning state of the Namespace.
  /// [publicNetworkAccess] This determines if traffic is allowed over public network. By default it is enabled.
  /// [serviceBusEndpoint] Endpoint you can use to perform Service Bus operations.
  /// [sku] Properties of sku resource
  /// [status] Status of the Namespace.
  /// [systemData] The system meta data relating to this resource.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [updatedAt] The time the Namespace was updated.
  /// [zoneRedundant] Enabling this property creates a Standard Event Hubs Namespace in regions supported availability zones.
  new({
    this.alternateName,
    this.azureApiVersion,
    this.clusterArmId,
    this.createdAt,
    this.disableLocalAuth,
    this.encryption,
    this.id,
    this.identity,
    this.isAutoInflateEnabled,
    this.kafkaEnabled,
    this.location,
    this.maximumThroughputUnits,
    this.metricId,
    this.minimumTlsVersion,
    this.name,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.serviceBusEndpoint,
    this.sku,
    this.status,
    this.systemData,
    this.tags,
    this.type,
    this.updatedAt,
    this.zoneRedundant,
  }) : publicNetworkAccess = publicNetworkAccess ?? 'Enabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateName': ?alternateName,
      'azureApiVersion': ?azureApiVersion,
      'clusterArmId': ?clusterArmId,
      'createdAt': ?createdAt,
      'disableLocalAuth': ?disableLocalAuth,
      'encryption': ?encryption?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isAutoInflateEnabled': ?isAutoInflateEnabled,
      'kafkaEnabled': ?kafkaEnabled,
      'location': ?location,
      'maximumThroughputUnits': ?maximumThroughputUnits,
      'metricId': ?metricId,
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
      'serviceBusEndpoint': ?serviceBusEndpoint,
      'sku': ?sku?.toMap(),
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateName: pulumi.decodeOptional(
        map['alternateName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterArmId: pulumi.decodeOptional(
        map['clusterArmId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      disableLocalAuth: pulumi.decodeOptional(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      isAutoInflateEnabled: pulumi.decodeOptional(
        map['isAutoInflateEnabled'],
        pulumi.decodeBool,
      ),
      kafkaEnabled: pulumi.decodeOptional(
        map['kafkaEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumThroughputUnits: pulumi.decodeOptional(
        map['maximumThroughputUnits'],
        pulumi.decodeInt,
      ),
      metricId: pulumi.decodeOptional(map['metricId'], pulumi.decodeString),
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
      serviceBusEndpoint: pulumi.decodeOptional(
        map['serviceBusEndpoint'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
