// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_id.dart';
import 'managed_resource_group_settings.dart';
import 'managed_service_identity.dart';
import 'registry_private_endpoint_connection.dart';
import 'registry_region_arm_details.dart';
import 'sku.dart';

/// {@template pulumi_machinelearningservices_registry_args_doc}
/// The set of arguments for Registry.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_args_doc}
class const RegistryArgs({
  /// Discovery URL for the Registry
  final pulumi.Input<String?>? discoveryUrl,

  /// Managed service identity (system assigned and/or user assigned identities)
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// IntellectualPropertyPublisher for the registry
  final pulumi.Input<String?>? intellectualPropertyPublisher,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// ResourceId of the managed RG if the registry has system created resources
  final pulumi.Input<ArmResourceId?>? managedResourceGroup,

  /// Managed resource group specific settings
  final pulumi.Input<ManagedResourceGroupSettings?>?
  managedResourceGroupSettings,

  /// MLFlow Registry URI for the Registry
  final pulumi.Input<String?>? mlFlowRegistryUri,

  /// Is the Registry accessible from the internet?
  /// Possible values: "Enabled" or "Disabled"
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Details of each region the registry is in
  final pulumi.Input<List<RegistryRegionArmDetails>?>? regionDetails,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  final pulumi.Input<String?>? registryName,

  /// Private endpoint connections info used for pending connections in private link portal
  final pulumi.Input<List<RegistryPrivateEndpointConnection>?>?
  registryPrivateEndpointConnections,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sku details required for ARM contract for Autoscaling.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryUrl': ?discoveryUrl,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'intellectualPropertyPublisher': ?intellectualPropertyPublisher,
      'kind': ?kind,
      'location': ?location,
      'managedResourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ArmResourceId,
            Map<String, dynamic>
          >(managedResourceGroup, (value) => value.toMap()),
      'managedResourceGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupSettings,
            Map<String, dynamic>
          >(managedResourceGroupSettings, (value) => value.toMap()),
      'mlFlowRegistryUri': ?mlFlowRegistryUri,
      'publicNetworkAccess': ?publicNetworkAccess,
      'regionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryRegionArmDetails>,
            List<Map<String, dynamic>>
          >(
            regionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryRegionArmDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registryName': ?registryName,
      'registryPrivateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryPrivateEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            registryPrivateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryPrivateEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryUrl: pulumi.decodeOptionalInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      intellectualPropertyPublisher: pulumi.decodeOptionalInput(
        map['intellectualPropertyPublisher'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroup: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroup'],
        ArmResourceId.fromMap,
      ),
      managedResourceGroupSettings: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupSettings'],
        ManagedResourceGroupSettings.fromMap,
      ),
      mlFlowRegistryUri: pulumi.decodeOptionalInput(
        map['mlFlowRegistryUri'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      regionDetails: pulumi.decodeOptionalInput(
        map['regionDetails'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryRegionArmDetails.fromMap),
      ),
      registryName: pulumi.decodeOptionalInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      registryPrivateEndpointConnections: pulumi.decodeOptionalInput(
        map['registryPrivateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryPrivateEndpointConnection.fromMap,
        ),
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
    );
  }
}
