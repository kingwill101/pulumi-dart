// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_sku.dart';
import 'key_vault_properties.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_operationalinsights_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_cluster_args_doc}
class const ClusterArgs({
  /// The cluster's billing type.
  final pulumi.Input<dynamic>? billingType,

  /// The name of the Log Analytics cluster.
  final pulumi.Input<String?>? clusterName,

  /// Resource's identity.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Sets whether the cluster will support availability zones. This can be set as true only in regions where Azure Data Explorer support Availability Zones. This Property can not be modified after cluster creation. Default value is 'true' if region supports Availability Zones.
  final pulumi.Input<bool?>? isAvailabilityZonesEnabled,

  /// Configures whether cluster will use double encryption. This Property can not be modified after cluster creation. Default value is 'true'
  final pulumi.Input<bool?>? isDoubleEncryptionEnabled,

  /// The associated key properties.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The sku properties.
  final pulumi.Input<ClusterSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingType': ?billingType,
      'clusterName': ?clusterName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'isAvailabilityZonesEnabled': ?isAvailabilityZonesEnabled,
      'isDoubleEncryptionEnabled': ?isDoubleEncryptionEnabled,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<ClusterSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingType: pulumi.decodeOptionalInput(
        map['billingType'],
        (value) => value,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      isAvailabilityZonesEnabled: pulumi.decodeOptionalInput(
        map['isAvailabilityZonesEnabled'],
        pulumi.decodeBool,
      ),
      isDoubleEncryptionEnabled: pulumi.decodeOptionalInput(
        map['isDoubleEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ClusterSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
