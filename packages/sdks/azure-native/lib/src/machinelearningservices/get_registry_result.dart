// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_id_response.dart';
import 'managed_resource_group_settings_response.dart';
import 'managed_service_identity_response.dart';
import 'registry_private_endpoint_connection_response.dart';
import 'registry_region_arm_details_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRegistry.
class const GetRegistryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Discovery URL for the Registry
  final String? discoveryUrl,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Managed service identity (system assigned and/or user assigned identities)
  final ManagedServiceIdentityResponse? identity,

  /// IntellectualPropertyPublisher for the registry
  final String? intellectualPropertyPublisher,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// ResourceId of the managed RG if the registry has system created resources
  final ArmResourceIdResponse? managedResourceGroup,

  /// Managed resource group specific settings
  final ManagedResourceGroupSettingsResponse? managedResourceGroupSettings,

  /// MLFlow Registry URI for the Registry
  final String? mlFlowRegistryUri,

  /// The name of the resource
  final String? name,

  /// Is the Registry accessible from the internet?
  /// Possible values: "Enabled" or "Disabled"
  final String? publicNetworkAccess,

  /// Details of each region the registry is in
  final List<RegistryRegionArmDetailsResponse>? regionDetails,

  /// Private endpoint connections info used for pending connections in private link portal
  final List<RegistryPrivateEndpointConnectionResponse>?
  registryPrivateEndpointConnections,

  /// Sku details required for ARM contract for Autoscaling.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'discoveryUrl': ?discoveryUrl,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'intellectualPropertyPublisher': ?intellectualPropertyPublisher,
      'kind': ?kind,
      'location': ?location,
      'managedResourceGroup': ?managedResourceGroup?.toMap(),
      'managedResourceGroupSettings': ?managedResourceGroupSettings?.toMap(),
      'mlFlowRegistryUri': ?mlFlowRegistryUri,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'regionDetails': ?switch (regionDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RegistryRegionArmDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'registryPrivateEndpointConnections':
          ?switch (registryPrivateEndpointConnections) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                RegistryPrivateEndpointConnectionResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      discoveryUrl: pulumi.decodeOptional(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      intellectualPropertyPublisher: pulumi.decodeOptional(
        map['intellectualPropertyPublisher'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceGroup: pulumi.decodeNullableObject(
        map['managedResourceGroup'],
        ArmResourceIdResponse.fromMap,
      ),
      managedResourceGroupSettings: pulumi.decodeNullableObject(
        map['managedResourceGroupSettings'],
        ManagedResourceGroupSettingsResponse.fromMap,
      ),
      mlFlowRegistryUri: pulumi.decodeOptional(
        map['mlFlowRegistryUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      regionDetails: pulumi.decodeOptional(
        map['regionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryRegionArmDetailsResponse.fromMap,
        ),
      ),
      registryPrivateEndpointConnections: pulumi.decodeOptional(
        map['registryPrivateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryPrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
