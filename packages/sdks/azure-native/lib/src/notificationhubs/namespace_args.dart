// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_acls.dart';
import 'pns_credentials.dart';
import 'sku.dart';

/// {@template pulumi_notificationhubs_namespace_args_doc}
/// The set of arguments for Namespace.
/// {@endtemplate}
/// {@macro pulumi_notificationhubs_namespace_args_doc}
class NamespaceArgs {
  /// Deprecated.
  final pulumi.Input<String?>? dataCenter;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Namespace name
  final pulumi.Input<String?>? namespaceName;

  /// Defines values for NamespaceType.
  final pulumi.Input<dynamic>? namespaceType;

  /// A collection of network authorization rules.
  final pulumi.Input<NetworkAcls?>? networkAcls;

  /// Collection of Notification Hub or Notification Hub Namespace PNS credentials.
  final pulumi.Input<PnsCredentials?>? pnsCredentials;

  /// Defines values for OperationProvisioningState.
  final pulumi.Input<dynamic>? provisioningState;

  /// Type of public network access.
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// Allowed replication region
  final pulumi.Input<dynamic>? replicationRegion;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Gets or sets scaleUnit where the namespace gets created
  final pulumi.Input<String?>? scaleUnit;

  /// The Sku description for a namespace
  final pulumi.Input<Sku> sku;

  /// Namespace status.
  final pulumi.Input<dynamic>? status;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Namespace SKU name.
  final pulumi.Input<dynamic>? zoneRedundancy;

  /// Creates a new [NamespaceArgs].
  /// [dataCenter] Deprecated.
  /// [location] The geo-location where the resource lives
  /// [namespaceName] Namespace name
  /// [namespaceType] Defines values for NamespaceType.
  /// [networkAcls] A collection of network authorization rules.
  /// [pnsCredentials] Collection of Notification Hub or Notification Hub Namespace PNS credentials.
  /// [provisioningState] Defines values for OperationProvisioningState.
  /// [publicNetworkAccess] Type of public network access.
  /// [replicationRegion] Allowed replication region
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [scaleUnit] Gets or sets scaleUnit where the namespace gets created
  /// [sku] The Sku description for a namespace
  /// [status] Namespace status.
  /// [tags] Resource tags.
  /// [zoneRedundancy] Namespace SKU name.
  new({
    this.dataCenter,
    this.location,
    this.namespaceName,
    this.namespaceType,
    this.networkAcls,
    this.pnsCredentials,
    this.provisioningState,
    pulumi.Input<dynamic>? publicNetworkAccess,
    this.replicationRegion,
    required this.resourceGroupName,
    this.scaleUnit,
    required this.sku,
    this.status,
    this.tags,
    pulumi.Input<dynamic>? zoneRedundancy,
  }) : publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       zoneRedundancy = zoneRedundancy ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCenter': ?dataCenter,
      'location': ?location,
      'namespaceName': ?namespaceName,
      'namespaceType': ?namespaceType,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkAcls,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'pnsCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            PnsCredentials,
            Map<String, dynamic>
          >(pnsCredentials, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'replicationRegion': ?replicationRegion,
      'resourceGroupName': resourceGroupName,
      'scaleUnit': ?scaleUnit,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'status': ?status,
      'tags': ?tags,
      'zoneRedundancy': ?zoneRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCenter: pulumi.decodeOptionalInput(
        map['dataCenter'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      namespaceType: pulumi.decodeOptionalInput(
        map['namespaceType'],
        (value) => value,
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        NetworkAcls.fromMap,
      ),
      pnsCredentials: pulumi.decodeOptionalObjectInput(
        map['pnsCredentials'],
        PnsCredentials.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      replicationRegion: pulumi.decodeOptionalInput(
        map['replicationRegion'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleUnit: pulumi.decodeOptionalInput(
        map['scaleUnit'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundancy: pulumi.decodeOptionalInput(
        map['zoneRedundancy'],
        (value) => value,
      ),
    );
  }
}
