// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption.dart';
import 'identity.dart';
import 'private_endpoint_connection.dart';
import 'sku.dart';

/// {@template pulumi_eventhub_namespace_args_doc}
/// The set of arguments for Namespace.
/// {@endtemplate}
/// {@macro pulumi_eventhub_namespace_args_doc}
class NamespaceArgs {
  /// Alternate name specified when alias and namespace names are same.
  final pulumi.Input<String?>? alternateName;

  /// Cluster ARM ID of the Namespace.
  final pulumi.Input<String?>? clusterArmId;

  /// This property disables SAS authentication for the Event Hubs namespace.
  final pulumi.Input<bool?>? disableLocalAuth;

  /// Properties of BYOK Encryption description
  final pulumi.Input<Encryption?>? encryption;

  /// Properties of BYOK Identity description
  final pulumi.Input<Identity?>? identity;

  /// Value that indicates whether AutoInflate is enabled for eventhub namespace.
  final pulumi.Input<bool?>? isAutoInflateEnabled;

  /// Value that indicates whether Kafka is enabled for eventhub namespace.
  final pulumi.Input<bool?>? kafkaEnabled;

  /// Resource location.
  final pulumi.Input<String?>? location;

  /// Upper limit of throughput units when AutoInflate is enabled, value should be within 0 to 20 throughput units. ( '0' if AutoInflateEnabled = true)
  final pulumi.Input<int?>? maximumThroughputUnits;

  /// The minimum TLS version for the cluster to support, e.g. '1.2'
  final pulumi.Input<dynamic>? minimumTlsVersion;

  /// The Namespace name
  final pulumi.Input<String?>? namespaceName;

  /// List of private endpoint connections.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<PrivateEndpointConnection>?>?
  privateEndpointConnections;

  /// This determines if traffic is allowed over public network. By default it is enabled.
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// Name of the resource group within the azure subscription.
  final pulumi.Input<String> resourceGroupName;

  /// Properties of sku resource
  final pulumi.Input<Sku?>? sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Enabling this property creates a Standard Event Hubs Namespace in regions supported availability zones.
  final pulumi.Input<bool?>? zoneRedundant;

  /// Creates a new [NamespaceArgs].
  /// [alternateName] Alternate name specified when alias and namespace names are same.
  /// [clusterArmId] Cluster ARM ID of the Namespace.
  /// [disableLocalAuth] This property disables SAS authentication for the Event Hubs namespace.
  /// [encryption] Properties of BYOK Encryption description
  /// [identity] Properties of BYOK Identity description
  /// [isAutoInflateEnabled] Value that indicates whether AutoInflate is enabled for eventhub namespace.
  /// [kafkaEnabled] Value that indicates whether Kafka is enabled for eventhub namespace.
  /// [location] Resource location.
  /// [maximumThroughputUnits] Upper limit of throughput units when AutoInflate is enabled, value should be within 0 to 20 throughput units. ( '0' if AutoInflateEnabled = true)
  /// [minimumTlsVersion] The minimum TLS version for the cluster to support, e.g. '1.2'
  /// [namespaceName] The Namespace name
  /// [privateEndpointConnections] List of private endpoint connections.
  /// [publicNetworkAccess] This determines if traffic is allowed over public network. By default it is enabled.
  /// [resourceGroupName] Name of the resource group within the azure subscription.
  /// [sku] Properties of sku resource
  /// [tags] Resource tags.
  /// [zoneRedundant] Enabling this property creates a Standard Event Hubs Namespace in regions supported availability zones.
  new({
    this.alternateName,
    this.clusterArmId,
    this.disableLocalAuth,
    this.encryption,
    this.identity,
    this.isAutoInflateEnabled,
    this.kafkaEnabled,
    this.location,
    this.maximumThroughputUnits,
    this.minimumTlsVersion,
    this.namespaceName,
    this.privateEndpointConnections,
    pulumi.Input<dynamic>? publicNetworkAccess,
    required this.resourceGroupName,
    this.sku,
    this.tags,
    this.zoneRedundant,
  }) : publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateName': ?alternateName,
      'clusterArmId': ?clusterArmId,
      'disableLocalAuth': ?disableLocalAuth,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'isAutoInflateEnabled': ?isAutoInflateEnabled,
      'kafkaEnabled': ?kafkaEnabled,
      'location': ?location,
      'maximumThroughputUnits': ?maximumThroughputUnits,
      'minimumTlsVersion': ?minimumTlsVersion,
      'namespaceName': ?namespaceName,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateName: pulumi.decodeOptionalInput(
        map['alternateName'],
        pulumi.decodeString,
      ),
      clusterArmId: pulumi.decodeOptionalInput(
        map['clusterArmId'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      isAutoInflateEnabled: pulumi.decodeOptionalInput(
        map['isAutoInflateEnabled'],
        pulumi.decodeBool,
      ),
      kafkaEnabled: pulumi.decodeOptionalInput(
        map['kafkaEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumThroughputUnits: pulumi.decodeOptionalInput(
        map['maximumThroughputUnits'],
        pulumi.decodeInt,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        (value) => value,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointConnection.fromMap),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
