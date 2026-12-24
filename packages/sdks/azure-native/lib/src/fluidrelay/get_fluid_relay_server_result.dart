// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties_response.dart';
import 'fluid_relay_endpoints_response.dart';
import 'identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFluidRelayServer.
class const GetFluidRelayServerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// All encryption configuration for a resource.
  final EncryptionPropertiesResponse? encryption,

  /// The Fluid Relay Service endpoints for this server.
  final FluidRelayEndpointsResponse? fluidRelayEndpoints,

  /// The Fluid tenantId for this server
  final String? frsTenantId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The type of identity used for the resource.
  final IdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provision states for FluidRelay RP
  final String? provisioningState,

  /// Sku of the storage associated with the resource
  final String? storagesku,

  /// System meta data for this resource, including creation and modification information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'encryption': ?encryption?.toMap(),
      'fluidRelayEndpoints': ?fluidRelayEndpoints?.toMap(),
      'frsTenantId': ?frsTenantId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'storagesku': ?storagesku,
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
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionPropertiesResponse.fromMap,
      ),
      fluidRelayEndpoints: pulumi.decodeNullableObject(
        map['fluidRelayEndpoints'],
        FluidRelayEndpointsResponse.fromMap,
      ),
      frsTenantId: pulumi.decodeOptional(
        map['frsTenantId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storagesku: pulumi.decodeOptional(map['storagesku'], pulumi.decodeString),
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
